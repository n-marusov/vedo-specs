# Контракты — <Название проекта>

## Контракты каталога

- Машинный контракт: [`_contract.yaml`](_contract.yaml) — формат, `requirements`, операции/сообщения, фрагменты.
- Протокол выборки: [`../AGENTS.md`](../AGENTS.md); машинный индекс: [`../index/README.md`](../index/README.md).
- Реестр: [`INDEX.yaml`](INDEX.yaml); шаблоны — в [`rest/`](rest/README.md), [`events/`](events/README.md), [`grpc/`](grpc/README.md), [`schemas/`](schemas/README.md).

В этой директории хранятся машинно-читаемые описания контрактов проекта
**<Название проекта>**. Каталог предназначен для стабильной работы ИИ-агентов
и автоматической валидации: каждый контракт описывается в стандартном формате
(protobuf/buf, OpenAPI 3.1, структурированный YAML-профиль протокола) и
регистрируется в машинно-читаемом реестре `INDEX.yaml`.

## Для человека

Реестр контрактов — [`INDEX.yaml`](INDEX.yaml); спецификации — в
[`rest/`](rest/README.md), [`events/`](events/README.md), [`grpc/`](grpc/README.md),
[`schemas/`](schemas/README.md). Версионирование — [`VERSIONING.md`](VERSIONING.md).

## Для AI-агента

- **Читать до записи:** этот README, [`INDEX.yaml`](INDEX.yaml),
  [`VERSIONING.md`](VERSIONING.md), связанные требования, DDD-события и
  C4-модель; для формата — соответствующий референс (`openapi`, `asyncapi`,
  `protocol-buffers`, `json-schema`).
- **Куда писать:** `rest/<name>.openapi.yaml`, `events/<name>.asyncapi.yaml`,
  `grpc/` (источник — внешний репозиторий proto), `<protocol>/<name>.yaml`,
  общие схемы — `schemas/common.json`.
- **Инварианты:** запись в `INDEX.yaml` содержит `id`, `type`, `format`,
  `version`, `from`, `to`, `status`, `spec_path`, `source_paths`,
  `traceability`; версия — SemVer; изменения в рамках major — additive-only.
- **Не выдумывать** детали контракта: каталог описывает фактическое состояние
  (`as is`); расхождения помечаются, целевые контракты получают `planned`.
- **После изменения** обновите реестр, таблицу версий и проверьте валидацию
  (README §«Валидация»).

## Контракты проекта (реестр)

| id | Контракт | type | format | Стороны (from → to) | Статус | Версия |
|---|---|---|---|---|---|---|
| `contract-<slug>` | <название> | `grpc` | `proto` | <клиент> → <сервер> | `implemented` / `planned` | <SemVer> |

## Как пользоваться каталогом (инструкция для ИИ-агентов)

1. **Начинайте с этого README** — точка входа и реестр контрактов; машинно-читаемый реестр — `INDEX.yaml`.
2. **Читайте спецификацию контракта** — источник правды по конкретному контракту (proto-файл, OpenAPI-документ, YAML-профиль протокола).
3. **Соблюдайте версии:** версионирование и депрекация — SemVer, additive-only (политика — [VERSIONING.md](VERSIONING.md)).
4. **Не выдумывайте** детали, отсутствующие в спецификации: каталог описывает фактическое состояние (`as is`), расхождения фиксируются пометками.
5. **Трассируйте** контракт на требования: функции VF* ([vision.md](../vision.md) §2.2), прецеденты ([use-cases/](../use-cases/README.md)), доменную модель ([domain/](../domain/README.md)).

## Структура каталога

```text
specs/contracts/
├── README.md          # этот файл — точка входа и реестр
├── INDEX.yaml         # машинно-читаемый реестр контрактов
├── VERSIONING.md      # политика версионирования и депрекации (SemVer, additive-only)
├── schemas/           # переиспользуемые JSON Schema 2020-12 + _template.schema.json
├── grpc/              # регистрация gRPC/Protobuf + _template.proto
├── rest/              # OpenAPI 3.1 спецификации + _template.openapi.yaml
├── events/            # AsyncAPI 3.0 спецификации + _template.asyncapi.yaml
└── <protocol>/        # профили прочих протоколов (YAML)
```

Файлы спецификаций создаются по мере описания контрактов (принцип `as is`);
источник правды gRPC-контракта — репозиторий proto-контрактов (субмодуль или
внешний реестр), в этом каталоге proto-файлы не дублируются.

## Конвенции именования файлов

| Тип контракта | Суффикс файла | Формат | Шаблон |
|---|---|---|---|
| gRPC | `*.proto` (источник — внешний репозиторий контрактов) | protobuf + buf | [`grpc/_template.proto`](grpc/_template.proto) |
| REST | `<имя>.openapi.yaml` | OpenAPI 3.1 | [`rest/_template.openapi.yaml`](rest/_template.openapi.yaml) |
| Event API | `<имя>.asyncapi.yaml` | AsyncAPI 3.0 | [`events/_template.asyncapi.yaml`](events/_template.asyncapi.yaml) |
| JSON data contract | `<имя>.schema.json` | JSON Schema 2020-12 | [`schemas/_template.schema.json`](schemas/_template.schema.json) |
| Профиль/протокол | `<имя>.yaml` | структурированный YAML | — |

Имя файла — краткий slug контракта в kebab-case.

## Реестр `INDEX.yaml`

`INDEX.yaml` — машинно-читаемый реестр контрактов ([INDEX.yaml](INDEX.yaml)). Схема записи:

```yaml
- id: contract-<slug>        # стабильный идентификатор
  name: <название>
  type: grpc|rest|events|<protocol> # тип контракта
  format: proto|openapi-3.1|asyncapi-3.0|json-schema-2020-12|custom-yaml
  version: <SemVer>
  from: <инициатор>
  to: <получатель>
  status: implemented|planned
  spec_path: specs/contracts/...   # путь к спецификации: от корня при path_root: repo, от specs/contracts при path_root: catalog (отсутствует у planned)
  source_paths: [...]        # источники реализации (as is) от корня репозитория
  traceability: [...]        # VF/UC/domain-связи
```

## Статусы контрактов

- `implemented` — контракт реализован; спецификации появляются по мере описания.
- `planned` — целевой контракт (to be), реализация и/или спецификация впереди.

## Политика версионирования

Версионирование, правила совместимости (additive-only) и процедура депрекации —
[VERSIONING.md](VERSIONING.md). Версии контрактов фиксируются в реестре
и в спецификациях.

## Как добавить новый контракт

1. Определите формат по типу контракта (таблица «Конвенции именования файлов»).
2. Создайте спецификацию в соответствующем подкаталоге.
3. Зарегистрируйте контракт в `INDEX.yaml` (id, type, format, version, стороны, статус, source_paths, traceability).
4. Переиспользуйте общие схемы через `$ref` (`schemas/common.json`).
5. Укажите `source_paths` — файлы реализации, из которых контракт выведен (принцип `as is`).
6. Прогоните валидацию (см. ниже).

## Валидация

Структурная валидация каталога: синтаксис YAML/JSON, обязательные поля,
согласованность `INDEX.yaml` со спецификациями, SemVer-версии. В CI это job'ы
`validate-contracts`, `validate-openapi`, `validate-asyncapi`,
`validate-protobuf`, `validate-json-schema`.

## Референсы

- [OpenAPI](../../.ai-factory/references/openapi.md) · [AsyncAPI](../../.ai-factory/references/asyncapi.md) · [Protocol Buffers](../../.ai-factory/references/protocol-buffers.md) · [JSON Schema](../../.ai-factory/references/json-schema.md)
- [YAML](../../.ai-factory/references/yaml.md) — `INDEX.yaml` и профили протоколов.

## Связанные артефакты

- [Модель хранения](../domain/schema.dbml) — таблицы и связи
- [Доменная модель](../domain/README.md) — агрегаты, участвующие в контрактах
- C4-модель: [c4/](../c4/README.md) — контекст/контейнеры/компоненты и интерфейсы
- [Бизнес-правила](../business-rules/README.md) — правила `BR-*` о каналах и авторизации
- [vision.md](../vision.md) §2.2 — функции
- [use-cases/](../use-cases/README.md) — прецеденты
- [Глоссарий](../glossary.md) — термины
- [known-issues.md](../known-issues.md) — известные проблемы
