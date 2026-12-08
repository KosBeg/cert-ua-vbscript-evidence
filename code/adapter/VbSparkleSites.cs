// VbSparkleSites.cs -- generic per-expression adapter for the vbSparkle NuGet package.
//
// Derived from the earlier fixed-3-candidate adapter (compare/scripts/VbSparkleBaseline.cs):
// same two entry points (public VbPartialEvaluator.PrettifyEncoded, and the isolated
// VBScriptParser.valueStmt()/VBValueStatement visitor, both via reflection so ONE source file
// builds against vbSparkle 1.0.0 and 1.2.1.1), but input comes from a JSON work list and
// nothing is hard-wired to candidates.json.
//
// Usage:  dotnet VbSparkleSites.dll <work.json> <out.json>
//   work.json: [ {"key":"k0001","mode":"public"|"visitor","text":"<exact text to hand the tool>"} ... ]
// The adapter NEVER edits, folds, decodes or computes anything: it records what the tool printed.
// The caller (vbs_differential.py) has already restricted every text to the reviewed allowlist.
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Text.Encodings.Web;
using System.Text.Json;
using vbSparkle;

namespace VbSparkleSites
{
    internal static class Program
    {
        static string Sha256Hex(byte[] d) { using (var s = SHA256.Create()) return Convert.ToHexString(s.ComputeHash(d)).ToLowerInvariant(); }

        static (string output, string stdout, string stderr, string exType, string exMsg) Captured(Func<string> f)
        {
            TextWriter o = Console.Out, e = Console.Error;
            using var ow = new StringWriter(); using var ew = new StringWriter();
            try { Console.SetOut(ow); Console.SetError(ew); var r = f(); return (r, ow.ToString(), ew.ToString(), null, null); }
            catch (Exception ex)
            {
                var inner = ex is TargetInvocationException t && t.InnerException != null ? t.InnerException : ex;
                return (null, ow.ToString(), ew.ToString(), inner.GetType().FullName, inner.Message);
            }
            finally { Console.SetOut(o); Console.SetError(e); }
        }

        static Type ByShortName(Assembly a, string n) => a.GetTypes().FirstOrDefault(t => t.Name == n);

        // Re-parse with startRule to count module-level syntax errors (silenced listener).
        static int? StartRuleErrors(Assembly asm, string input)
        {
            try
            {
                var lexT = ByShortName(asm, "VBScriptLexer"); var parT = ByShortName(asm, "VBScriptParser");
                var antlr = lexT.BaseType.Assembly;
                object cs = Activator.CreateInstance(antlr.GetType("Antlr4.Runtime.AntlrInputStream"), new object[] { input });
                object lex = Activator.CreateInstance(lexT, new object[] { cs });
                object ts = Activator.CreateInstance(antlr.GetType("Antlr4.Runtime.CommonTokenStream"), new object[] { lex });
                object par = Activator.CreateInstance(parT, new object[] { ts });
                parT.GetMethod("RemoveErrorListeners")?.Invoke(par, Array.Empty<object>());
                parT.GetMethod("startRule")?.Invoke(par, Array.Empty<object>());
                return (int?)(int)parT.GetProperty("NumberOfSyntaxErrors").GetValue(par);
            }
            catch { return null; }
        }

        // Isolated expression visitor: parser.valueStmt() -> VBValueStatement.Get(module, ctx).Exp(true). 0 envelope bytes.
        static Dictionary<string, object> Visitor(Assembly asm, string expr)
        {
            var d = new Dictionary<string, object>();
            var lexT = ByShortName(asm, "VBScriptLexer"); var parT = ByShortName(asm, "VBScriptParser");
            var vsT = ByShortName(asm, "VBValueStatement"); var modT = ByShortName(asm, "VbModule");
            if (lexT == null || parT == null || vsT == null || modT == null) { d["unavailable"] = true; return d; }
            int? errs = null; int? nextTok = null;
            var r = Captured(() =>
            {
                var antlr = lexT.BaseType.Assembly;
                var isT = antlr.GetType("Antlr4.Runtime.AntlrInputStream"); var tsT = antlr.GetType("Antlr4.Runtime.CommonTokenStream");
                object Parser(string s) => Activator.CreateInstance(parT, new object[] { Activator.CreateInstance(tsT, new object[] { Activator.CreateInstance(lexT, new object[] { Activator.CreateInstance(isT, new object[] { s }) }) }) });
                object p = Parser(expr);
                object ctx = parT.GetMethod("valueStmt", BindingFlags.Public | BindingFlags.Instance).Invoke(p, Array.Empty<object>());
                errs = (int)parT.GetProperty("NumberOfSyntaxErrors").GetValue(p);
                object tok = parT.GetProperty("CurrentToken").GetValue(p);
                nextTok = (int)tok.GetType().GetProperty("Type").GetValue(tok);
                object start = parT.GetMethod("startRule").Invoke(Parser(""), Array.Empty<object>());
                object modCtx = start.GetType().GetMethod("module").Invoke(start, Array.Empty<object>());
                var ctor = modT.GetConstructors(BindingFlags.Public | BindingFlags.Instance)
                    .OrderBy(c => c.GetParameters().Length)
                    .First(c => c.GetParameters().Any(q => q.ParameterType.IsAssignableFrom(modCtx.GetType())));
                var args = ctor.GetParameters().Select(q =>
                    q.ParameterType.IsAssignableFrom(modCtx.GetType()) ? modCtx :
                    q.HasDefaultValue ? q.DefaultValue :
                    q.ParameterType.GetConstructor(Type.EmptyTypes) != null ? Activator.CreateInstance(q.ParameterType) : null).ToArray();
                object module = ctor.Invoke(args);
                object vb = vsT.GetMethod("Get", BindingFlags.Public | BindingFlags.Static).Invoke(null, new object[] { module, ctx });
                return vsT.GetMethod("Exp", BindingFlags.Public | BindingFlags.Instance).Invoke(vb, new object[] { true })?.ToString();
            });
            d["output"] = r.output; d["stdout"] = r.stdout; d["stderr"] = r.stderr;
            d["exception_type"] = r.exType; d["exception_message"] = r.exMsg;
            d["syntax_errors"] = errs; d["reached_eof"] = nextTok == -1;
            return d;
        }

        public static int Main(string[] args)
        {
            if (args.Length < 2 || args.Length > 3)
            {
                Console.Error.WriteLine("usage: VbSparkleSites <work.json> <out.json> [culture|invariant]");
                return 2;
            }
            if (args.Length == 3)
            {
                var culture = args[2] == "invariant" ? CultureInfo.InvariantCulture : CultureInfo.GetCultureInfo(args[2]);
                CultureInfo.CurrentCulture = culture;
                CultureInfo.CurrentUICulture = culture;
            }
            var asm = typeof(VbPartialEvaluator).Assembly;
            string dll = asm.Location;
            var work = JsonDocument.Parse(File.ReadAllText(args[0], Encoding.UTF8)).RootElement;
            var results = new List<Dictionary<string, object>>();
            foreach (var it in work.EnumerateArray())
            {
                string key = it.GetProperty("key").GetString(), mode = it.GetProperty("mode").GetString(), text = it.GetProperty("text").GetString();
                var rec = new Dictionary<string, object>
                {
                    ["key"] = key, ["mode"] = mode, ["text_sent"] = text,
                    ["text_sent_sha256"] = Sha256Hex(Encoding.UTF8.GetBytes(text)),
                };
                if (mode == "public")
                {
                    var c = Captured(() => VbPartialEvaluator.PrettifyEncoded(text));
                    rec["output"] = c.output; rec["stdout"] = c.stdout; rec["stderr"] = c.stderr;
                    rec["exception_type"] = c.exType; rec["exception_message"] = c.exMsg;
                    rec["syntax_errors"] = StartRuleErrors(asm, text);
                }
                else if (mode == "visitor")
                {
                    foreach (var kv in Visitor(asm, text)) rec[kv.Key] = kv.Value;
                }
                else { rec["exception_type"] = "adapter.UnknownMode"; rec["exception_message"] = mode; }
                results.Add(rec);
            }
            var report = new Dictionary<string, object>
            {
                ["adapter"] = "VbSparkleSites",
                ["runtime"] = System.Runtime.InteropServices.RuntimeInformation.FrameworkDescription,
                ["os"] = System.Runtime.InteropServices.RuntimeInformation.OSDescription,
                ["vbsparkle_assembly"] = asm.FullName,
                ["vbsparkle_informational_version"] = asm.GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion,
                ["vbsparkle_dll_sha256"] = File.Exists(dll) ? Sha256Hex(File.ReadAllBytes(dll)) : null,
                ["results"] = results,
            };
            if (args.Length == 3)
            {
                var culture = CultureInfo.CurrentCulture;
                report["culture"] = culture.Name;
                report["decimal_separator"] = culture.NumberFormat.NumberDecimalSeparator;
                report["group_separator"] = culture.NumberFormat.NumberGroupSeparator;
            }
            File.WriteAllText(args[1], JsonSerializer.Serialize(report, new JsonSerializerOptions { WriteIndented = true, Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping }) + "\n", new UTF8Encoding(false));
            return 0;
        }
    }
}
