using Microsoft.CodeAnalysis.Sarif;
using System.Reflection;
using System.Security.Cryptography;
using System.Text;
using System.Text.Json;

if (args.Length != 3)
{
    Console.Error.WriteLine("usage: RegionAudit <requests.json> <sample-directory> <out.json>");
    return 2;
}

var settings = new JsonSerializerOptions { WriteIndented = true, PropertyNamingPolicy = JsonNamingPolicy.CamelCase };
var requests = JsonSerializer.Deserialize<Request[]>(File.ReadAllText(args[0]), settings)!;
var sdk = typeof(FileRegionsCache).Assembly;
Encoding.RegisterProvider(CodePagesEncodingProvider.Instance);
var rows = new List<Row>();
foreach (var group in requests.GroupBy(x => (x.SourceSha256, x.Codec, x.PreambleBytes)))
{
    var first = group.First();
    var cache = new FileRegionsCache();
    if (first.Name != Path.GetFileName(first.Name) || first.Name is "." or "..")
        throw new InvalidDataException("registry entry is not a file name");
    var path = Path.GetFullPath(Path.Combine(args[1], first.Name));
    var bytes = File.ReadAllBytes(path);
    if (Digest(bytes) != first.SourceSha256)
        throw new InvalidDataException("original file digest did not match the inventory");

    var codec = SelectCodec(first.Codec);
    int preamble = first.PreambleBytes;
    var text = codec.GetString(bytes.AsSpan(preamble));
    if (!codec.GetBytes(text).AsSpan().SequenceEqual(bytes.AsSpan(preamble)))
        throw new InvalidDataException("decoded source did not round trip in its comparison codec");
    var uri = new Uri(path);

    foreach (var request in group)
    {
        var region = request.Region;
        var rawHash = Digest(bytes.AsSpan(region.ByteOffset, region.ByteLength));
        if (rawHash != request.SpanSha256)
            throw new InvalidDataException("byte region digest did not match the archived observation");
        var full = cache.PopulateTextRegionProperties(region, uri, populateSnippet: false, fileText: text);
        if (region.StartLine == 0 && region.CharOffset < 0)
        {
            rows.Add(new Row(request.Id, request.Group, ReferenceEquals(region, full), true, null, null, null));
            continue;
        }

        var textRegion = region.DeepClone();
        textRegion.ByteOffset = -1;
        textRegion.ByteLength = -1;
        textRegion = cache.PopulateTextRegionProperties(textRegion, uri, populateSnippet: false, fileText: text);
        var before = text.AsSpan(0, textRegion.CharOffset);
        var included = text.AsSpan(textRegion.CharOffset, textRegion.CharLength);
        var start = preamble + codec.GetByteCount(before);
        var end = start + codec.GetByteCount(included);
        bool same = start == region.ByteOffset && end == region.ByteOffset + region.ByteLength;
        rows.Add(new Row(request.Id, request.Group, ReferenceEquals(region, full), true, start, end, same));
    }
}

var report = new
{
    sdkVersion = sdk.GetCustomAttribute<AssemblyInformationalVersionAttribute>()?.InformationalVersion,
    sdkSha256 = Digest(File.ReadAllBytes(sdk.Location)),
    cases = rows.OrderBy(x => x.Id)
};
File.WriteAllText(args[2], JsonSerializer.Serialize(report, settings) + "\n");
return 0;

static string Digest(ReadOnlySpan<byte> bytes) => Convert.ToHexString(SHA256.HashData(bytes)).ToLowerInvariant();

static Encoding SelectCodec(string name) => name switch
{
    "ascii" => Encoding.GetEncoding("us-ascii", EncoderFallback.ExceptionFallback, DecoderFallback.ExceptionFallback),
    "utf-8" => new UTF8Encoding(false, true),
    "utf-16-le" => new UnicodeEncoding(false, false, true),
    "utf-16-be" => new UnicodeEncoding(true, false, true),
    "latin-1" => Encoding.Latin1,
    "cp1251" => Encoding.GetEncoding(1251, EncoderFallback.ExceptionFallback, DecoderFallback.ExceptionFallback),
    "cp1252" => Encoding.GetEncoding(1252, EncoderFallback.ExceptionFallback, DecoderFallback.ExceptionFallback),
    _ => throw new InvalidDataException("unrecognized comparison codec")
};

record Request(int Id, string Group, string Name, string SourceSha256, string SpanSha256,
               string Codec, int PreambleBytes, Region Region);
record Row(int Id, string Group, bool SdkReturnedInput, bool ByteDigestMatches,
           int? TextByteStart, int? TextByteEnd, bool? TextAndByteAgree);
