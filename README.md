# Шаблон каталога спецификаций (SDD)

Переиспользуемый шаблон каталога спецификаций для spec-driven development (SDD).
Шаблон абстрагирован от предметной области: замените плейсхолдеры `<…>` значениями
своего проекта и удалите неподходящие разделы. Каталог — источник правды по
требованиям, архитектуре и качеству; он ориентирован как на людей, так и на
ИИ-агентов (стабильные схемы идентификаторов, трассируемость, машинно-читаемые
реестры).

Методологическая основа: Software Requirements Engineering (Wiegers & Beatty,
3rd ed.) — трёхуровневая модель требований (business → user → functional /
nonfunctional), таксономия бизнес-правил, цикл разработки требований
(Elicitation → Analysis → Specification → Validation).

## Кому адресован каталог

| Читатель | Как использовать |
|---|---|
| **Человек** — аналитик, архитектор, QA, разработчик | Начните с этого README, затем откройте README нужной директории: там назначение каталога, формат ID, правила оформления, критерии качества и шаблон `_template.*`. |
| **AI-агент** | Ответ на вопрос о требованиях — через протокол выборки [`AGENTS.md`](AGENTS.md) и индекс [`index/`](index/README.md): роутер запросов, `grep`-шаблоны, бюджеты и grounding envelope. Авторство артефакта — через `README.md` каталога, `_contract.yaml` и шаблон `_template.*`. |

## Протокол работы AI-агента

1. **Определите уровень артефакта** по иерархии требований: бизнес (`vision.md`,
   `business-rules/`) → пользовательский (`user-stories/`, `use-cases/`) →
   системный (`fun-req/`, `nonfun-req/`) → архитектура (`domain/`, `c4/`, `adr/`,
   `contracts/`) → проверка (`qa/`).
2. **Прочитайте источник правды**: README каталога, шаблон `_template.*` (или
   модель-шаблон `workspace.dsl`/файлы `domain/`), артефакты-источники по
   ссылкам. Не выдумывайте требования, которых нет в источнике.
3. **Создайте один файл — один артефакт** с именем, равным ID. Замените все
   плейсхолдеры `<…>`; незакрытые места помечайте `TBD` и заносите в
   [open-questions.md](open-questions.md).
4. **Соблюдайте направление ссылок**: производный артефакт ссылается на источник
   (backward), реализация и тесты — на ID требования (forward). Пути и символы
   кода в требованиях не указываются.
5. **Обновите реестры и навигацию**: таблицы доменов, реестр ADR, `contracts/INDEX.yaml`,
   матрицу качества, затем перегенерируйте `specs/manifest.json`
   (`python3 scripts/ci/build_manifest.py`) и `specs/index/`
   (`python3 scripts/ci/build_index.py`).
6. **Проверьте артефакт по критериям качества** каталога (проверяемость,
   однозначность, полнота, трассируемость) до перехода к следующему уровню.
7. **Не переименовывайте ID** существующих артефактов: ID стабилен, удаление
   меняет только состав корпуса. Штатный путь — `specs_delete`: файл исчезает,
   каскад снимает связи из `traceability.yaml`, `contracts/INDEX.yaml` и колонок
   «Затрагивает», проза (`related`, `source.*`, ADR, glossary) правится вручную.
   Ссылки в прозе после каскада дают `HAS_DEPENDENTS`; корневые документы
   (`vision.md`, `glossary.md`) и реестры (`open-questions.md`,
   `known-issues.md`) не удаляются — `PROTECTED_ARTIFACT`. Сохранить историю —
   `status: deleted` вместо удаления файла.

## Структура

```text
specs/
├── README.md            # этот файл — точка входа, инструкция по адаптации шаблона
├── AGENTS.md            # протокол выборки для ИИ-агента: роутер, grep, бюджеты, grounding
├── _contract.yaml       # корневой контракт корпуса (раскладка, ID, фрагменты, ссылки)
├── vision.md            # видение: бизнес-требования, функции VF, MVP, roadmap, ограничения
├── glossary.md          # глоссарий — единый словарь предметной области
├── open-questions.md    # реестр открытых вопросов и TBD-меток
├── known-issues.md      # реестр известных проблем (KI)
├── user-stories/        # US: Gherkin (.feature) → US-*
├── use-cases/           # UC: PlantUML sequence (.puml) → UC-*
├── business-rules/      # BR: YAML / DMN → BR-*
├── fun-req/             # FR: YAML (ISO/IEC/IEEE 29148) → REQ-FR-*
├── nonfun-req/          # NFR: YAML (ISO/IEC 25010) → REQ-NFR-*
├── domain/              # DDD: OWL/Turtle, PlantUML, DBML, YAML
├── c4/                  # C4: Structurizr DSL (.dsl)
├── adr/                 # ADR: Markdown → ADR-*
├── contracts/           # OpenAPI, AsyncAPI, Protobuf, JSON Schema, YAML + INDEX.yaml
├── qa/                  # Gherkin (.feature), YAML-гейты, STRIDE YAML
├── index/               # машинный индекс: catalog/fragments/graph/gaps/contracts/slices (генерируется)
├── manifest.json        # машинный индекс корпуса (генерируется)
└── traceability.yaml    # машинно-читаемый реестр типизированных связей
```

В каждой директории: `README.md` — методология, формат идентификаторов, правила
оформления и критерии качества. Шаблон — `_template.*` в формате артефакта
(`.feature`, `.yaml`, `.dmn`, `.puml`, `.proto`, `.json`, `.md`) либо сама
модель-шаблон с плейсхолдерами (`c4/workspace.dsl`, файлы `domain/`).

## Контракты каталогов

Корень корпуса и каждый каталог с артефактами описывает `_contract.yaml` —
машинно-читаемый контракт: раскладка, `file_pattern`, `id_pattern`,
обязательные поля, `enums`, стратегия фрагментации (`fragments`), владелец
запросов (`query`) и ссылки на README/протокол/индекс/генератор (`links`).
Схема — [`scripts/ci/schemas/contract.schema.json`](../scripts/ci/schemas/contract.schema.json);
проверка — `python3 scripts/ci/validate_contract_links.py`.

| Каталог | Контракт | Артефакты |
|---|---|---|
| `specs/` | [`_contract.yaml`](_contract.yaml) | корпус: общие ID, статусы, markdown-фрагменты |
| `adr/` | [`_contract.yaml`](adr/_contract.yaml) | `ADR-*` (Markdown) |
| `business-rules/` | [`_contract.yaml`](business-rules/_contract.yaml) | `BR-*` (YAML/DMN) |
| `c4/` | [`_contract.yaml`](c4/_contract.yaml) | `workspace.dsl` |
| `contracts/` | [`_contract.yaml`](contracts/_contract.yaml) | OpenAPI/AsyncAPI/Protobuf/JSON Schema |
| `domain/` | [`_contract.yaml`](domain/_contract.yaml) | OWL, PlantUML, DBML, `domain-events.yaml` |
| `fun-req/` | [`_contract.yaml`](fun-req/_contract.yaml) | `REQ-FR-*` (YAML) |
| `nonfun-req/` | [`_contract.yaml`](nonfun-req/_contract.yaml) | `REQ-NFR-*` (YAML) |
| `qa/` | [`_contract.yaml`](qa/_contract.yaml) | `TC-*`, `gates.yaml`, threat models |
| `use-cases/` | [`_contract.yaml`](use-cases/_contract.yaml) | `UC-*` (PlantUML) |
| `user-stories/` | [`_contract.yaml`](user-stories/_contract.yaml) | `US-*` (Gherkin) |

## Ответная поверхность артефакта

Естественный вопрос должен находить **ответ**, а не только файл. Поэтому
FR/NFR/BR содержат `summary` и структурированные факты (`keyFacts` /
`normativeValues` / `parameters`), а не прячут значения только в `description`:

- `summary` — 1–2 предложения с нормативным значением/границей;
- `keyFacts`/`normativeValues`/`parameters` — атомарные факты (`criterion`-фрагменты);
- `topics` — маршрутизация вопроса к набору артефактов;
- `tbd` — связь с [open-questions.md](open-questions.md) для отказов;
- ADR — `**Решение (кратко):**` и `**Ключевые ограничения:**` в шапке;
- реестры — колонка `Затрагивает` с ID, а не только текстовое влияние.

Эти поля индексируются соответствующими `_contract.yaml` (`header`/`document`/
`criterion`/`refs`); поле, не включённое в контракт, индекс не увидит.

## Иерархия требований и трассируемость

```text
vision.md — бизнес-требования (Business): SMART-цели G*, проблемы P*, функции VF*, MVP, roadmap
  ├─ business-rules/ — бизнес-правила (BR-*): политики и ограничения, управляющие всеми уровнями
  └─ user-stories/   — пользовательские истории (язык бизнеса, Gherkin) → US-*
       └─ use-cases/ — прецеденты использования (User): анализ историй → UC-*
            ├─ domain/     — DDD-модель: ограниченные контексты, агрегаты, события
            ├─ fun-req/    — функциональные требования (FR): детализация UC → REQ-FR-*
            └─ nonfun-req/ — нефункциональные требования (NFR): границы качества → REQ-NFR-*

C4-модель (c4/) и решения (adr/) фиксируют архитектуру; контракты (contracts/) —
интерфейсы; qa/ подтверждает достижение требований тестами.
```

Цепочка трассируемости: `Vision (VF) → US → UC → FR → ADR → COMP → TEST`.

- Каждый артефакт ссылается на свой источник в поле «Источник» (backward).
- Реализация и тесты ссылаются на ID требований (forward).
- Идентификаторы устойчивы: добавление и удаление артефактов не меняет ID существующих.
- Пробелы помечаются `TBD` и фиксируются в [open-questions.md](open-questions.md).

### Реестр `traceability.yaml`

Машинно-читаемый реестр [`traceability.yaml`](traceability.yaml) хранит только
те типизированные связи, которые нельзя извлечь из первичных артефактов
(первичные ссылки остаются в самих артефактах). Схема:

```yaml
version: 1
relations:
  - type: derives            # derives | refines | constrained-by | decided-by | implemented-by | verified-by
    from:
      id: VF1                 # стабильный ID источника
      path: specs/vision.md   # путь от корня репозитория
    to:
      id: US-<domain>.<subdomain>.<action>
      path: specs/user-stories/US-<domain>.<subdomain>.<action>.feature
    status: proposed          # proposed | approved | verified | stale
    evidence: null            # тест, коммит, CI-отчёт — при наличии
```

Правила:

1. `type` — только из перечня выше; `from`/`to` содержат стабильные ID и пути.
2. Реестр не заменяет ссылки в артефактах и не дублирует их; он фиксирует
   недостающие связи и доказательства.
3. `status: stale` — связь устарела после изменения артефакта; её нужно
   перепроверить или удалить.
4. Схема реестра меняется только вместе с этим разделом README и CI-проверкой.

## Как адаптировать шаблон

1. Скопируйте каталог `specs/` в свой проект.
2. Заполните `glossary.md`: термины фиксируются **до** использования
   в артефактах.
3. В `vision.md` зафиксируйте бизнес-проблему, SMART-цели (`G*`), проблемы (`P*`),
   функции (`VF*`), MVP, roadmap и ограничения — это первоисточник всех производных артефактов.
4. Определите домены (L1) и поддомены (L2) — единый источник для US/UC/FR
   (см. `use-cases/README.md`); заполните их в таблицах README соответствующих каталогов.
5. Ведите артефакты по правилам README каждой директории, используя `_template.*` в формате артефакта.
6. По мере появления решений — заводите ADR; по мере фиксации интерфейсов — контракты в `contracts/`.
7. Пустые каталоги и неприменимые разделы удаляйте; состав каталога — по принципу
   «артефакт создаётся, когда появляется источник правды».

## Валидация моделей

CI проверяет артефакты отдельными job'ами (валидаторы — [`scripts/ci/`](../scripts/ci/));
те же проверки доступны локально через
[`tools/dockerfiles/.pre-commit-config.yaml`](../tools/dockerfiles/.pre-commit-config.yaml):

| Job | Что контролирует |
|---|---|
| `validate-yaml` | Синтаксис YAML, дубликаты ключей, схема `traceability.yaml`, `domain-events.yaml`, `gates.yaml`, моделей угроз и артефактов `REQ-FR`/`REQ-NFR`/`BR` |
| `validate-contracts` | `contracts/INDEX.yaml`: обязательные поля, SemVer, уникальность `id`, существование `spec_path`, соответствие реестра каталогам `rest/`, `events/`, `grpc/`, `schemas/` |
| `validate-traceability` | Идентификаторы и пути в `traceability.yaml` объявлены артефактами; нет висячих ссылок и повторных связей |
| `validate-markdown` | Один H1 на файл, заголовки без пропуска уровней, относительные ссылки и якоря `#fragment` резолвятся, у каталога с артефактами есть README и ссылка на `_template.*` |
| `validate-gherkin` | Разбор `.feature`, наличие и уникальность сценариев, якорные теги `@US-*`/`@TC-*`, тег приоритета; для TC — US-якорь и ссылка на требование |
| `validate-status` | Обязательные поля front matter, допустимые статусы/классы/приоритеты, соответствие `class` ↔ `status`, тип `function`, дубли ID |
| `validate-references` | ID в шапках US/TC, разделе ADR «Требование-источник», глоссарии и `open-questions.md`; `TBD-*` сверяются с реестром |
| `validate-manifest` | `specs/manifest.json` соответствует артефактам (ID, пути, sha256, статусы) |
| `validate-contract-links` | `_contract.yaml`: структура, `dir`, непустые `targets`, существование всех `links`/`query` путей внутри корня |
| `validate-index` | `specs/index/` соответствует артефактам и контрактам (`build_index.py --check`) |
| `validate-impact` | MR-гейт полноты change set: замыкание по `_contract.yaml#impact_policy`, пропущенные `must`-зависимости без ack в `impact-acks.yaml` (стартует в `--warn-only`) |
| `test-index` | self-test индекса: детерминизм, покрытие, refs, границы строк, graph, срезы |
| `test-agent-protocol` | smoke-тесты протокола [`AGENTS.md`](AGENTS.md) на fixture-корпусе |
| `test-eval` | retrieval-eval: baseline/index, natural source/anchor/chain/full, claim support/fabrication, fallback rerank |
| `validate-json-schema` | JSON Schema 2020-12 по метасхеме, `$schema` и `$id`, уникальность `$id` |
| `validate-dmn` | DMN 1.3: XML, `decision` с таблицей решений, `hitPolicy`, уникальность `id` |
| `validate-dbml` | Разбор DBML и наличие таблиц |
| `validate-openapi` | OpenAPI 3.1 (`openapi-spec-validator`) |
| `validate-asyncapi` | AsyncAPI 3.0 (`@asyncapi/cli validate`) |
| `validate-protobuf` | proto3 (`protoc`) |
| `validate-structurizr` | Structurizr DSL (`structurizr-cli validate`) |
| `validate-plantuml` | PlantUML (`-checkonly`) |
| `validate-turtle` | Turtle (`rdflib`) |

Миграционные помощники: `add_contract_refs.py` (ссылки README → `_contract.yaml`)
и `upgrade_specs.py` (копирование support-файлов в репозиторий-потребитель).
Adoption-режим Markdown без корневых README/AGENTS: `validate_markdown.py --scope specs`.

Валидаторы запускаются на merge request, в дефолтной ветке и на тегах;
Structurizr и PlantUML — при изменении соответствующих моделей. Локальный
прогон: `pip install -r scripts/ci/requirements.txt`, затем
`python3 scripts/ci/validate_<область>.py`; либо целиком через хуки —
`prek install` и `prek run --all-files` (см. `tools/dockerfiles/.pre-commit-config.yaml`).

### Точность ответов (retrieval-eval)

Ответная поверхность проверяется отдельно от структурных валидаторов.
Инструменты этого уровня живут в репозитории шаблона
(`template/scripts/ci/`) и в npm-пакет не входят — в проекте-потребителе
их нет:

| Метрика | Инструмент | Порог |
|---|---|---|
| `id_exact`, `term_recall_at_5`, `exact_citation` | `template/scripts/ci/eval_index.py --mode compare` | из `template/scripts/ci/tests/eval_baseline.json` |
| `source`, `anchor`, `chain`, `full` | `template/scripts/ci/eval_natural.py --k 8` | synthetic-кейсы проходят |
| `claim_support` | `template/scripts/ci/eval_claims.py --gate` | ≥ 0.8 |
| `fabrication` | `template/scripts/ci/eval_claims.py --gate` | = 0 |
| `refusal_accuracy` | `template/scripts/ci/eval_claims.py --gate` | = 1.0 |

Claim без `claim_evidence` не может быть `supported`; `critical_errors`
перечисляют claim, поддержка которых считается fabrication. Внешний корпус
(например, VNC) передаётся через `--cases` и в репозиторий не коммитится.

## Общие правила оформления артефактов

- **Один файл — один артефакт**; имя файла совпадает с идентификатором.
- **Язык**: русский; технические термины и идентификаторы — на английском.
- **Идентификаторы** — семантические (kebab-case), без номеров и индексов.
- **Статусы требований**: `proposed → approved → implemented → verified → deleted`.
- **Классификация `as is` / `to be`**: артефакты фактического поведения отличают
  от целевых (target) и явно помечают фазой roadmap.
- **Независимость от реализации**: файлы требований не содержат путей и символов
  кода; привязка «требование → реализация» — обратной ссылкой реализации на ID.

## Референсы

Полный индекс баз знаний — [`references/INDEX.md`](../.ai-factory/references/INDEX.md):
форматы артефактов, инженерия требований, C4, контракты и Git-хуки. Каталоги
ниже ссылаются на профильные референсы в разделах «Референсы».

## Связанные документы

- [Протокол выборки для ИИ-агента](AGENTS.md) · [Машинный индекс](index/README.md)
- [Видение продукта](vision.md)
- [Глоссарий](glossary.md)
- [Открытые вопросы](open-questions.md) · [Известные проблемы](known-issues.md)
- [Пользовательские истории](user-stories/README.md) · [Прецеденты использования](use-cases/README.md)
- [Бизнес-правила](business-rules/README.md) · [Функциональные требования](fun-req/README.md) · [Нефункциональные требования](nonfun-req/README.md)
- [Домен (DDD)](domain/README.md) · [C4-диаграммы](c4/README.md) · [ADR](adr/README.md)
- [Контракты](contracts/README.md) · [Контроль качества (QA)](qa/README.md)
