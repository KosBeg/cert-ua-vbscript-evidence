# Скалярні перетворення VBScript і походження спостережень

Пакет відтворення до двох рукописів Костянтина Бегунця. Версію зафіксовано у `VERSION`. Перший рукопис досліджує читання, обчислення і друк числових виразів. Другий перевіряє відповідність координат SARIF перевіреним байтовим адресам. Джерелом емпіричних входів є офіційні бюлетені CERT-UA. Значення у `SARIF_EXPORTER_VERSION` відтворює версію експортера, зафіксовану в раніших дослідах.

[Тринадцята редакція. Звірка пов’язаних ділянок SARIF](revision13/README.md).

[Одинадцята редакція. Електронні додатки й перевірка одиниць текстових координат](revision11/README.md).

[Восьма редакція. Формальні умови, схеми та електронні додатки до двох статей](revision8/README.md).

[Сьома редакція. Підтип після повторного читання vbSparkle і контекстне виправлення координат SARIF](revision7/README.md).

[Шоста редакція. Розширена вибірка, повний ремонт координат SARIF та перевірка у Code – OSS](revision6/README.md).

## Відтворення підсумків

У корені пакета потрібні Python 3.11 або новіший і стандартна бібліотека. Для звіряння відбитків використовується `sha256sum`.

```sh
sha256sum -c SHA256SUMS
python3 -IB code/check_revision.py
python3 -IB code/verify_revision3.py --out reproduced-revision3.json
cmp revision3.json reproduced-revision3.json
```

Перша перевірка Python відтворює базові порівняння та додаткову серію спостережень індексу циклу. Друга обчислює підсумки опублікованої третьої редакції із зафіксованих журналів. Вона звіряє модель ділення, вимірювання локалей, результати Chr, відновлення координат і спостереження за двома відвідуваннями присвоєння. Вихід для порівняння створюється поза маніфестом. `CONDITIONS.md` описує походження зразків та одиниці підрахунку.

## Стаття про числові перетворення

| Каталог | Матеріал |
| --- | --- |
| `scalar/`, `typed-ir/`, `native/` | 207 первинних позицій, типізовані AST та IR, дві політики друку й спостереження WSH і Wine |
| `serialization-audit/` | 54 пари операндів і біти двох способів ділення, геші завантажених модулів, 391 зовнішня заміна, 188 місць заміни внутрішнього CLng, 394 порівняння Chr і 40 налаштувань локалі .NET на Windows та Linux |
| `intermediate/`, `consumers/` | Спостереження окремих вузлів CLng і булеві порівняння викликів Chr |
| `native-locale/` | Повторення під LCID 1033 і 1058, нативні числові журнали й два дослівні операнди з додаткового контейнера |
| `timer/`, `formal/` | Числовий крок, межа, умова досліду та SMT-перевірка означеної моделі знакової арифметики |

`scalar/positions.csv` містить 207 місць, 195 різних текстів і вісім файлів-джерел. Стабільний ідентифікатор місця пов’язує вираз, типізований результат і записи хостів. Для аргументів Chr публічний порядок визначається ідентифікатором із `code/export_scalar.py`. Локальні досліди над одним виразом можна перевірити за окремим рядком і відповідним журналом.

## Стаття про координати і локальний стан

| Каталог | Матеріал |
| --- | --- |
| `coordinate-audit/` | Історичний SARIF, 12 перевірок двох подань одного місця, підсумок 267 регіонів, 77 індивідуальних регіонів, умовне відновлення 11 рядків і стовпців за 24 декодувань |
| `cut-audit/` | Окремі знаменники для статики й умовних кроків, нативні журнали двох відвідувань, два кодування порядку в окремих потоках і перевірка Multitool |
| `conditions/`, `figure/` | Числові умови й автентичні обрізки офіційних рисунків з піксельними локаторами |
| `phase/`, `state-audit/`, `ablation/` | Заархівовані постановки попередніх серій і відповідні журнали |

У `cut-audit/cut-comparison.json` дев’ять статичних спостережень мають 36 попарних порівнянь. Три умовні позиції обліковуються окремо. Відновлення джерельних байтів і перевірка JSON Schema відповідають на різні питання. `coordinate-audit/sdk/results.json` фіксує незалежно відновлені SDK інтервали історичних і виправлених записів та вердикти для розширеного аудиту. Для 190 аргументів Chr публічна геометрія подана в підсумках. За доступу до оригіналів обидві перевірки обчислюють ці координати під час локального вимірювання. `cut-audit/visits/` містить перевірку відвідування і боку присвоєння на одному автентичному блоці.

У `cut-audit/scope/` два експорти мають однакові вимірювання. Відрізняється нумерація у вибірковому потоці. Вісім пар із відомими точками дозволяють виміряти помилку зіставлення різних потоків за локальним порядком. Відтворення `python3 -IB code/cut_scope_audit.py --root . --out reproduced-scope` перебудовує обидва документи. Також повторно перелічує допустимі вкладення двох вибіркових проєкцій у повний потік за порядком і значенням.

`cut-audit/loop-observations/` містить незалежну серію в іншому бюлетені. У двох запусках нативного WSH і двох Wine повна проба реєструє п’ять локальних значень індексу справжнього циклу, а вибіркова три. Звіт містить відбитки двох варіантів оригіналу та точні межі обох інструкцій циклу. Для перевірки байтів і повторного обчислення 15 попарних порівнянь та можливих вкладень використайте команду нижче. Параметр `--samples` можна опустити для повторного підрахунку за опублікованими журналами.

```sh
python3 -IB code/loop_observations.py --root . --samples /path/to/authenticated-samples --out reproduced-loop
cmp cut-audit/loop-observations/summary.json reproduced-loop/summary.json
```

## Походження і доступність

`origins/inventory.csv` містить 17 первинних оригіналів і зв’язки з файловими індикаторами. `coverage-audit/` документує додаткову перевірку доступності 25 індикаторів VBS та 85 індикаторів вебконтейнерів. Підтверджені байти чотирьох додаткових VBS і дев’яти HTA дали 13 файлів понад первинні 17. Це 30 підтверджених оригінальних файлів у реєстрах сумарно. Переважна частина первинних числових позицій походить із одного файла. Додаткові контейнери одного бюлетеня обліковуються за окремим протоколом, а точні числа для двох місць збережено окремо.

Якщо є локальні оригінали первинних 17 файлів, можна повторити перевірку діапазонів, стійкості кодування й контексту предикатів за байтами. `--samples` приймає шлях до каталогу цих файлів. Таблиці очікуваних хешів належать `origins/`, а додатковий пошук за доступністю описано в `coverage-audit/protocol.md` і `coverage-audit/container-protocol.md`.

```sh
python3 -IB code/verify_revision3.py --samples /path/to/authenticated-samples --out reproduced-revision3.json
cmp revision3.json reproduced-revision3.json
```

Для рисунків набори координат, контрольні суми й джерельні URL наведено разом з обрізками. Повні сценарії досліджених кіберінцидентів зберігаються поза пакетом.

## Повторний запуск вимірювальних засобів

На Linux зовнішні вимірювання потребують bubblewrap, Wine з cscript та .NET SDK 8. Для первинних позицій команда нижче готує дві окремі збірки адаптера й виконує в ізоляції тільки числові проби. Версії Wine і Microsoft WSH наведено у `scalar/environment.json` та `native/environment.json`.

```sh
python3 -IB code/vbs_differential.py --sites scalar/wine-input.csv --out measured --dotnet "$(command -v dotnet)" --versions 1.0.0,1.2.1.1 --runs 2
python3 -IB code/tool_culture.py --dotnet "$(command -v dotnet)" --legacy measured/_work/adapter_1_0_0/bin/adapter.dll --current measured/_work/adapter_1_2_1_1/bin/adapter.dll --out measured-tool-locale.json
python3 -IB code/windows_culture_audit.py --root . --logs serialization-audit/windows-culture --out measured-platform-locale.json
```

Остання команда повторно обробляє зафіксовані результати Windows NLS і Linux ICU. Для нового вимірювання на Windows той самий адаптер запускається зі спільним входом із `tool_culture.authentic_work`. Третій аргумент адаптера задає `CultureInfo`, а `DOTNET_SYSTEM_GLOBALIZATION_USENLS=1` вибирає NLS. Відбиток потрібного Windows Runtime наведено в `serialization-audit/windows-culture/runtime.json`.

Окремий запуск змінює лише розділювачі в процесі Linux. Команди повторюють 24 умови, вибираючи знаки, уже виміряні в Windows і Linux. Без шляхів до двійкових програм скрипт обчислює підсумок із зафіксованих спостережень у каталозі `--out`.

```sh
dotnet build serialization-audit/culture-intervention/CultureReplay.csproj -c Release -o culture-bin
python3 -IB code/culture_intervention.py --root . --dotnet "$(command -v dotnet)" --runner culture-bin/CultureReplay.dll --legacy measured/_work/adapter_1_0_0/bin/adapter.dll --current measured/_work/adapter_1_2_1_1/bin/adapter.dll --out measured-number-separators
```

Модель ділення можна повторити у каталозі `serialization-audit`. В окремій копії `Rounding.csproj` версія залежності `[0.21.0]` відтворює старішу серію з `legacy-division/`. Після запуску порівняйте бітові поля з відповідним `bits.csv`. Версії та відбитки бібліотек наведено в `assemblies.json`.

```sh
dotnet run -c Release --project serialization-audit/Rounding.csproj -- serialization-audit/authentic-divisions.csv 0.5 measured-division.csv
z3 -smt2 formal/guarded-addsub.smt2
```

`serialization-audit/dependency-audit/` містить окремий проєкт .NET, який запускає підготовлений адаптер на тих самих 54 автентичних виразах, а потім фіксує SHA-256 двох завантажених у процесі модулів. Повторити облік завантажених залежностей можна за допомогою вже зібраних адаптерів з команди вище.

```sh
dotnet build serialization-audit/dependency-audit/DependencyAudit.csproj -c Release -o dependency-bin
python3 -IB code/dependency_audit.py --root . --work division-work.json
mkdir reproduced-dependencies
dotnet dependency-bin/DependencyAudit.dll measured/_work/adapter_1_0_0/bin/adapter.dll division-work.json reproduced-dependencies/1.0.0-output.json reproduced-dependencies/1.0.0-loaded.json
dotnet dependency-bin/DependencyAudit.dll measured/_work/adapter_1_2_1_1/bin/adapter.dll division-work.json reproduced-dependencies/1.2.1.1-output.json reproduced-dependencies/1.2.1.1-loaded.json
python3 -IB code/dependency_audit.py --root . --results reproduced-dependencies --out reproduced-dependencies/summary.json
```

У `serialization-audit/arithmetic-control/` окремий проєкт готує контрольну копію офіційної MathNet.Symbolics з лічильником входів до оператора або з лічильником і прямим діленням. Він приймає лише дві точні контрольні суми MathNet.Symbolics, зазначені в реєстрі. Для кожної збірки vbSparkle скопіюйте її каталог `bin` до двох різних робочих каталогів. Підготуйте змінену MathNet.Symbolics в окремому шляху для потрібного режиму, а потім помістіть її у відповідну копію адаптера. Штатний адаптер та інші залежності беруться з тієї самої збірки.

```sh
dotnet build serialization-audit/arithmetic-control/PinnedArithmetic.csproj -c Release -o arithmetic-bin
dotnet arithmetic-bin/PinnedArithmetic.dll measured/_work/adapter_1_2_1_1/bin/MathNet.Symbolics.dll arithmetic-bin/control-MathNet.Symbolics.dll control --audit
dotnet arithmetic-bin/PinnedArithmetic.dll measured/_work/adapter_1_2_1_1/bin/MathNet.Symbolics.dll arithmetic-bin/direct-MathNet.Symbolics.dll direct --audit
python3 -IB code/dependency_audit.py --root . --intervention serialization-audit/arithmetic-control/runs --out measured-arithmetic.json
```

Щоб повторити вимірювання, запустіть `DependencyAudit.dll` із копією адаптера для кожного режиму і тим самим `division-work.json`. П’ятий аргумент після шляхів до виходу і реєстру модулів задає файл лічильника. Вміст `*-il.txt` походить зі стандартного виводу програми підготовки копії. Підсумок звіряє біти надрукованих результатів, виміряні входи до оператора і геші завантажених залежностей.

Відповіді SMT зафіксовано в `formal/solver.txt` і перевірено двома реалізаціями. Для другого запуску потрібний Python із встановленим `cvc5==1.3.3`. `python3 -B formal/check_with_cvc5.py` відтворює ті самі чотири вердикти.

Для нативних проб потрібен штатний Microsoft cscript. `py -3 -IB code/native_observer.py --out native-results` вимірює первинну серію у Windows. `--prepare-only` лише створює вимірювальні сценарії. Додаткові зафіксовані проби містять власні входи й журнали в `native-locale/`, `serialization-audit/substitution/` і `cut-audit/visits/`. Для двох відвідувань `python3 -IB code/visit_audit.py prepare --out visit-probes` відтворює обидві проби. Порівняння їхніх текстових журналів виконується підкомандою `audit --full ... --overlap ... --out ...`.

У серії Chr опубліковано лише порівняння результатів автентичних аргументів та їхніх числових замін. Порядок оригінального сценарію не використовується. Пробу генерує перша команда. Після запуску кожного файла зі створеного каталогу через `cscript //nologo` збережіть його стандартний вивід у файл із тим самим іменем і розширенням `.txt`. Друга команда показує відтворення за наданими нативними журналами, а `--logs` можна спрямувати на нові журнали.

```sh
python3 -IB code/consumer_roundtrip.py --root . --probes measured-chr-probes
python3 -IB code/consumer_roundtrip.py --root . --logs serialization-audit/consumer-roundtrip/native-1 --out measured-chr.json
```

Для повторення проєкції спільної змінної `waited` додайте `--overlap-name waited` до команд `prepare` та `audit` інструмента `visit_audit.py`. Вихідні спостереження і результати двох завантажень Windows є в `cut-audit/visits/waited/`.

Для незалежного читача регіонів у каталозі `coordinate-audit/sdk/` є проєкт, прив’язаний до `Sarif.Sdk` 5.8.0. Адаптер перевіряє геш вхідного файла і ділянки, передає SDK лише координати та записує числові результати без вмісту рядків. Повторне вимірювання потребує первинних локальних оригіналів. Multitool перевіряє структуру вже опублікованих документів без оригіналів.

```sh
dotnet build coordinate-audit/sdk/RegionAudit.csproj -c Release -o sdk-bin
python3 -IB code/sdk_region_audit.py --samples /path/to/authenticated-samples --dotnet "$(command -v dotnet)" --adapter sdk-bin/RegionAudit.dll --out measured-sdk.json
dotnet tool install Sarif.Multitool --tool-path sarif-bin --version 5.8.0
python3 -IB code/sarif_multitool_audit.py --tool sarif-bin/sarif --out measured-sarif.json
```

`coordinate-audit/relative-repair/` показує, за якої явно зазначеної множини декодувань можна відновити рядки і стовпці у 11 історичних регіонах. `conditional.sarif` містить байтові та спільні відносні координати. Абсолютне зміщення в цих регіонах лишається залежним від декодування. Команди нижче відтворюють вхідні координати, звіряють їх через той самий SDK і підраховують успішні повторення.

```sh
python3 -IB code/conditional_geometry.py --root . --samples /path/to/authenticated-samples --out measured-relative
dotnet sdk-bin/RegionAudit.dll measured-relative/requests.json /path/to/authenticated-samples measured-relative/sdk.json
python3 -IB code/conditional_geometry.py --root . --out measured-relative --measurements measured-relative/sdk.json
```

Окрема серія для п’яти позицій після багатобайтових префіксів міститься в `coordinate-audit/prefix-audit/`. Її можна повторити тими самими трьома командами, використавши `encoding_prefix_audit.py` замість `conditional_geometry.py` і окремий каталог виходу. У файлах оприлюднено лише координати, геші та логічні результати.

У `coordinate-audit/newline-policy/` зіставлено координати тих самих 68 автентичних ділянок у п’яти файлах. Обидва документи використовують контрольне декодування ISO-8859-1. У першому розділювачі CRLF і LF, у другому додано U+0085. Байти джерел, геші й байтові інтервали однакові. Відрізняються 14 текстових локаторів. Обидва набори одержано за відповідною декларацією поділу рядків. Це похідні документи для зіставлення двох трактувань.

Команда `python3 -IB code/newline_audit.py --verify-archive` повторює підрахунок із журналів. Повний повтор зі звіреними оригінальними файлами та адаптером, зібраним наведеною вище командою, ізолює кожний виклик `FileRegionsCache` і порівнює відновлені байти. У цьому виклику індекс рядків використовує власний набір розділювачів. `sdk.json` містить повернуті координати й два випадки виходу номера рядка за діапазон. Вихідні файли однакові у двох повторних запусках. `schema-check.json` містить окрему перевірку схеми 2.1.0 і проєкту 2.2 CSD 01 після зміни тільки полів версії та адреси схеми. Відновлення байтових діапазонів перевірялося в серії 2.1.0.

```sh
python3 -IB code/newline_audit.py --samples /path/to/authenticated-samples --out measured-newlines --dotnet "$(command -v dotnet)" --sdk-adapter sdk-bin/RegionAudit.dll
```

Пропрієтарні компоненти Windows, сторонні двійкові пакети та ключі сервісів доступу до матеріалів не входять до цього репозиторію. Походження кожного набору задокументовано у відповідному каталозі.

Два рисунки з журналів можна відтворити командою `python3 -B code/plot_figures.py --out reproduced-figures`. Для цього використовувалися Matplotlib 3.11.2 і шрифт DejaVu Sans.
