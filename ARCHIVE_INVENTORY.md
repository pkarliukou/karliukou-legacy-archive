# Опись архива (karliukou-legacy-archive)

© Корлюков Павел Николаевич (Pavel Karliukou), 2026.

Каталоги, форматы и связка «эталон → воспроизведение» для читателя стендов
`karliukou-double` (продукты 2026) и `karliukou-legacy-archive` (первоисточники).

## 1. Каталоги

| Каталог | Содержимое | Объём | Права (LICENSE) |
|---|---|---|---|
| `reference_2001/` | эталонные результаты 2001 г. по пяти семействам машин Тьюринга: `TM`, `TMDoublePQ`, `TMNDoublePQ`, `TMNPQ`, `TMPQ` | 70 файлов | B — © A.V. Korlyukov, 2001 |
| `korl_sources/` | исходные материалы автора: текст работы 2002 г. (`paper.txt`), PDF статьи «Karliukou_Nemytykh.pdf», демо-дистрибутив `demo_scp4xslt.zip` | 3 | B — © авторы статьи / А.В. Корлюков |
| `MT_in_Refal5/` | машина Тьюринга на Рефале-5: исходники (`r_turing*.ref`, `turing*.ref`, `r_go.*`), журналы прогонов (`logs_cgr.txt`, `logs_scp4.txt`, `logs_inrefp.txt`, `logs_redund.txt`, `time_sc.txt`, `diff_turing.txt`), каталог `trace` | 21 | B — легаси-материалы, 2001 |
| `mt_run/` | рабочая копия прогонов машины Тьюринга (`inr/`, журналы, `r_turing_new.ref`) | 7 | B — легаси-материалы |
| `inr/` | ядро дистрибутива SCP4/Refal5: драйверы (`VT.ref`, `Gscp.ref`, `Gscp_2.ref`, `Gref.ref`, `Gmst.mst`), XML/XSLT-мосты (`XmlRef5`, `XsltRef5`, `DtdRef5`), пробы (`xxx*.ref/rsl`) | 18 | B — © А.П. Немытых / проект Refal |
| `doc/` | документация дистрибутива: `install.txt`, `readme.txt`, `use.txt` | 3 | B — легаси-дистрибутив |
| корень | харнесс замеров `Gtime.ref`/`Gtime.bat` (методология «час→секунда»), скрипты прогонов `vt_scp*.*`, `xt*.bat`, `demo.bat`, `refcall.bat`, журналы `log_*.txt`, `logs_*.txt`, `time_*.txt`, `diff_*.txt` | — | смешанный: `*.sh`, `log_*`/`time_*`/`diff_*`/`trace`, `ARCHIVE_INVENTORY.md` — **A** (© 2026); `Gtime.*`, `*.bat`, `*.htm`, `readme.txt`, `install.txt` — **B** (легаси) |

## 2. Форматы файлов

| Формат | Что это |
|---|---|
| `s_<Task>.xml` | выход **суперкомпилированной** программы (SCP) для опорного размера: документ `<tm><LeftTape>…<Symbol>…<RightTape>…</tm>` |
| `r_<Task>.xml` | выход **толкователя двойной интерпретации** (REF) для того же входа; **байт-в-байт совпадает** с `s_` — это и есть эталон корректности 2001 г. |
| `s_…16.xml`, `r_…16.xml` | то же для n=16 (опорная точка сверки стенда) |
| `s_*.txt`, `r_*.txt` | журналы прогонов: строки «( шаги ) секунды - фаза» для фаз `parse xml` / `transformation` / `unparser`. Пример (n=16): SCP `16 747 шагов / 0.350 с` против REF `1 966 801 шаг / 14.631 с` |
| `r_<Task>.ref`, `r_<Task>_2.ref` | программы-остатки (Refal) после первого и второго проходов суперкомпиляции; для `TMDoublePQ` — 289 и 56 строк |
| `*.rsl` | скомпилированные модули Refal-5 (рабочие) |
| `trace` | следы суперкомпиляции (журналы SCP4) |
| `diff_turing.txt` | расхождения/сверки прогона машины |

## 3. Связка «эталон → воспроизведение»

| Файл архива | Что эталонизирует | Где и чем подтверждено в `karliukou-double` |
|---|---|---|
| `reference_2001/TMDoublePQ/{s,r}_TMDoublePQ16.xml` | байт-точный выход машины n=16 | `examples/TMg16.xml` → `bench/tm_interp.py`, генератор `bench/refal2c` и остаток `r_TMDoublePQ_2.ref` (бинарь проход-2) — совпадение байт-в-байт (харнесс `verify.sh`, `bench/golden.py`, `bench/fam/matrix.py`); конвенция входа n=16 (k=n+6, j=5) ≡ `examples/TMg16.xml` |
| `reference_2001/{TM,TMPQ,TMNPQ,TMNDoublePQ}/` | остатки и эталоны ещё четырёх семейств 2001 (r_/s_X{,16}.xml/.txt/.ref) | входы восстановлены перебором: `karliukou-double/bench/fam/inputs/` (+ `search.py`); байт-матрица «проход-2 == проход-1 == эталон» 8/8 — `bench/fam/matrix.py`; TM ≡ TMDoublePQ по SHA-256 выходов; для TM/TMPQ сверка с `bench/tm_interp.py` (4/4), N-семейства — вне модели oracle (маркер `((N))`) |
| `reference_2001/TMDoublePQ/r_TMDoublePQ16.txt` | шаги и секунды REF (n=16): 1 966 801 / 14.631 с | воспроизведено двойной интерпретацией (`bench/double_interp*`, `out/sc_time/bakeoff_2026.json`); шаги сверены формулой 2n²+7 |
| `reference_2001/TMDoublePQ/s_TMDoublePQ16.txt` | шаги SCP (n=16): 16 747 / 0.350 с | «шитый» кодогенератор `bench/refal2c` (D2): 0.58 мкс на n=64 — порядок величин сохранён |
| `reference_2001/TMDoublePQ/r_TMDoublePQ.ref`, `r_TMDoublePQ_2.ref` | остатки проходов 1 и 2 (289 и 56 строк) | `result/TMDoublePQ/` (воспроизведение SCP4 в стенде, совпадение строка-в-строку) |
| `korl_sources/paper.txt` | формулировка «час машинного времени → секунда», таблицы работы 2002 | `SPEEDUP_3600.md`, `REPORT_ARC.md` (сноски на исходник) |
| `Gtime.ref`/`Gtime.bat` | харнесс замеров «шаги/секунды по фазам» | методология `bench/batch.py`, `bench/rapl/PROTOCOL.md` (та же схема фаз) |
| `MT_in_Refal5/logs_scp4.txt` | журналы SCP4 2001 г. | сверка воспроизведения в `bench/README.md` (эталон vs 2026) |

## 4. Ограничения и права

Дистрибутив SCP4, библиотеки Refal-5, материалы курса принадлежат их
правообладателям; архив опубликован в исторических, исследовательских и
образовательных целях (см. `LICENSE` и `README.md`). Все файлы
воспроизведения 2026 г. — в `karliukou-double`.
