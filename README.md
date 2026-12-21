# karliukou-legacy-archive

[![CI](https://github.com/pkarliukou/karliukou-legacy-archive/actions/workflows/ci.yml/badge.svg)](https://github.com/pkarliukou/karliukou-legacy-archive/actions/workflows/ci.yml)

**Legacy archive: source materials, distribution components and experiment
logs of the 2001–2026 replication («one hour of machine time → one second»)**

> 🇷🇺 **По-русски:** архив наследия за стенда `karliukou-double` — первичные
> материалы, компоненты дистрибутива SCP4/Refal5, эталонные результаты 2001 г.
> и полные журналы экспериментов воспроизведения 2026 г. Оригинальные
> материалы 2026 г. © Павел Корлюков; легаси-материалы — под правами их
> правообладателей; публикация материалов проекта Refal/SCP4 и статьи 2002 г.
> — с письменного разрешения А. П. Немытыха (декабрь 2026 г.). См. `LICENSE`
> и русскую версию ниже.

## Why this repository

The 2026 stand [`karliukou-double`](https://github.com/pkarliukou/karliukou-double)
reproduces the 2002 work «Supercompilation of Double Interpretation. (How One
Hour of the Machine's Time Can Be Turned to One Second)». This repository
stores the **primary materials** the stand is built on and the **logs**
proving the results match.

## Contents

- `korl_sources/` — source materials of the work's author
- `reference_2001/` — 2001 reference results (the replication's diff point)
- `doc/` — distribution documentation
- `inr/`, `mt_run/`, `MT_in_Refal5/` — working directories of the SCP4
  distribution and the Turing machines
- `Gtime.ref`, `Gtime.bat` — the paper's measurement harness (the
  «hour→second» methodology)
- `vt_*.*`, `xt*.bat`, `demo.bat`, `refcall.bat` — run scripts and configs
- `log_*.txt`, `logs_*.txt`, `time_*.txt`, `diff_*.txt`, `trace` — experiment
  logs, measurements and traces (including the 2026 replication)
- `readme.txt`, `install.txt` — original distribution instructions
- `ARCHIVE_INVENTORY.md` — the inventory (directories, formats, the
  «reference → replication» linkage); CI checks it against the actual file
  counts

## Relation to the product repository

All 2026 products (the `.ref → C` generator, the byte-comparison system,
tier-3, LLM-agent tools, investor reports) live in **`karliukou-double`**.
Replication results: byte-level agreement with `reference_2001/`,
×3777 steps / ×1063 wall-clock, «hour→second» per kWh.

## Attribution and rights

The SCP4 distribution, Refal5 libraries, course materials and examples
belong to **their rights holders**; this archive is published for
historical, research and educational purposes with attribution. The
SCP4/Refal5 distribution materials and the 2002 paper are published with
the **written permission of A. P. Nemytykh** (December 2026; terms in
`LICENSE`, area B). Commercial use of third-party materials — by permission
of their rights holders. The stand and 2026 documents — © P. N. Korliukou.

## License

The archive is deliberately **not** open for redistribution — it contains
materials the archive's rights holder cannot open. Two areas (full text and
file lists — in `LICENSE`):

- **Original 2026 materials** (`ARCHIVE_INVENTORY.md`, `*.sh` scripts,
  replication logs and measurements) — © P. N. Korliukou, all rights
  reserved; use only with written permission.
- **Legacy materials** (the SCP4/Refal-5 distribution, the 2001 demo, the
  2002 paper, `reference_2001/` references, the Turing machine on Refal) —
  under their rights holders' rights; commercial use by their permission.

The stand repository **`karliukou-double`** is open (Apache-2.0 / CC BY 4.0)
— see its `LICENSE` and `NOTICE`.

---

## По-русски (полная версия)

**Архив наследия: исходные материалы, дистрибутивы и журналы экспериментов воспроизведения (2001–2026)**

### Зачем этот репозиторий

Стенд 2026 г. (`karliukou-double`) воспроизводит работу 2002 г.
«Supercompilation of Double Interpretation. (How One Hour of the Machine's
Time Can Be Turned to One Second)». Этот архив хранит **первичные материалы**,
на которых стенд построен, и **журналы**, доказывающие совпадение результатов.

### Состав

- `korl_sources/` — исходные материалы автора работы
- `reference_2001/` — эталонные результаты 2001 г. (точка сверки воспроизведения)
- `doc/` — документация дистрибутива
- `inr/`, `mt_run/`, `MT_in_Refal5/` — рабочие каталоги дистрибутива SCP4 и машин
- `Gtime.ref`, `Gtime.bat` — харнесс замеров из статьи (методология «час→секунда»)
- `vt_*.*`, `xt*.bat`, `demo.bat`, `refcall.bat` — скрипты прогонов и конфигурации
- `log_*.txt`, `logs_*.txt`, `time_*.txt`, `diff_*.txt`, `trace` — журналы,
  замеры и следы экспериментов (включая воспроизведение 2026 г.)
- `readme.txt`, `install.txt` — инструкции оригинального дистрибутива
- `ARCHIVE_INVENTORY.md` — опись архива; CI сверяет её с фактическим числом файлов

### Связь с репозиторием продуктов

Все продукты 2026 г. (генератор `.ref → C`, система байт-сверки, tier-3,
инструменты LLM-агентов, доклады для инвесторов) — в репозитории
**`karliukou-double`**. Результаты воспроизведения: сверка с
`reference_2001/`, ×3777 шагов / ×1063 wall-clock, «час→секунда» по кВт·ч.

### Атрибуция и права

Дистрибутив SCP4, библиотеки Refal5, материалы курса и примеры принадлежат
**их правообладателям**; данный архив опубликован в исторических,
исследовательских и образовательных целях с указанием авторства.
Публикация материалов проекта Refal / SCP4 и статьи 2002 г. — с
**письменного разрешения А. П. Немытыха** (декабрь 2026 г.; условия —
в `LICENSE`, область B). Коммерческое использование третьих материалов —
по разрешению их правообладателей. Стенд и документы 2026 г. — © П.Н. Корлюков.

### Лицензия

Архив намеренно закрыт для свободного распространения — он содержит
материалы, которые правообладатель архива не вправе открыть. Две области
(полный текст и списки файлов — в `LICENSE`):

- **Оригинальные материалы 2026 г.** (`ARCHIVE_INVENTORY.md`, скрипты `*.sh`,
  журналы и замеры воспроизведения) — © П.Н. Корлюков, все права сохранены;
  использование — только с письменного разрешения.
- **Легаси-материалы** (дистрибутив SCP4/Рефал-5, демо 2001 г., статья 2002 г.,
  эталоны `reference_2001/`, машина Тьюринга на Рефале) — под правами их
  правообладателей; коммерческое использование — по их разрешению.

Открытым (Apache-2.0 / CC BY 4.0) является репозиторий стенда
**`karliukou-double`** — см. его `LICENSE` и `NOTICE`.
