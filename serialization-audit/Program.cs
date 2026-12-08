using System;
using System.Globalization;
using System.IO;
using System.Text.RegularExpressions;
using MathNet.Symbolics;

static string Bits(double value) => BitConverter.DoubleToInt64Bits(value).ToString("x16");
var invariant = CultureInfo.InvariantCulture;
if (args.Length != 3)
    throw new ArgumentException("Provide a division CSV, an authentic locale token, and an output path.");

using var output = new StreamWriter(args[2]);
output.WriteLine("source,division_bits,reciprocal_product_bits,mathnet_bits,published_number_bits,wine_numeric_equal");
foreach (var line in File.ReadLines(args[0]))
{
    var f = line.Split(',');
    if (f[0] == "site")
        continue;
    if (f.Length != 5 || !Regex.IsMatch(f[0], @"^s-[0-9a-f]{32}$"))
        throw new InvalidDataException("Malformed authentic operand record.");
    double numerator = Int32.Parse(f[1], NumberStyles.AllowLeadingSign, invariant);
    double denominator = Int32.Parse(f[2], NumberStyles.AllowLeadingSign, invariant);
    if (denominator == 0.0)
        throw new InvalidDataException("Denominator must be nonzero.");
    double native = numerator / denominator;
    double reciprocal = numerator * (1.0 / denominator);
    SymbolicExpression left = numerator;
    SymbolicExpression right = denominator;
    double symbolic = (left / right).RealNumberValue;
    double printed = double.Parse(f[3], NumberStyles.Float, invariant);
    output.WriteLine(string.Join(",",f[0],Bits(native),Bits(reciprocal),Bits(symbolic),Bits(printed),f[4]));
}

if (args[1] != "0.5")
    throw new InvalidDataException("Only the original timer literal is allowed.");
Console.WriteLine("culture,original,normalized,dotnet_current_style,explicit_fixed_point");
foreach (var culture in new[] {invariant, CultureInfo.GetCultureInfo("en-US"), CultureInfo.GetCultureInfo("uk-UA")})
{
    CultureInfo.CurrentCulture = culture;
    string transformed = args[1].Replace(".", ",", StringComparison.Ordinal);
    double observed = double.Parse(transformed);
    double fixedParse = double.Parse(args[1], NumberStyles.Float, invariant);
    Console.WriteLine(string.Join(",", culture.Name == "" ? "invariant" : culture.Name,
                                     args[1], '"' + transformed + '"',
                                     observed.ToString("R", invariant), fixedParse.ToString("R", invariant)));
}
