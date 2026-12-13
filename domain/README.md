# Domain-Driven Design (DDD) — <Название проекта>

## Контракты каталога

- Машинный контракт: [`_contract.yaml`](_contract.yaml) — модели `*.puml`, `*.ttl`, `*.dbml`, `domain-events.yaml`.
- Протокол выборки: [`../AGENTS.md`](../AGENTS.md); машинный индекс: [`../index/README.md`](../index/README.md).
- Модели-шаблоны: [`domain-model.puml`](domain-model.puml), [`behavior.puml`](behavior.puml), [`ontology.ttl`](ontology.ttl), [`schema.dbml`](schema.dbml).

DDD-модель фиксирует границы предметной области и их отношения **до** выбора
стека. Система в фокусе — <название системы>; внешние системы входят в модель
только через контракты. Первоисточники: функции и события — `vision.md`
(§2.2, §2.4), терминология — `glossary.md`.

## Артефакты и форматы (EKAS)

| Артефакт | Формат | Файл |
|---|---|---|
| Онтология предметной области | OWL 2 / Turtle | [`ontology.ttl`](ontology.ttl) |
| Детальная структура домена (контексты, агрегаты, сущности, VO) | UML + PlantUML | [`domain-model.puml`](domain-model.puml) |
| Поведение (состояния, переходы, взаимодействия) | UML + PlantUML | [`behavior.puml`](behavior.puml) |
| Модель хранения | DBML | [`schema.dbml`](schema.dbml) |
| Каталог доменных событий | YAML | [`domain-events.yaml`](domain-events.yaml) |

`domain-model.puml` — источник истины структуры; `schema.dbml` — источник истины
модели данных; `ontology.ttl` — семантический слой; Markdown-пояснений нет,
чтобы не дублировать модели.

## Для человека

Структура домена — в [`domain-model.puml`](domain-model.puml), поведение — в
[`behavior.puml`](behavior.puml), данные — в [`schema.dbml`](schema.dbml),
события — в [`domain-events.yaml`](domain-events.yaml), семантика — в
[`ontology.ttl`](ontology.ttl). Модели открываются соответствующими
PlantUML/DBML/Turtle-инструментами.

## Для AI-агента

- **Читать до записи:** [`vision.md`](../vision.md) §2.2/§2.4/§3.1, этот README,
  [`glossary.md`](../glossary.md), [`use-cases/README.md`](../use-cases/README.md)
  и существующие модели.
- **Порядок создания:** `domain-model.puml` → `behavior.puml` →
  `schema.dbml` → `domain-events.yaml`; `ontology.ttl` — при появлении
  семантических задач.
- **Инварианты:** контекст трассируется минимум к одной `VF*` и одному UC;
  агрегат — граница транзакционности; события — PascalCase; webhook-и —
  dotted kebab-case; ID в `.puml`, `.dbml`, `.ttl`, `.yaml` совпадают.
- **Не дублировать** каталог `vision.md` §2.4 — расширяйте
  `domain-events.yaml`; не помещайте внутреннюю структуру внешних систем в модель.
- **После изменения** обновите затронутые модели и ссылки из
  [use-cases](../use-cases/README.md), [c4](../c4/README.md) и
  [contracts](../contracts/README.md).

## Именование

1. **Файлы** — `<artifact>.<ext>`; при нескольких моделях — `<artifact>-<name>.<ext>`.
2. **Контексты** — kebab-case (`<context-id>`), согласованы с `VF*` и доменами UC.
3. **Агрегаты, сущности, VO** — PascalCase (`AggregateRoot`, `ValueObject`).
4. **События** — PascalCase (`OrderConfirmed`); внешние представления —
   dotted kebab-case (`order.placed`).
5. **Язык** — русский; имена сущностей и технические ID — на английском;
   термины — из [`glossary.md`](../glossary.md).

## Принципы моделирования

1. **Система в фокусе.** Внешние системы — только контракты и ACL.
2. **Функция, а не механизм.** Контексты трассируются к `VF*`; каналы и
   протоколы не становятся контекстами.
3. **Агрегат — граница транзакционности.** Внешние ссылки — только по ID;
   инварианты не выходят за границу агрегата.
4. **Один источник истины.** Структура — в `.puml`, данные — в `.dbml`,
   семантика — в `.ttl`; не дублируйте их таблицами в Markdown.
5. **OWL — опционально.** `ontology.ttl` вводится при реальных задачах
   семантического поиска/объединения; не как обязательный слой.

## События и каскады

Каталог событий — [`domain-events.yaml`](domain-events.yaml): триггер,
producer/consumer, эскиз payload, webhook и каскады. Внешние представления
событий формализуются в [AsyncAPI-контрактах](../contracts/events/README.md),
а не дублируются здесь.

## Трассируемость

Каждый контекст трассируется минимум к одной `VF*` и одному UC
([use-cases/](../use-cases/README.md)). Цепочка `Vision → US → UC → FR → ADR →
COMP → TEST` поддерживается ID и перекрёстными ссылками.

## Референсы

- [OWL 2 и Turtle](../../.ai-factory/references/owl-2-turtle.md) — онтология и ограничения.
- [DBML](../../.ai-factory/references/dbml.md) — модель хранения.
- [PlantUML](../../.ai-factory/references/plantuml.md) — модель домена и поведение.
- [YAML](../../.ai-factory/references/yaml.md) — `domain-events.yaml`.

## Связанные артефакты

- [Видение продукта](../vision.md) · [Глоссарий](../glossary.md)
- [Прецеденты использования](../use-cases/README.md) · [C4](../c4/README.md)
- [Контракты](../contracts/README.md) · [Открытые вопросы](../open-questions.md)
