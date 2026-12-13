# Общие схемы контрактов (schemas/)

## Контракты каталога

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Протокол выборки: [`../../AGENTS.md`](../../AGENTS.md); машинный индекс: [`../../index/README.md`](../../index/README.md).
- Шаблон: [`_template.schema.json`](_template.schema.json); артефакты регистрируются в [`../INDEX.yaml`](../INDEX.yaml).

Каталог переиспользуемых JSON Schema 2020-12 для спецификаций REST-контрактов
и YAML-профилей каталога `contracts/`.

- [`_template.schema.json`](_template.schema.json) — шаблон самостоятельного
  JSON Schema 2020-12 (структура, `$id`, `$defs`, ограничения).
- `common.json` — общие определения: типы и форматы данных, статусы, схема SemVer.
  Создаётся при первом реальном переиспользовании; шаблон — `_template.schema.json`.

## Для человека

Общие схемы — JSON Schema 2020-12; начните с [`_template.schema.json`](_template.schema.json).
Специфичные для контракта схемы держите в самом контракте, общие — в `common.json`.

## Для AI-агента

- **Читать до записи:** этот README, [`../README.md`](../README.md),
  [`../VERSIONING.md`](../VERSIONING.md) и референс `json-schema`.
- **Куда писать:** общие определения — в `common.json` (JSON Schema 2020-12);
  спецификации контрактов — в `../rest/`, `../events/`, `../grpc/`,
  `../<protocol>/`.
- **Инварианты:** `$id`/`$ref` разрешаются; диалект — 2020-12; определения не
  дублируют доменную модель; изменения схемы совместимы с версионированием
  контрактов.
- **Не создавать** `common.json` «на будущее»: файл появляется при первом
  реальном переиспользовании; форма — из `_template.schema.json`.

Переиспользование — через `$ref`:

```json
{ "$ref": "../schemas/common.json#/$defs/<definition>" }
```

## Референсы

- [JSON Schema](../../../.ai-factory/references/json-schema.md) — `$id`/`$ref`/`$defs`, метасхема 2020-12.
