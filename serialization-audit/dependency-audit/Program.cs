using System.Reflection;
using System.Runtime.Loader;
using System.Security.Cryptography;
using System.Text.Json;

if (args.Length is not (4 or 5))
{
    Console.Error.WriteLine("usage: DependencyAudit adapter.dll work.json output.json assemblies.json [division-count.txt]");
    return 2;
}

var adapterPath = Path.GetFullPath(args[0]);
var context = new AdapterContext(adapterPath);
var adapter = context.LoadFromAssemblyPath(adapterPath);
var entry = adapter.EntryPoint ?? throw new InvalidDataException("Missing adapter entry point");
var result = (int)entry.Invoke(null, new object[] { new[] { args[1], args[2], "invariant" } })!;
if (result != 0)
    return result;

var researchNames = new[] { "vbSparkle", "MathNet.Symbolics" };
var info = researchNames.Select(name =>
{
    var dll = context.Assemblies.Single(a => a.GetName().Name == name);
    return new { name, identity = dll.FullName, informationalVersion = dll.GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion,
                 sha256 = Convert.ToHexString(SHA256.HashData(File.ReadAllBytes(dll.Location))).ToLowerInvariant() };
});
File.WriteAllText(args[3], JsonSerializer.Serialize(info, new JsonSerializerOptions { WriteIndented = true }) + "\n");
if (args.Length == 5)
{
    var mathNet = context.Assemblies.Single(a => a.GetName().Name == "MathNet.Symbolics");
    var expression = mathNet.GetType("MathNet.Symbolics.SymbolicExpression", throwOnError: true)!;
    var counter = expression.GetMethod("GetEntryCount", BindingFlags.Public | BindingFlags.Static)
                  ?? throw new InvalidDataException("The controlled arithmetic library has no division counter");
    File.WriteAllText(args[4], ((int)counter.Invoke(null, null)!).ToString(
        System.Globalization.CultureInfo.InvariantCulture) + "\n");
}
return 0;

sealed class AdapterContext(string assemblyPath) : AssemblyLoadContext
{
    private readonly AssemblyDependencyResolver resolver = new(assemblyPath);

    protected override Assembly? Load(AssemblyName name)
    {
        var resolved = resolver.ResolveAssemblyToPath(name);
        return resolved == null ? null : LoadFromAssemblyPath(resolved);
    }
}
