// Program.cs — Mono.Cecil 0.11.6
// Usage: Program <in-library.dll> <scratch-out.dll> <control|direct> [--audit]
using System;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using Mono.Cecil;
using Mono.Cecil.Cil;

static class Program
{
    static readonly string[] AllowedSha256 =
    {
        "52b02c4eb34d54638746f7089b26374cd17c7b9740b8482f5743b8b2a778dc95",
        "a994c5fdab0b987b783ecc51f533fe9c7ff72e447bbd3afc3d11f7b6a972fdf1",
    };

    const string FactoryName = "Real";

    static int Main(string[] args)
    {
        try { Run(args); return 0; }
        catch (InvalidOperationException e) { Console.Error.WriteLine("ABORT: " + e.Message); return 1; }
    }

    static void Abort(string msg) => throw new InvalidOperationException(msg);

    static void Run(string[] args)
    {
        if (args.Length < 3 || args.Length > 4) Abort("usage: <in.dll> <scratch-out.dll> <control|direct> [--audit]");
        string inPath = Path.GetFullPath(args[0]);
        string outPath = Path.GetFullPath(args[1]);
        string mode = args[2];
        bool audit = args.Length == 4 && args[3] == "--audit";
        if (args.Length == 4 && !audit) Abort("unknown option: " + args[3]);
        if (mode != "control" && mode != "direct") Abort("mode must be 'control' or 'direct'");
        if (inPath == outPath) Abort("output must differ from input");

        // Hash the exact bytes we then parse (no re-read between check and use).
        byte[] bytes = File.ReadAllBytes(inPath);
        string sha = Convert.ToHexString(SHA256.HashData(bytes)).ToLowerInvariant();
        if (!AllowedSha256.Contains(sha)) Abort("input SHA-256 not in allowed set: " + sha);

        var module = ModuleDefinition.ReadModule(new MemoryStream(bytes));
        var type = module.GetType("MathNet.Symbolics", "SymbolicExpression")
                   ?? throw new InvalidOperationException("SymbolicExpression not found");
        if (type.IsValueType) Abort("SymbolicExpression is a value type; unexpected");

        // Target: exactly one op_Division(SymbolicExpression, SymbolicExpression)
        var targets = type.Methods.Where(m => m.Name == "op_Division" && m.IsStatic
            && m.Parameters.Count == 2
            && m.Parameters.All(p => p.ParameterType.FullName == type.FullName)).ToList();
        if (targets.Count != 1) Abort("op_Division match count = " + targets.Count);
        var target = targets[0];

        // Shape precondition: Operators.invert then Operators.multiply, never Operators.divide.
        var callNames = target.Body.Instructions
            .Where(i => (i.OpCode == OpCodes.Call || i.OpCode == OpCodes.Callvirt) && i.Operand is MethodReference)
            .Select(i => (MethodReference)i.Operand)
            .Where(m => m.DeclaringType.Name == "Operators")
            .Select(m => m.Name).ToList();
        int inv = callNames.IndexOf("invert"), mul = callNames.IndexOf("multiply");
        if (inv < 0 || mul < 0 || inv > mul || callNames.Contains("divide"))
            Abort("op_Division body is not the expected invert→multiply shape: [" + string.Join(", ", callNames) + "]");

        if (audit) Audit("before", target);

        // Count storage: private static field + public static getter (read-only to callers).
        const string FieldName = "__entryCount", GetterName = "GetEntryCount";
        if (type.Fields.Any(f => f.Name == FieldName) || type.Methods.Any(m => m.Name == GetterName))
            Abort("count members already present");
        var field = new FieldDefinition(FieldName, FieldAttributes.Private | FieldAttributes.Static, module.TypeSystem.Int32);
        type.Fields.Add(field);
        var getter = new MethodDefinition(GetterName,
            MethodAttributes.Public | MethodAttributes.Static | MethodAttributes.HideBySig, module.TypeSystem.Int32);
        var gil = getter.Body.GetILProcessor();
        gil.Emit(OpCodes.Ldsfld, field);
        gil.Emit(OpCodes.Ret);
        type.Methods.Add(getter);

        var body = target.Body;
        var il = body.GetILProcessor();
        Instruction[] Increment() => new[]
        {
            il.Create(OpCodes.Ldsfld, field),
            il.Create(OpCodes.Ldc_I4_1),
            il.Create(OpCodes.Add),
            il.Create(OpCodes.Stsfld, field),
        };

        if (mode == "control")
        {
            // Keep the original body; prepend the counter. Existing branches to the old
            // first instruction keep targeting it, so loop-backs don't recount.
            var first = body.Instructions[0];
            foreach (var ins in Increment()) il.InsertBefore(first, ins);
        }
        else
        {
            // Resolve the exact members by Cecil metadata only; abort on any ambiguity.
            var rnv = type.Methods.Where(m => m.Name == "get_RealNumberValue" && m.IsPublic && !m.IsStatic
                && m.Parameters.Count == 0 && m.ReturnType.FullName == "System.Double").ToList();
            if (rnv.Count != 1) Abort("RealNumberValue getter match count = " + rnv.Count);

            var factories = type.Methods.Where(m => m.IsPublic && m.IsStatic && !m.HasGenericParameters
                && m.Name == FactoryName
                && m.Parameters.Count == 1 && m.Parameters[0].ParameterType.FullName == "System.Double"
                && m.ReturnType.FullName == type.FullName).ToList();
            if (factories.Count != 1)
                Abort("Double→SymbolicExpression factory match count = " + factories.Count
                      + " (" + string.Join(", ", factories.Select(f => f.FullName)) + ")");

            body.Instructions.Clear();
            body.Variables.Clear();
            body.ExceptionHandlers.Clear();
            target.DebugInformation.SequencePoints.Clear();
            target.DebugInformation.Scope = null;

            foreach (var ins in Increment()) il.Append(ins);
            il.Emit(OpCodes.Ldarg_0);
            il.Emit(OpCodes.Callvirt, rnv[0]);
            il.Emit(OpCodes.Ldarg_1);
            il.Emit(OpCodes.Callvirt, rnv[0]);
            il.Emit(OpCodes.Div);                       // binary64 division
            il.Emit(OpCodes.Call, factories[0]);
            il.Emit(OpCodes.Ret);
        }

        if (audit) Audit("after", target);

        // CreateNew: never overwrite an existing file.
        using var fs = new FileStream(outPath, FileMode.CreateNew, FileAccess.Write);
        module.Write(fs);
        Console.WriteLine($"mode={mode} input_sha256={sha}");
    }

    static void Audit(string label, MethodDefinition m)
    {
        Console.WriteLine($"-- method-reference audit ({label}): {m.FullName}");
        foreach (var i in m.Body.Instructions.Where(i => i.Operand is MethodReference || i.Operand is FieldReference))
            Console.WriteLine($"   {i.OpCode,-9} {i.Operand}");
    }
}
