# `specs/index/` — машинный индекс корпуса

Сгенерированный plain-text слой для ИИ-агентов: JSONL по записи на строку,
UTF-8, LF. **Не источник истины**: цитируй артефакт по `path` и `lines`.
Протокол выборки и бюджеты — [`../AGENTS.md`](../AGENTS.md).

## Файлы

| Файл | Запись |
|---|---|
| `meta.json` | `schema`, `contract_schema`, `generator`, `protocol`, `corpus_sha256`, `format_version`, `min_reader`, `counts` (`artifacts`/`contracts`/`root_docs`/`records`/`fragments`/…), `coverage`, `tokens` |
| `catalog.jsonl` | `id`, `type`, `title`, `path`, `sha256`, `status`, `class`, `priority`, `domain`, `subdomain`, `capability`, `topics`, `refs`, `aliases`, `gaps`, `fragments` |
| `fragments.jsonl` | `key` (`artifact#fragment`), `artifact`, `kind`, `path`, `lines` `[start,end]`, `sha`, `terms`, `terms_total`, `terms_capped`, `preview`, `refs`, `gaps`, `tokens` |
| `aliases.jsonl` | `term`, `aliases`, `ids` |
| `graph.jsonl` | `from`, `type`, `to`, `status`, `derived` |
| `gaps.jsonl` | `id`, `type` (`tbd`/`ki`/`stale`/`unverified`), `path`, `lines`, `affects`, `status` |
| `contracts.jsonl` | `contract`, `operation`, `method`, `route`, `path`, `lines`, `requirements`, `key`, `tokens` |
| `slices/<UC>.jsonl` | `slice`, `role`, `id`, `fragment`, `path`, `lines`, `tokens`; ≤12 записей с сохранением по одному представителю каждой роли |

`kind` фрагмента: `header`, `description`, `statement`, `criterion`, `refs`,
`background`, `scenario`, `rule`, `heading`, `table-row`, `contract`,
`operation`, `message`, `file` (fallback — файл без структурного адаптера),
`element`, `relationship`, `view`, `section`, `table`, `decision`, `event`,
`gate`, `threat`.
Адаптеры: OpenAPI (`operation`), AsyncAPI (`operation`/`message`), protobuf
(`rpc` → `operation`, `message` → `message`), Structurizr DSL (`dsl`),
PlantUML/DBML/Turtle/YAML-блоки (`block`), DMN (`dmn`). Прочие YAML-профили —
`contract`. `gaps.status` читается из колонки «Статус» по заголовку таблицы.

Контракт каталога объявляет индексируемые файлы в `index.artifacts`
(строка-glob или `{pattern, strategy, type}`); объявление без совпадений —
ошибка `validate_contract_links.py`, если запись не помечена `optional: true`.

Вложенные DSL-элементы (`element-*`) намеренно включают дочерние определения и
связи, а связи дополнительно выносятся отдельными фрагментами `relationship`:
родитель даёт контекст, точная связь ищется по своему ключу. DBML `Ref:`
индексируется как `relationship`, YAML-каталоги получают `header` с шапкой и
`version`.

## Обязательные поля и допустимые формы

Машинный контракт — [`schemas/index.schema.json`](../../scripts/ci/schemas/index.schema.json)
(JSON Schema 2020-12: `$defs` на каждый файл, `x-index-files` связывает файл и `$defs`).

- Все ключи из таблицы «Файлы» обязательны в каждой записи, кроме `format_version`
  и `min_reader`: их отсутствие означает legacy v1 (индекс старого генератора).
  `null` допустим только там, где он разрешён контрактом (например, `path`/`sha256`
  у `planned`-контракта, `lines` у `gaps`). `domain`/`subdomain` — строка, массив
  строк или `null`; `priority` — строка или `null`.
- `lines` — ровно два integer ≥ 1, `start <= end`.
- Неизвестные ключи загрузку не ломают: аддитивное расширение не требует бампа
  `min_reader` (при этом `format_version` растёт). Имена unknown-полей
  санитизируются перед попаданием в ответ.
- Отсутствующий обязательный ключ, `null` в non-nullable поле, неверная форма
  (`domain: 42`, `lines: [0,0]`) или битый JSON — `INCONSISTENT_INDEX` с
  `error.path` (файл индекса) и `error.line` (номер записи); пустого ответа с
  `complete: true` не будет.
- Ручные правки JSONL запрещены: перегенерируйте индекс текущим генератором
  (`sdd-mcp --reindex` или `python scripts/ci/build_index.py`). Проверка контракта
  выполняется до сверки `corpus_sha256`, поэтому переименование поля не маскируется
  неизменным digest.
- Продюсер отвергает артефакт с нестроковым `status`/`class`/`priority`/`domain`/`subdomain`
  (`priority: 1`) кодом `INVALID_CONTENT` с путём файла: такой индекс не
  записывается, вместо того чтобы стать нечитаемым после генерации. Числовое
  значение заключается в кавычки (`priority: "1"`).

## Версия формата

- `format_version` — версия схемы, которую записал генератор. Растёт при любом
  изменении формата, включая аддитивное (новое необязательное поле, новый `kind`).
- `min_reader` — минимальная версия читателя, без которой загрузка небезопасна.
  Растёт только тогда, когда старый читатель не может безопасно проигнорировать
  изменение; аддитивные поля `min_reader` не поднимают.
- Отсутствие обоих ключей — legacy v1: индекс, собранный старым генератором,
  загружается. Неизвестные ключи по-прежнему не блокируют загрузку.
- `min_reader > READER_MAX_FORMAT` даёт `INCOMPATIBLE_SCHEMA` с `detail`
  «index min_reader=N, reader supports ≤M» и `index_state=inconsistent`.
- `counts` в `meta.json` — значения, заявленные генератором. Читатель
  пересчитывает счётчики по загруженным файлам и публикует их в конверте как
  `corpus.counts`, а заявленные — как `corpus.meta_counts`. Расхождение
  структурных полей (`records`, `fragments`, `aliases`, `graph`, `gaps`,
  `contract_operations`, `slices`) даёт неблокирующий warning
  `index.counts_mismatch` и не меняет `index_state`.
- Классификационные поля `artifacts`/`contracts`/`root_docs` зависят от списка
  `ARTIFACT_TYPES` и не сверяются: старый читатель при новом типе дал бы ложное
  расхождение.
- `coverage`/`tokens` в `meta.json` — тоже заявленные значения. Читатель
  пересчитывает `coverage` (`by_kind`, `by_topic`, `fallback_files`) и `tokens`
  (`total`, `max_fragment`) по загруженным файлам и публикует их в конверте как
  `corpus.coverage`/`corpus.tokens`, а заявленные — как
  `corpus.meta_coverage`/`corpus.meta_tokens`. Расхождение сравниваемых полей
  даёт неблокирующий warning `index.meta_mismatch` и не меняет `index_state`.
  `coverage.by_type` не сверяется: как и классификационные `counts`, он зависит
  от списка `ARTIFACT_TYPES`. Заявленные значения публикуются типизированным
  декодером: подключ, которого нет в `Coverage`/`TokenStats`, в
  `corpus.meta_coverage`/`corpus.meta_tokens` не попадёт. Неверный тип знакомой
  подключи или `null` вместо объекта делают весь индекс `inconsistent`
  (`BAD_JSON` в `warnings[]`): read-тулы отдают пустой `corpus`, но не падают.
- Единица `tokens` в `fragments.jsonl`, `contracts.jsonl`, `slices/*.jsonl`,
  `meta.json` и `corpus.tokens` — индексная мера `chars/4` (минимум 1). Это не
  бюджетная оценка конверта (`model_tokens_estimate`, `len_utf8/4`): на
  кириллице они расходятся примерно вдвое, сравнивать их напрямую нельзя.

## Свойства

- **Детерминизм.** Один и тот же корпус даёт побайтово тот же индекс;
  сортировка по `key`/`id`, JSON с сортированными ключами.
- **`preview` vs source.** `preview` ≤200 символов и не цитируется; источник —
  `path` + `lines`. `sha` — sha256 текста фрагмента, `sha256` в `catalog` — файла.
- **Coverage.** `meta.coverage.by_type`/`by_kind`/`by_topic`, `fallback_files` —
  число фрагментов `kind:file`; рост fallback — сигнал расширить адаптер.
  `by_topic` считает артефакты по `catalog.topics`. В конверте `corpus.coverage`
  пересчитан по файлам, `corpus.meta_coverage` — заявленный генератором;
  сверяются `by_kind`, `by_topic`, `fallback_files`, а `by_type` — нет.
- **Словарь фрагмента.** `terms` — полный словарь термов фрагмента (сортирован, нижний регистр), а не top-64: редкий терм крупной секции остаётся доступен term-поиску. `terms_total` — число уникальных термов до обрезки, `terms_capped` — словарь усечён до cap 2048. Cap защищает индекс от неограниченного роста; сокращение до 64 действует только на нормализацию запроса и `preview`. В корпусе шаблона capped-фрагментов нет (максимум — 127 термов).
- **Свежесть.** `corpus_sha256` — хэш пар `path:sha256`. Дрейф ловит
  `build_index.py --check` (CI и pre-commit). Сервер считает `fresh`, когда
  digest совпал и содержимое источников совпадает с каталогом; значения
  `freshness_method`: `digest+mtime` (свежо), `digest+mtime+git` (свежо, но
  tracked-файлы изменены), `mtime`/`mtime+git` (содержимое источника разошлось
  или источник удалён), `digest` (digest разошёлся), `stat` (нет `meta.json`),
  `load`/`reload` (корпус не загрузился). `mtime` — только триггер: источники
  новее `meta.json` сверяются по `sha256`, поэтому порядок записи при
  `git checkout` не даёт ложного `stale`. Грязь git не меняет `index_state`:
  она приходит отдельным неблокирующим warning `index.dirty`; `rebuild_hint`
  указывает `sdd-mcp --reindex`.

## Eval и конфигурация скоринга

`template/scripts/ci/eval_index.py` (репозиторий шаблона, в пакет не входит)
читает `specs/_contract.yaml`: `eval_budgets` (бюджеты),
`eval_stopwords` (стоп-слова), `eval_weights` (веса видов фрагментов),
`eval_intents` (правила интентов answer-режима: `name`, `terms`,
`artifact_types`, `kinds`, `require_overlap`, `max_fragments`). Отсутствие
`eval_intents` даёт встроенные `goal` (`VISION`) и `definition` (`GLOSSARY`);
`eval_intents: []` отключает маршрутизацию.
IDF считается по `fragments.jsonl`; baseline использует ту же нормализацию
запроса, поэтому сравнение честное.

## Перегенерация

```bash
python3 scripts/ci/build_index.py          # записать
python3 scripts/ci/build_index.py --check  # проверить дрейф
```

Индекс меняется только вместе с артефактами: ручные правки JSONL запрещены.

## Связанные документы

- [Протокол выборки](../AGENTS.md) · [Корпус спецификаций](../README.md)
- [Манифест корпуса](../manifest.json) · [Трассируемость](../traceability.yaml)
- [Генератор](../../scripts/ci/build_index.py) · [Схема контрактов](../../scripts/ci/schemas/contract.schema.json)
