# Перевірки для шостої редакції

Нова серія охоплює 97 файлів із 20 бюлетенів CERT-UA. Для кожного в реєстрі є посилання на бюлетень, MD5 і SHA-256 із того самого рядка розділу «Файли», місце цього рядка та SHA-256 архівної відповіді офіційного API. Попередні 17 файлів також доступні для повторення окремих вимірювань. У поточній локальній вибірці це 114 файлів із 26 бюлетенів. Відповідь API і власне файл мають різні контрольні суми.

`corpus/scalar-screen.json` відділяє кількість файлів і бюлетенів від кількості виразів. Із 97 нових файлів однозначний блок VBScript підтверджено в 65. Незмінений числовий профіль застосовано в межах цих блоків. Окрема перевірка простих умов і кроку For додала шість цілих літералів. Нову арифметичну форму розглянуто в 29 файлах одного бюлетеня. За однаковою схемою в кожному файлі взято чотири місця, по одному для кожної пари ширини літерала і смуги результату. З іншими 50 місцями це становить 166 хостових запитів. Хости одержували тільки числові вирази з перевіреними межами та обмеженим синтаксисом. Повний сценарій не потрібний для виконання цих запитів.

`coordinates/complete-repair.sarif` відповідає тим самим 12 історичним ділянкам, представленим в основних результатах і трасах. Зміни стосуються координат трасових копій. `coordinates/holdout-regions.sarif` містить геометрію 50 входжень ключових слів. Для пари документів `holdout-default.sarif` і `holdout-nel.sarif` джерельні байти ті самі, політики рядків відрізняються. ISO-8859-1 у цій парі є оголошеним контрольним прочитанням байтів.

`coordinates/viewer-results.json` отримано від виконання двох функцій перегляду у фіксованих ревізіях. Адаптер передавав довжини рядків і доступні позиції на контрольованому текстовому поданні й зберігав лише геометрію. У зіставленні основної та вкладеної копій текстова перевірка застосовувалася до відомого ASCII. Для документів із оголошеним ISO-8859-1 текстова перевірка використовувала саме його. Результат для представлення лише текстових координат і результат для документа як видано мають різні знаменники.

## Локальне відтворення

Збережені підсумки доступні без оригіналів. Для повного прогону потрібні перевірені байти з інвентарів `origins/inventory.csv` і `revision6/corpus/inventory.csv`. Для частини координат потрібна бібліотека `jsonschema==4.25.1`. Наступні приклади виконуються в корені репозиторію. Виходи створюються в нових директоріях.

```sh
python3 -IB revision6/replay/verify_release.py
python3 -IB revision6/replay/screen_delivery.py --base . --inventory revision6/corpus/inventory.csv --samples /path/to/research-copies --out /tmp/delivery-screen --scope extended
python3 -IB revision6/replay/deliberate_scalar_trials.py --base . --inventory revision6/corpus/inventory.csv --samples /path/to/research-copies --positions /tmp/delivery-screen/private-position-index.json --out /tmp/scalar-trials
python3 -IB revision6/replay/evaluate_integrity.py --base . --samples /path/to/research-copies --out /tmp/integrity --schema
python3 -IB revision6/replay/evaluate_heldout_geometry.py --base . --inventory revision6/corpus/inventory.csv --samples /path/to/research-copies --scalar-code revision6/replay --out /tmp/heldout
```

`verify_delivery.py` приймає `corpus/requested.tsv` і каталог початкових JSON-відповідей CERT-UA, відповідно до формату реєстру в `code/origins/certua_common.py`. SHA-256 початкових відповідей також доступні в `origins/articles-inspected.csv`. Якщо опублікована версія бюлетеня змінилася, можна незалежно перевірити той самий рядок MD5/SHA-256 за актуальним бюлетенем. Перевірка геша архівної відповіді застосовується саме до початкового знімка.

Для запуску під мікрософтовим рушієм збережіть згенеровану в `/tmp/scalar-trials` пробу `typed-lphase.vbs` на ізольованому носії, відкритому лише для читання, і отримайте стандартний вивід `cscript.exe //nologo`. Використано Windows PE 10.0.20348.587, VBScript 5.8.16384 і cscript 5.812. Порівняльна конфігурація Wine 11.22 використовує два свіжі префікси. Точний виклик sandbox для Wine є в `revision6/replay/wine_trials.py`. Аналіз запусків повертає групові підсумки.

```sh
python3 -IB revision6/replay/wine_trials.py --base . --trials /tmp/scalar-trials --wine-root /path/to/wine-root
python3 -IB revision6/replay/deliberate_scalar_trials.py --base . --out /tmp/scalar-trials --log /tmp/scalar-trials/wine-1.stdout --log /tmp/scalar-trials/wine-2.stdout
```

Дві версії vbSparkle перевірено тим самим адаптером, що й у `code/vbs_differential.py`. Засіб `scalar_tool_trial.py --help` показує аргументи для тих самих збірок із залежностями. Порівнюється надрукований числовий літерал з еталонним числом. Окремі вирази та коди аргументів масового набору у відкритому підсумку не подано. Детермінований відбір відтворюється з автентичних копій.

Для переглядачів використано вихідні функції з Microsoft SARIF Viewer 3.4.5, коміт `f3a0dc07fabe7d259742cc9d9745e41cbad64119`, і окремої реалізації vscode-sarif-viewer 0.2.0, коміт `0597716da93e37e04ee1dfa85db4138de81646e9`. Репозиторії й контрольні суми точних модулів наведено у відповідному зведенні. Для прямого повтору потрібний Node.js 26.13.1.

```sh
python3 -IB revision6/replay/prepare_viewer_replay.py --base . --samples /path/to/research-copies --fixed /tmp/integrity/complete-repair.sarif --new-study /tmp/heldout --inventory revision6/corpus/inventory.csv --out /tmp/private-editor-cases.json
node revision6/replay/viewer_replay.mjs /path/to/microsoft-viewer /path/to/other-viewer /tmp/private-editor-cases.json
```

[Microsoft SARIF Viewer 3.4.5](https://github.com/microsoft/sarif-vscode-extension/tree/f3a0dc07fabe7d259742cc9d9745e41cbad64119) · [Незалежний переглядач](https://github.com/tonyriviere88/vscode-sarif-viewer/tree/0597716da93e37e04ee1dfa85db4138de81646e9) · [Стандарт SARIF 2.1.0 з Errata 01](https://docs.oasis-open.org/sarif/sarif/v2.1.0/errata01/os/sarif-v2.1.0-errata01-os-complete.html).

Окремий прогін у Code – OSS 1.138.0 використовував справжній TextDocument і відкрив 27 автентичних документів як звичайний текст. Для п'яти документів редактор нормалізував кінці рядків. Межі виділення повернуто до оригінальних байтів за позиціями рядків. Класи всіх 181 подання збіглися з прогоном адаптера. У цьому прогоні перевірялися ті самі функції, вбудовані в локальний тестовий модуль. Він не встановлює повні розширення і не передає документи поза машиною.

У каталозі coordinates зібрано протоколи обох прогонів. Файл replay/editor-host-test.cjs читає підготовлені локальні байти як Latin-1, відкриває plaintext і застосовує перевірені функції через API vscode. Умови вказано в коді, вміст документів до відкритого пакета не входить.

Приватний каталог для цього прогону готується за тими самими оригіналами. Значення параметра extensionDevelopmentPath вказує на створений каталог, а extensionTestsPath на його test.cjs. Code – OSS відкривається в окремому профілі без мережі. Підсумок extension-host-results.json записується в батьківському каталозі.

```sh
python3 -IB revision6/replay/stage_editor_host.py --base . --samples /path/to/research-copies --inventory revision6/corpus/inventory.csv --cases /tmp/private-editor-cases.json --microsoft-viewer /path/to/microsoft-viewer --independent-viewer /path/to/other-viewer --out /tmp/review-editor/extension
code --user-data-dir /tmp/review-editor/profile --extensions-dir /tmp/review-editor/extensions --extensionDevelopmentPath=/tmp/review-editor/extension --extensionTestsPath=/tmp/review-editor/extension/test.cjs
```
