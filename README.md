# karliukou-legacy-archive

[![CI](https://github.com/pkarliukou/karliukou-legacy-archive/actions/workflows/ci.yml/badge.svg)](https://github.com/pkarliukou/karliukou-legacy-archive/actions/workflows/ci.yml)

**Архив наследия: исходные материалы, дистрибутивы и журналы экспериментов воспроизведения (2001–2026)**

> EN: Legacy archive behind the `karliukou-double` stand: source materials,
> SCP4/Refal5 distribution components, 2001 reference results, and the full
> experiment logs of the 2026 replication («hour of machine time → second»).
> Original 2026 materials © Pavel Karliukou; third-party materials remain
> under their owners' rights — see `LICENSE`. SCP4/Refal5 distribution
> materials and the 2002 paper are published with the written permission
> of A. P. Nemytykh (December 2026).
>
> **Состояние:** CI сверяет опись с фактом (число файлов по каталогам) и
> внутренние ссылки; лицензия — закрытая, две области (`LICENSE`).

## Зачем этот репозиторий

Стенд 2026 г. (`karliukou-double`) воспроизводит работу 2002 г.
«Supercompilation of Double Interpretation. (How One Hour of the Machine's Time
Can Be Turned to One Second)». Этот архив хранит **первичные материалы**, на
которых стенд построен, и **журналы**, доказывающие совпадение результатов.

## Состав

- `korl_sources/` — исходные материалы автора работы
- `reference_2001/` — эталонные результаты 2001 г. (точка сверки воспроизведения)
- `doc/` — документация
- `inr/`, `mt_run/`, `MT_in_Refal5/` — рабочие каталоги
  дистрибутива SCP4 и машин
- `Gtime.ref`, `Gtime.bat` — харнесс замеров из статьи (методология «час→секунда»)
- `vt_*.*`, `xt*.bat`, `demo.bat`, `refcall.bat` — скрипты прогонов и конфигурации
- `log_*.txt`, `logs_*.txt`, `time_*.txt`, `diff_*.txt`, `trace` — журналы, замеры
  и следы экспериментов (включая воспроизведение 2026 г.)
- `readme.txt`, `install.txt` — инструкции оригинального дистрибутива

## Связь с репозиторием продуктов

Все продукты 2026 г. (генератор `.ref → C`, система байт-сверки, tier-3,
инструменты LLM-агентов, доклады для инвесторов) — в репозитории
**`karliukou-double`**. Результаты воспроизведения: сверка с `reference_2001/`,
×3777 шагов / ×1063 wall-clock, «час→секунда» по кВт·ч.

## Атрибуция и права

Дистрибутив SCP4, библиотеки Refal5, материалы курса и примеры принадлежат
**их правообладателям**; данный архив опубликован в исторических,
исследовательских и образовательных целях с указанием авторства.
Публикация материалов проекта Refal / SCP4 и статьи 2002 г. — с
**письменного разрешения А. П. Немытыха** (декабрь 2026 г.; условия —
в `LICENSE`, область B). Коммерческое использование третьих материалов —
по разрешению их правообладателей. Стенд и документы 2026 г. — © П.Н. Корлюков.

## Лицензия

Архив намеренно закрыт для свободного распространения — он содержит материалы,
которые правообладатель архива не вправе открыть. Две области (полный текст и
списки файлов — в `LICENSE`):

- **Оригинальные материалы 2026 г.** (`ARCHIVE_INVENTORY.md`, скрипты `*.sh`,
  журналы и замеры воспроизведения) — © П.Н. Корлюков, все права сохранены;
  использование — только с письменного разрешения.
- **Легаси-материалы** (дистрибутив SCP4/Рефал-5, демо 2001 г., статья 2002 г.,
  эталоны `reference_2001/`, машина Тьюринга на Рефале) — под правами их
  правообладателей; коммерческое использование — по их разрешению.

Открытым (Apache-2.0 / CC BY 4.0) является репозиторий стенда
**`karliukou-double`** — см. его `LICENSE` и `NOTICE`.
