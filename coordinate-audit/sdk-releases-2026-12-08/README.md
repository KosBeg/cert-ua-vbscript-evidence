# Перевірка координат у трьох випусках SARIF SDK

Додаток до статті «Перевірка джерельних координат і локальних станів VBScript в аналізі кіберінцидентів». Вимірювання від 8 грудня 2026 року. Використано байтові ділянки й адаптер C# зафіксованої п’ятої редакції. [Базовий коміт](https://github.com/KosBeg/cert-ua-vbscript-evidence/tree/ad7aef234b039c67ca91b7c8e121716c08828243).

Порівняно Microsoft SARIF SDK 5.8.0, 5.9.0 і 5.10.0. Адаптер зібрано .NET SDK 8.0.428 на Linux з одного джерельного файла, SHA-256 `9d71e51254eb4a011d18cb673e084e88d30cc338860b46c9817c1372701e9dbd`. У трьох проєктах змінено точну версію `Sarif.Sdk`. Інші пакети й версії в `.deps.json` збігаються. Підписи трьох пакетів перевірено командою `dotnet nuget verify --all`. У журналах наведено SHA-256 пакета, завантаженої бібліотеки та збірки адаптера. [SDK 5.8.0](https://www.nuget.org/packages/Sarif.Sdk/5.8.0) · [SDK 5.9.0](https://www.nuget.org/packages/Sarif.Sdk/5.9.0) · [SDK 5.10.0](https://www.nuget.org/packages/Sarif.Sdk/5.10.0).

## Результати

| Набір запитів | Кількість для кожної версії | Результат у версіях 5.8.0, 5.9.0 і 5.10.0 |
| --- | ---: | --- |
| Історичні регіони | 12 | Окреме читання текстових координат повернуло інші межі у 12. |
| Виправлені регіони | 12 | Один регіон має узгоджені текстові та байтові межі. В 11 записах збережено байтові координати. |
| Розширена серія | 267 | Узгоджені текстові та байтові межі у 199, байтові координати у 68. |
| 68 місць, ISO-8859-1 із CRLF/LF | 68 | Усі 68 текстових локаторів відтворили відповідні байтові ділянки. |
| Ті самі 68 місць, із додатковим U+0085 | 68 | 54 локатори повернули ті самі байти, 12 дали інші межі, для двох метод повідомив, що номер рядка поза діапазоном. |

У кожній версії звірено 427 записів результатів, зокрема повторні розв’язання тих самих ділянок під різними умовами. Для пакета 5.9.0 та 5.10.0 всі опубліковані поля результатів кожного запису збіглися з базовим 5.8.0. У всіх 136 викликах серії розділювачів рядків збіглися прогнозовані межі або винятки.

ISO-8859-1 є контрольним припущенням про декодування джерельних файлів. Висновок стосується окремого використання `FileRegionsCache.PopulateTextRegionProperties` зі сталим індексом рядків у перелічених випусках. Файлове і текстове читання перевірено за журнальними координатами, автентичними байтами та контрольними сумами. Правило `run.newlineSequences` описане у § 3.14.26 SARIF 2.1.0. [Стандарт OASIS](https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html).

## Відтворення

Для перегляду достатньо `results/*/summary.json` і журналів. Перші 136 результатів у `sdk.json` подано за двома конвенціями. У `archived-regions.json` наведено 291 результат попередніх серій. Для розширеної серії опубліковано ознаки збігу та їхній підрахунок. Підсумки й журнали стосуються одного вихідного корпусу.

Для нового вимірювання потрібні Linux, Python 3.11 або новіший, .NET SDK 8, bubblewrap і каталог локальних оригіналів. Укажіть абсолютні шляхи до базового коміту, цього додатка, своїх архівованих оригіналів та робочого каталогу. `sha256sum -c SHA256SUMS` перевіряє файли додатка.

```bash
base=/absolute/path/to/reproduction-at-pinned-commit
audit=/absolute/path/to/this-directory
samples=/absolute/path/to/authenticated-originals
work=/absolute/path/to/working-directory
dotnet_bin=$(command -v dotnet)
mkdir -p "$work"
export NUGET_PACKAGES="$work/nuget"

for version in 5.8.0 5.9.0 5.10.0; do
  mkdir -p "$work/$version"
  cp "$base/coordinate-audit/sdk/Program.cs" "$work/$version/"
  sed "s/\[5\.8\.0\]/[$version]/" \
    "$base/coordinate-audit/sdk/RegionAudit.csproj" > "$work/$version/RegionAudit.csproj"
  "$dotnet_bin" build "$work/$version/RegionAudit.csproj" -c Release
  package="$NUGET_PACKAGES/sarif.sdk/$version/sarif.sdk.$version.nupkg"
  "$dotnet_bin" nuget verify --all "$package"
  python3 -IB "$audit/replay_version.py" "$base" "$samples" "$dotnet_bin" \
    "$work/$version/bin/Release/net8.0/RegionAudit.dll" "$package" \
    "$work/$version/measured" --archived-regions
done
```

Для відтворення окремо звіряйте ідентифікатори й результати викликів. Контрольні суми локально зібраного адаптера можуть відрізнятися через середовище складання. Дані для тієї ж версії SDK мають відповідати опублікованим полям `cases` та підсумкам.
