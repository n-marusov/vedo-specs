# Событийные контракты — <Название проекта>

## Контракты каталога

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Протокол выборки: [`../../AGENTS.md`](../../AGENTS.md); машинный индекс: [`../../index/README.md`](../../index/README.md).
- Шаблон: [`_template.asyncapi.yaml`](_template.asyncapi.yaml); артефакты регистрируются в [`../INDEX.yaml`](../INDEX.yaml).

Каталог событийных контрактов в формате **AsyncAPI 3.0** (EKAS: Event API →
AsyncAPI). Контракт фиксирует каналы, операции, сообщения, payload и гарантии
доставки; бизнес-смысл события — в [`domain/domain-events.yaml`](../../domain/domain-events.yaml).

## Для человека

- Файл контракта: `<name>.asyncapi.yaml`; шаблон — [`_template.asyncapi.yaml`](_template.asyncapi.yaml).
- Внешнее представление доменного события: имя webhook/топика — dotted
  kebab-case, payload согласован с доменной моделью.
- Реестр, версия и стороны — в [`../INDEX.yaml`](../INDEX.yaml); тип — `events`
  или протокол (`kafka`, `nats`, …), формат — `asyncapi-3.0`.

## Для AI-агента

- **Читать до записи:** [`../README.md`](../README.md), [`../VERSIONING.md`](../VERSIONING.md),
  [`domain/domain-events.yaml`](../../domain/domain-events.yaml), связанные
  UC/FR/BR и [`../INDEX.yaml`](../INDEX.yaml).
- **Куда писать:** `<name>.asyncapi.yaml` по шаблону; payload-схемы можно
  переиспользовать через `$ref` на [`../schemas/`](../schemas/README.md).
- **Инварианты:** AsyncAPI 3.0; у события есть producer/consumer, ключ
  идемпотентности и версия; `action` — `send`/`receive`; каналы и сообщения
  трассируются к `DomainEventName` и требованию.
- **Не дублировать** бизнес-семантику и каталог событий: ссылайтесь на
  `domain-events.yaml`; не описывайте внутренние детали внешних систем.
- **После изменения** обновите `INDEX.yaml`, версию и каскады в
  `domain-events.yaml`.

---

- [Каталог контрактов](../README.md) · [Общие схемы](../schemas/README.md) · [REST-контракты](../rest/README.md) · [AsyncAPI-референс](../../../.ai-factory/references/asyncapi.md)
