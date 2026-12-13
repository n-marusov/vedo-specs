# REST-контракты — <Название проекта>

## Контракты каталога

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Протокол выборки: [`../../AGENTS.md`](../../AGENTS.md); машинный индекс: [`../../index/README.md`](../../index/README.md).
- Шаблон: [`_template.openapi.yaml`](_template.openapi.yaml); артефакты регистрируются в [`../INDEX.yaml`](../INDEX.yaml).

Каталог REST-контрактов в формате **OpenAPI 3.1** (EKAS: REST API → OpenAPI).
Контракт — источник истины для генерации типов, серверных интерфейсов и
клиентов; бизнес-семантика остаётся в требованиях и доменной модели.

## Для человека

- Файл контракта: `<name>.openapi.yaml`; шаблон — [`_template.openapi.yaml`](_template.openapi.yaml).
- Контракт проходит review и CI-проверки; генерация кода — из утверждённой версии.
- Реестр, версия и стороны — в [`../INDEX.yaml`](../INDEX.yaml); политика
  версионирования — [`../VERSIONING.md`](../VERSIONING.md).

## Для AI-агента

- **Читать до записи:** [`../README.md`](../README.md), [`../VERSIONING.md`](../VERSIONING.md),
  [`../INDEX.yaml`](../INDEX.yaml), связанные UC/FR/NFR и
  [`domain/`](../../domain/README.md).
- **Куда писать:** `<name>.openapi.yaml` по шаблону; общие схемы — через
  `$ref` на [`../schemas/`](../schemas/README.md).
- **Инварианты:** OpenAPI 3.1; `info.version` — SemVer; `operationId` —
  стабильный camelCase; каждый path/operation трассируется к требованию;
  ошибки — `application/problem+json`.
- **Не выдумывать** поля и поведение: контракт описывает фактическое состояние
  (`implemented`) или помечается `planned` в реестре.
- **После изменения** обновите запись в `INDEX.yaml`, версию и таблицу версий
  в `VERSIONING.md`.

---

- [Каталог контрактов](../README.md) · [Общие схемы](../schemas/README.md) · [Событийные контракты](../events/README.md) · [OpenAPI-референс](../../../.ai-factory/references/openapi.md)
