# GraphQL-контракты

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Реестр: [`../INDEX.yaml`](../INDEX.yaml).

Авторитетная SDL-схема живёт в `apps/services/ontology-service/schema.graphql`;
каталог содержит только манифест [`graphql-sdl.yaml`](graphql-sdl.yaml) с путём,
scope и drift-гейтом `codegen:check`. SDL в `specs/` не дублируется.

## Почему не OpenAPI

Шаблон SDD не имеет отдельного формата GraphQL, поэтому манифест использует
`custom-yaml` и явно документирует исключение: схема принадлежит сервису,
drift проверяется `codegen:check` и E2E-тестом границы схемы.
