using System.Globalization;
using System.Reflection;
using System.Runtime.InteropServices;
using System.Runtime.Loader;
using System.Security.Cryptography;
using System.Text.Json;

if (args.Length != 7)
{
    Console.Error.WriteLine("usage: CultureReplay adapter.dll work.json output.json metadata.json culture decimal|@default group|@default");
    return 2;
}

var adapterPath = Path.GetFullPath(args[0]);
var baseline = args[4] == "invariant" ? CultureInfo.InvariantCulture : CultureInfo.GetCultureInfo(args[4]);
var effective = (CultureInfo)baseline.Clone();
if (args[5] != "@default")
    effective.NumberFormat.NumberDecimalSeparator = args[5];
if (args[6] != "@default")
    effective.NumberFormat.NumberGroupSeparator = args[6];

var context = new AdapterContext(adapterPath);
var adapter = context.LoadFromAssemblyPath(adapterPath);
var entry = adapter.EntryPoint ?? throw new InvalidDataException("Missing adapter entry point");
var previous = CultureInfo.CurrentCulture;
int exitCode;
try
{
    CultureInfo.CurrentCulture = effective;
    // With two arguments the unmodified adapter uses the calling thread's culture.
    exitCode = (int)entry.Invoke(null, new object[] { new[] { args[1], args[2] } })!;
}
finally
{
    CultureInfo.CurrentCulture = previous;
}

var report = new
{
    os = RuntimeInformation.OSDescription,
    runtime = RuntimeInformation.FrameworkDescription,
    culture = baseline.Name,
    defaultSeparators = Separators(baseline),
    effectiveSeparators = Separators(effective),
    adapterSha256 = Digest(adapterPath),
    workSha256 = Digest(args[1]),
    exitCode
};
File.WriteAllText(args[3], JsonSerializer.Serialize(report, new JsonSerializerOptions { WriteIndented = true }) + "\n");
return exitCode;

static string[] Separators(CultureInfo culture) =>
    [culture.NumberFormat.NumberDecimalSeparator, culture.NumberFormat.NumberGroupSeparator];

static string Digest(string path) => Convert.ToHexString(SHA256.HashData(File.ReadAllBytes(path))).ToLowerInvariant();

sealed class AdapterContext(string assemblyPath) : AssemblyLoadContext
{
    private readonly AssemblyDependencyResolver resolver = new(assemblyPath);

    protected override Assembly? Load(AssemblyName name)
    {
        var resolved = resolver.ResolveAssemblyToPath(name);
        return resolved == null ? null : LoadFromAssemblyPath(resolved);
    }
}
