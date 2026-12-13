# AGENTS.md — протокол выборки из `specs/`

Контракт для ИИ-агента: **отвечай из индекса, пиши по README**. Источник истины —
артефакт по `path` и `lines`; `preview` в индексе — только анонс.

## Порядок чтения

1. `specs/index/meta.json` — `corpus_sha256`, counts, coverage, `format_version`/`min_reader`.
2. `specs/index/<файл>.jsonl` — целевой запрос (см. роутер).
3. Артефакт по `path` + `lines` — только для цитирования и уточнений.
4. При создании/правке артефакта — `README.md` каталога и `specs/<dir>/_contract.yaml`.

## Роутер запросов

| Запрос | Файл | Шаблон `grep` | Бюджет |
|---|---|---|---|
| Точный ID (`REQ-FR-…`, `US-…`, `ADR-…`) | `fragments.jsonl` | `grep -n '"artifact":"REQ-FR-<d>.<q>.<a>"'` | ≤3 фрагмента |
| Фрагмент `id#fragment` | `fragments.jsonl` | `grep -n 'REQ-FR-<d>.<q>.<a>#header'` | 1 запись |
| Термин / синоним | `fragments.jsonl`, `aliases.jsonl` | `grep -n '<термин>' specs/index/fragments.jsonl` | ≤5 фрагментов |
| Домен / поддомен | `catalog.jsonl` | `grep -n '"domain":"<domain>"'` | ≤20 ID |
| Естественный вопрос | `catalog.jsonl` → `fragments.jsonl` | topic/capability → `summary`/`keyFacts`/`normativeValues` | ≤8 фрагментов (`answer`), ≤5 (`navigate`) |
| Готовый срез (UC) | `slices/<UC>.jsonl` | `cat specs/index/slices/UC-<d>.<s>.<a>.jsonl` | ≤12 записей |
| Пробелы (TBD/KI/stale) | `gaps.jsonl` | `grep -n '"type":"tbd"'` | ≤10 записей |
| Архитектура (C4) | `catalog.jsonl`, `fragments.jsonl` | `grep -n '"type":"C4"'` / `grep -n 'workspace#element-'` | ≤5 фрагментов |
| Домен (DDD) | `catalog.jsonl`, `fragments.jsonl` | `grep -n '"type":"DOMAIN"'` / `grep -n '"kind":"event"'` | ≤5 фрагментов |
| QA-гейты и угрозы | `catalog.jsonl`, `fragments.jsonl` | `grep -n '"type":"GATES"\|"type":"THREAT"'` | ≤5 фрагментов |
| Генерация кода | `contracts.jsonl` | `grep -n 'submitOrder'` | 1 операция |
| Влияние изменения | `graph.jsonl` | `grep -n '"from":"<ID>"'` | ≤20 связей |
| Авторство/правка | `README.md` каталога + `_contract.yaml` | — | 2 файла |

Экономия: 1 `grep` + 1 `read` диапазона строк. Не читай артефакт целиком,
если в индексе есть фрагмент с нужными строками.

## Бюджеты

- Токен-бюджет конверта: ID — 1500, `navigate` — 2500, `answer` — 4000. Оценка —
  токены модели (`len_utf8/4`), не индексные `chars/4`.
- Режимы ответа: ID — ≤3 фрагмента; `navigate` — ≤5 фрагментов, 1 на артефакт;
  `answer` — ≤8 фрагментов, до 2 на артефакт (лучший + header/criterion).
- После top-1 выполняется graph-expansion по `graph.jsonl`/`refs`: по одному
  фрагменту связанных артефактов в пределах бюджета.
- В `answer` интенты вопроса (`specs/_contract.yaml#eval_intents`) добавляют
  целевые фрагменты: `goal` (назначение, цели, «зачем») → `VISION`,
  `definition` («что такое», «термин») → `GLOSSARY` только при лексическом
  пересечении с вопросом. Порядок отбора: лексический top → интенты →
  graph-expansion → остаток; потолок `answer` — до 2 фрагментов на артефакт.
  Конверт отдаёт `intents` и строку `Интент: …`; сигнальные слова интента не
  попадают в `terms_oov`, а `no_match` при сработавшем интенте не эмитится.
  Правило без целевого типа в каталоге не срабатывает; `eval_intents: []`
  отключает маршрутизацию.
- Срез: ≤12 записей. Пробелы: ≤10 записей. Каталог (`index`): ≤20 карточек.
  Влияние (`impact`): ≤20 связей.
- Полнота списка: `complete=false` или `items.truncated=true` ⇒ показана только
  часть набора; не выдавай её за полную — сузь фильтр или увеличь
  `budget`/`limit` (пагинации у списочных маршрутов нет).
- Счётный лимит списка — `items.limit` (`items.budget` сохранён как legacy-алиас);
  его единица — элементы выдачи, не токены. Точные максимумы по режимам
  отдаёт `specs_meta.limits`; максимум change set (`nodes=true`) задаёт
  `impact_nodes` контракта и в `specs_meta.limits` не входит.
- `BUDGET_TOO_LARGE` называет аргумент (`budget`/`limit`/`max_nodes`), его
  максимум и источник; `max_nodes=0` — `INVALID_PARAMS`.
- Ключ `specs_fragment` — `artifact#slug`; короткий `slug` принимается только
  вместе с `id` в `specs_artifact`. При промахе `hint` перечисляет до пяти
  ближайших ключей.
- Фрагмент больше токен-бюджета: поиск отдаёт окно вокруг первого совпадения
  (`artifact.fragment`, `artifact.returned`, `artifact.next_offset`,
  `artifact.truncated`); продолжение — `specs_artifact {id, full: true,
  offset: <next_offset>}`. При окне `budget.truncated` не появляется.
- Не влезшая цитата остаётся addressable stub: `citation.truncated=true`,
  `tokens=0`, `index_tokens=0`, адрес `path:lines` сохранён, текст не возвращается. Подсказка
  `budget.truncated`: `specs_artifact {id, range: [...]}` при известной строке
  совпадения, иначе `specs_fragment {key: "<key>"}`. Такое же поведение у
  `specs_gaps`, `specs_contract`, `specs_slice`.
- `no_gaps`/`no_edges`/`no_cards`/`no_contracts`/`no_slice`/`no_fragments`
  означают, что записей такого вида нет; это не утверждение «в корпусе нет
  совпадений». Общий `no_match` — только для term/фрагментных запросов.
- Источник значений — `specs/_contract.yaml#eval_budgets`; eval читает их,
  константы в `template/scripts/ci/eval_index.py` — только fallback.
- Две единицы токенов не смешиваются. Бюджет конверта считается в оценке
  токенов модели: `tokens.unit="model_tokens_estimate"`,
  `tokens.method="utf8_bytes_div_4"`, значение — `len_utf8/4` (пустой текст —
  `0`, непустой — минимум `1`), поэтому кириллица примерно вдвое дороже.
  Возвращённый текст публикует обе меры: `citations[].tokens` (оценка модели)
  и `citations[].index_tokens` (индексная `chars/4`); сумма вторых —
  `tokens.index.returned` при `tokens.index.unit="index_tokens"`. Индексная
  мера остаётся в `fragment.tokens`, `corpus.tokens` (`fragments.jsonl`,
  `meta.tokens`) и не равна бюджетной оценке.

## Change set по `impact_policy`

Влияние изменения считается не по сырому замыканию графа, а по политике из
`specs/_contract.yaml#impact_policy`: «изменённый тип артефакта → связи».

- `must` — зависимость, которую правка обязана учесть; пропуск без ack даёт
  FAIL в `validate_impact.py`.
- `review` — зависимость для обзора; в ответе помечается, блокировки нет.
- `direction: out` — ребро от изменённого узла, `in` — ребро к нему.
- `edge` — тип ребра `graph.jsonl`: явные связи `traceability.yaml`
  (`derives`, `refines`, `constrained-by`, `decided-by`, `implemented-by`,
  `verified-by`) и производное `references` из `refs` артефакта.
- `impact_nodes` — верхняя граница числа узлов в одном ответе (fallback 50).
- Нет политики — raw-режим: сырое замыкание `graph.jsonl`, как до политики.

Политика валидируется вместе с контрактом: неизвестный тип артефакта,
направление или ребро — FAIL `scripts/ci/validate_contract_links.py`.

Маршрут:

1. `specs_graph` в режиме `nodes=true`, `depth=1` — минимальный change set;
   `depth=2` — только когда нужен расширенный обзор цепочки.
2. `max_nodes` не больше `impact_nodes`; продолжение страницы — `cursor` из
   `next_cursor`. `STALE_CURSOR` означает, что индекс пересобрался: начни
   заново без курсора, не смешивай страницы разных `corpus_sha256`.
3. При `index_state=stale|missing|inconsistent` — fallback на `grep` и
   `graph.jsonl`, затем MR-гейт `validate_impact.py` шаблона
   (`python scripts/ci/validate_impact.py` в репозитории `sdd-template`).
4. Гейт полноты: `required = closure − changed − acked`. Пропущенная
   `must`-зависимость без ack — FAIL; `review` — WARN. Ack — запись в
   `specs/impact-acks.yaml` (`id`, `reason`, `by`, `date`); код вне `specs/`
   гейтом не покрывается.

## Скоринг term-запросов

- Нормализация запроса одинакова в baseline и index: нижний регистр, дефис —
  разделитель (`p95-latency` → `p95`, `latency`), стоп-слова отбрасываются
  (`specs/_contract.yaml#eval_stopwords`).
- Term-retrieval использует `retrieval_terms` — `normalize_terms` плюс целые
  дефисные токены — и синтезирует compound-кандидаты: n-граммы (`n = 2…4`)
  соседних токенов, если их стем есть в словаре IDF (`compound_candidates`).
  Запрос `business-rules` ищет `business`, `rules` и `business-rules`; запрос
  `business rules` синтезирует `business-rules`. Порядок слов сохраняется
  (`rules business` кандидата не даёт), стоп-слово между частями допускается
  (`бизнес и правила` → `бизнес-правила`). Части дефисного токена не попадают в
  `terms_oov`, если целый терм найден в словаре индекса; сам токен не попадает
  в `terms_oov`, если найдены все его части (`KI-017`). `normalize_terms` и
  `all_terms` не меняются: синтез применяется в term-маршруте и в лексическом
  fallback `slice`/`codegen`; `terms_used` (аудит синтезированных ключей) есть
  только у term-маршрута (`KI-018`, fixed).
- IDF считается по `fragments.jsonl`: редкий термин весит больше частого.
- Вес вида фрагмента — `eval_weights`: `criterion`/`statement`/`header` выше
  `description`; неизвестный вид игнорируется.
- Стеммер консервативный и встроенный; внешних зависимостей нет.

## Планировщик synthesis-вопросов

- Выключен по умолчанию: на реальном корпусе лексический retrieval с
  graph-expansion даёт более высокий `full@8`; включается `--planner`.
- Вопрос сверяется с `catalog.jsonl#topics`; тема, чей профиль — подмножество
  более сильной темы, отбрасывается (`orders` поглощает `submit`).
- Две и более независимые темы → synthesis: сначала `slices/<UC>.jsonl`,
  затем добор подзапросами по каждой теме в пределах бюджета.
- Словарь тем ограничен `specs/_contract.yaml#topics`, если он задан.

## Grounding envelope

Ответ обязан содержать:

```
Источники: <artifact>#<fragment> (<path>:<start>-<end>)
Корпус: <corpus_sha256 из meta.json>
```

У цитаты есть `truncated`: `true` — цитата не поместилась в бюджет оценённых
токенов и возвращена как stub (`tokens=0`, `index_tokens=0`, без текста), адрес
`path:lines` остаётся цитируемым. Правила: не утверждай того, чего нет в цитируемых фрагментах; при конфликте
фрагмента и артефакта — артефакт; незакрытое помечай `TBD-*` и `gaps.jsonl`.
`preview` не цитируется.

## Не читать без нужды

- `_template.*` — только при создании артефакта.
- `README.md` каталога — только при авторстве.
- `manifest.json` — для навигации используй `catalog.jsonl` (манифест — для CI).
- `specs/index/README.md` — контракт индекса, не источник требований.
- `specs/index/*.jsonl` целиком — только по `grep`/`cat` целевого файла.

## Устаревший индекс (fallback)

Индекс считается свежим, если генератор проходит `sdd-mcp --root . --check-index`
(эталон паритета — `python3 scripts/ci/build_index.py --check`), `corpus_sha256`
совпадает с каталогом и содержимое источников совпадает с индексом. Грязное
`git status --porcelain --untracked-files=no specs` свежесть не отменяет: сервер
отдаёт `index_state=fresh`, `freshness_method=digest+mtime+git` и неблокирующий
warning `index.dirty` — ответ пригоден, но правки не закоммичены. Untracked-файлы
и служебные `README.md`/`_contract.yaml` индекс не описывает; новый артефакт
попадает в индекс только после `specs_reindex`.

Fallback на `grep` обязателен только при `index_state` = `stale` (содержимое
источника разошлось с индексом или источник удалён), `missing` (нет `meta.json`)
или `inconsistent` (`corpus_sha256` разошёлся с каталогом); коды
`index.stale`/`index.missing`/`index.inconsistent`
и `rebuild_hint=sdd-mcp --reindex` приходят в конверте. `index.dirty` — не
повод искать напрямую. Warning `index.counts_mismatch` не меняет
`index_state`: `corpus.counts` пересчитаны по файлам, `meta_counts` — заявленные
значения; при расхождении структурных полей цитировать можно, но индекс стоит
перегенерировать. `index.meta_mismatch` устроен так же для производных полей:
`corpus.coverage`/`corpus.tokens` пересчитаны по файлам, `meta_coverage`/
`meta_tokens` — заявленные; сверяются `by_kind`, `by_topic`, `fallback_files`,
`tokens.total`, `tokens.max_fragment`, а `by_type` — нет (зависит от списка
типов). `INCOMPATIBLE_SCHEMA` из-за `min_reader` больше
поддерживаемой версии читателя даёт `index_state=inconsistent`: обновите
`sdd-mcp` до версии, поддерживающей формат индекса.

```bash
grep -rn '<ID или термин>' specs --include='*.md' --include='*.yaml' --include='*.feature' \
  --include='*.puml' --include='*.json' --include='*.proto' \
  --include='*.dsl' --include='*.ttl' --include='*.dbml' --include='*.dmn' --exclude-dir=index
```

Цитируй `path:line` напрямую и укажи `index: stale`.

## MCP-сервер: приоритет и fallback

Если MCP-сервер `sdd-mcp` доступен, сначала используй его, а `grep` — только как fallback.

| Запрос | Инструмент |
|---|---|
| Термин / естественный вопрос | `specs_search` (`mode=navigate` или `answer`) |
| Точный ID | `specs_search` (`query=<id>` → `mode=id`) |
| Фрагмент `artifact#fragment` | `specs_fragment` |
| Артефакт целиком/диапазон | `specs_artifact` (`full` — страницы по 400 строк/4000 токенов, `offset`) |
| Срез UC | `specs_slice` |
| TBD/KI/stale | `specs_gaps` |
| Связи/impact | `specs_graph` (`nodes=true` — change set по политике) |
| Операции контрактов | `specs_contract` |
| Фасеты каталога | `specs_search` (`filters`, `mode=index`) |
| Проверка claim | `specs_verify_claim` |
| Состояние индекса | `specs_meta` |

Правила:

1. Цитируй `artifact#fragment` и `path:start-end`; в конце — `Источники: … ; Корпус: <corpus_sha256>`.
2. Крупный `specs_artifact` (`full`/`range`/`fragment`), `specs_fragment` и свидетельство `specs_verify_claim` приходят страницей: смотри `artifact.lines_total`, `artifact.returned` и `artifact.next_offset`; продолжение — `specs_artifact {id, full: true, offset: <next_offset>}`. `artifact.truncated`/`evidence.truncated` — это не «нет данных»; `budget.truncated` на этих маршрутах не появляется.
3. `index_state=stale|missing|inconsistent` — переходи на `grep`-протокол ниже и помечай `index: stale`. `INCONSISTENT_INDEX` (нет обязательного ключа, `null` в non-nullable поле, недопустимые `lines`, битый JSON) означает, что ответы по индексу недостоверны: только `grep`-протокол и переиндексация (`sdd-mcp --reindex` или `python3 scripts/ci/build_index.py`); формат закреплён `scripts/ci/schemas/index.schema.json`.
4. `no_match`/`terms_oov` — не додумывай; скажи, чего нет в корпусе. `terms_oov` — «нет в словаре индекса», а не «нет в корпусе»: сначала `grep` по исходным артефактам `specs/`, а не по `fragments.jsonl`. `complete=true` означает полноту бюджета конверта, а не полноту словаря: при `index.terms_capped` часть фрагментов проиндексирована неполно.
5. Перед «реализовано/готово» — `specs_gaps`.
6. `_template.*`, README каталога и `_contract.yaml` — только авторство; не цитируй как требования.
7. Write-тулы (`specs_upsert`, `specs_link`, `specs_gap_register`, `specs_status_transition`, `specs_delete`) доступны только при `--allow-write`; `dry_run` по умолчанию `true`; валидация изменённого файла и reindex — на Rust, `--python-validators` — legacy. `specs_delete` — жёсткое удаление с `expected_sha256`: каскад снимает связи из `traceability.yaml`, `contracts/INDEX.yaml` и колонок «Затрагивает», а ссылки в прозе возвращает как `HAS_DEPENDENTS`.

## Примеры

**ID.** `REQ-FR-orders.create.submit` →
`grep -n '"artifact":"REQ-FR-orders.create.submit"' specs/index/fragments.jsonl`
→ `read specs/fun-req/REQ-FR-orders.create.submit.yaml` (строки из `lines`).

**Термин.** «таймаут платёжного шлюза» →
`grep -n 'таймаут' specs/index/fragments.jsonl` → фрагмент `KI-001#ki-001`
(`specs/known-issues.md:5`).

**Codegen.** «submit order REST» →
`grep -n 'submitOrder' specs/index/contracts.jsonl` → `contract-orders-rest#submitOrder`,
затем `read` строк операции в `specs/contracts/rest/*.openapi.yaml`.

## Self-check

- [ ] Ответ содержит `artifact#fragment`, `path:lines`, `corpus_sha256`.
- [ ] Число фрагментов в пределах бюджета.
- [ ] `gaps.jsonl` проверен, если ответ утверждает «готово/реализовано».
- [ ] При авторстве прочитаны README каталога и `_contract.yaml`.
- [ ] Ни один `_template.*` не процитирован как требование.
