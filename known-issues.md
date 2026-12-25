# Известные проблемы — VEDO Hub

> Реестр известных проблем (`KI-*`): расхождений реализации и модели, дефектов
> и ограничений, которые пока не устранены. Проблема ведётся здесь до закрытия;
> фикс — отдельным изменением с регрессионным тестом.

## Правила пополнения

1. Одна проблема — одна запись; ID в формате `KI-<NNN>` присваивается по порядку,
   а в реестре оформляется ссылкой на свой раздел `## KI-NNN`
   (якорь `#ki-nnn`).
2. Запись описывает проблему через наблюдаемое поведение, а не гипотезы о причине.
3. Обязательны: влияние, условия проявления, связанные артефакты.
4. Проблема, связанная с архитектурным пробелом, порождает кандидата в
   [ADR](adr/README.md) (статус `ПРЕДЛОЖЕНО`).
5. Проблема, связанная с лакуной требований, дублируется в
   [open-questions.md](open-questions.md).
6. Статусы реестра: `open` · `fixed` · `known limitation`.

## Реестр проблем

| ID | Название | Severity | Затрагивает | Статус | Владелец |
|----|----------|----------|-------------|--------|----------|
| [`KI-001`](#ki-001) | Публикация онтологий не реализована | Critical | `VF11`, publisher-service, public-browse-api | `open` | platform-owner |
| [`KI-002`](#ki-002) | Нарушение инварианта пути записи | Critical | `VF3`, `VF6`, `VF16`, versioning-service | `open` | domain-architect |
| [`KI-003`](#ki-003) | Коммиты версионирования не применяют дельты к Neo4j | Critical | `VF3`, versioning-service, ontology-service | `open` | domain-architect |
| [`KI-004`](#ki-004) | Роли не соответствуют модели веток | Major | `VF17`, Keycloak realm, membership | `open` | domain-architect |
| [`KI-005`](#ki-005) | Битая ссылка на `requirements/branching-model.md` | Minor | ADR процесса, документация | `open` | specs-maintainer |
| [`KI-006`](#ki-006) | Инвариант пути записи покрыт требованиями частично | Major | `VF3`, `REQ-FR-*`, `BR-*` | `open` | specs-maintainer |
| [`KI-007`](#ki-007) | Реестр прецедентов и матрица US→UC расходятся с файлами | Minor | `specs/use-cases/README.md`, traceability | `open` | qa-lead |
| [`KI-044`](#ki-044) | Данные dev-окружения в in-memory хранилищах теряются при рестарте | Major | api-gateway, social-service, publisher-service, mcp-server | `open` | platform-owner |
| [`KI-045`](#ki-045) | Validation checks всегда пусты, rerun ничего не пересчитывает | Major | ValidationPage, validation_handler | `open` | platform-owner |
| [`KI-046`](#ki-046) | Metrics ontology endpoints возвращают 404 | Major | MetricsPage, metrics-service, api-gateway | `open` | platform-owner |
| [`KI-047`](#ki-047) | Домен тегов версий отсутствует, /versioning/tags пуст | Minor | VersioningPage, versioning-service | `open` | domain-architect |
| [`KI-048`](#ki-048) | Комментарии дублируются под project.id и ontology_id | Major | commenting-service, seed, CommentsPage | `open` | domain-architect |
| [`KI-049`](#ki-049) | Профили авторов ссылаются на несуществующие demo-онтологии | Minor | AuthorProfilePage, social-service | `open` | platform-owner |

## KI-001

### Суть проблемы

`ADR-DES.INFRA.ontology-publishing` не реализован: publisher-service и
public-browse-api остаются заглушками, поэтому опубликованный снимок нельзя
создать и открыть через публичный интерфейс.

### Влияние

Публичный просмотр (`VF11`) и публичная посадочная страница не имеют реальных
данных; демо-сценарии используют seed-данные. Публикация не может быть
проверена E2E-тестом.

### Условия проявления

Любой вызов создания снимка или публичного чтения опубликованной онтологии.

### Связанные артефакты

[publisher-service](../apps/services/publisher-service),
[public-browse-api](../apps/services/public-browse-api),
[open-questions.md](open-questions.md#2-реестр-вопросов) (`TBD-infra6`).

## KI-002

### Суть проблемы

Инвариант «нет прямых записей» нарушается: ontology CRUD и импорт
replace/merge пишут в `main` в обход ветки, коммита и versioning-сервиса.

### Влияние

История версий не отражает фактическое состояние графа; semantic diff и
Merge Request теряют смысл; аудит неполон. Это блокирует доверие к
версионированию (`VF3`) и к API (`VF16`).

### Условия проявления

Прямой `POST/PUT/DELETE` по repository-путям без `?ref=` ветки; импорт с
режимом replace/merge.

### Связанные артефакты

`ADR-DES.API.write-path-invariant` (легаси-источник, переносится в Phase 3),
[open-questions.md](open-questions.md#2-реестр-вопросов) (`TBD-api1`).

## KI-003

### Суть проблемы

Коммиты версионирования не применяют дельты к Neo4j, а workflow Merge Request
не реализован: коммит создаёт запись в version store, но граф не обновляется
согласованно.

### Влияние

Состояние проекта после коммита и после merge может расходиться; откат
(rollback) не гарантирует восстановление графа. Публикация снимка получает
неконсистентные данные.

### Условия проявления

Коммит в ветке, затем чтение графа по этой ветке; слияние веток; rollback.

### Связанные артефакты

[versioning-service](../apps/services/versioning-service),
[ontology-service](../apps/services/ontology-service).

## KI-004

### Суть проблемы

Роли не соответствуют модели веток: роль publisher отсутствует, а Keycloak
использует `editor="write"`, что противоречит записи только через ветку.

### Влияние

Права не выражают инвариант пути записи; возможен доступ на запись в
защищённую ветку без роли Maintainer. Аудит и BOLA/BFLA-гейты опираются на
неверную модель.

### Условия проявления

Назначение роли `editor` и попытка записи в `main`; отсутствие роли publisher
при публикации.

### Связанные артефакты

[open-questions.md](open-questions.md#2-реестр-вопросов) (`TBD-auth4`),
Keycloak realm в `deploy/keycloak/`.

## KI-005

### Суть проблемы

ADR о стратегии Merge Request ссылается на несуществующий
`requirements/branching-model.md`; ссылка осталась от удалённого артефакта.

### Влияние

Читатель ADR не может перейти к модели ветвления; ссылочная целостность
корпуса нарушена.

### Условия проявления

Переход по ссылке в ADR процесса.

### Связанные артефакты

`ADR-DES.PROCESS.merge-request-strategy` (легаси-источник); ссылка заменяется на
[BR-action.merge-request-workflow](business-rules/BR-action.merge-request-workflow.yaml).

## KI-006

### Суть проблемы

Инвариант пути записи покрыт требованиями частично: нет абсолютной
декларации «никаких прямых записей», только отдельные ограничения в разных
`REQ-*`.

### Влияние

Реализация может легально добавить прямой write-путь, не нарушив ни одного
требования; приёмочные тесты не ловят обход.

### Условия проявления

Новый endpoint или импорт, пишущий в `main` напрямую.

### Связанные артефакты

[open-questions.md](open-questions.md#2-реестр-вопросов),
Phase 5 добавляет `BR-integrity.*` и явное требование.

## KI-007

### Суть проблемы

Легаси-реестр прецедентов заявлял 48 UC при 55 файлах, а матрица US→UC
содержала 269 битых ссылок на отсутствующий `use-cases.md`.

### Влияние

Трассировка US→UC была неполной; автоматическая проверка покрытия давала
ложные результаты.

### Условия проявления

Сверка реестра с файлами и переход по ссылкам матрицы.

### Связанные артефакты

[use-cases/README.md](use-cases/README.md), `traceability.yaml`
(матрица переносится в Task 22).

## KI-044

### Суть проблемы

Ряд данных dev-окружения хранится только в памяти процессов и исчезает при
рестарте или пересоздании контейнера: релизы и деплойменты `publisher-service`,
звёзды/issues/профили/комиссии `social-service`, inbox/история валидации/
сохранённые запросы/sandbox-пропозалы и audit `api-gateway`, audit-записи
`mcp-server`.

### Влияние

После рестарта сервисов страницы Releases, Deployments, Inbox, Validation,
SPARQL, Agent и профили авторов пустеют, счётчики обнуляются; пользовательские
действия (звёзды, issues, запросы, sandbox-пропозалы) теряются. Dev-данные
восстанавливаются только повторным `make seed-dev` или startup-seed.

### Условия проявления

Перезапуск или пересоздание контейнеров `publisher-service`, `social-service`,
`api-gateway`, `mcp-server`; любой пользовательский запрос на запись до
рестарта.

### Связанные артефакты

[publisher-service](../apps/services/publisher-service/src/storage.rs),
[api-gateway](../apps/services/api-gateway/handlers/validation_handler.go),
`apps/services/api-gateway/handlers/{query_library_handler,agent_handler,inbox_store}.go`,
[social-service](../apps/services/social-service/store.go),
[mcp-server](../apps/services/mcp-server/audit.go),
[deploy/seeds/dev/seed.mjs](../deploy/seeds/dev/seed.mjs).

## KI-045

### Суть проблемы

`GET /api/v1/projects/:id/repository/validation/checks` и
`POST /api/v1/projects/:id/repository/validation/checks/rerun` всегда отвечают
`200` с пустым списком `{"items":[],"total":0}`; при этом история валидации
(`/validation/history`) содержит запуски.

### Влияние

Вкладка проверок валидации в UI всегда пуста, кнопка «Повторить» не создаёт
новых проверок и не меняет состояние; пользователь не видит, какие проверки
выполнялись.

### Условия проявления

Открытие списка validation checks или нажатие «Повторить» на странице
Validation для любого проекта.

### Связанные артефакты

`apps/services/api-gateway/handlers/validation_handler.go`,
`apps/services/frontend/src/api/validation.ts`,
[ValidationPage.vue](../apps/services/frontend/src/pages/ValidationPage.vue).

## KI-046

### Суть проблемы

`GET /api/v1/metrics/ontologies` и `GET /api/v1/metrics/ontologies/:id` через
API Gateway возвращают `404` с телом `{"detail":"Not Found"}`. Шлюз
проксирует эти пути в `metrics-service`, но сервис не предоставляет такие
маршруты.

### Влияние

Лендинг `/metrics` и метрики конкретной онтологии показывают ошибку загрузки;
данные метрик нельзя получить через REST и засеять.

### Условия проявления

Открытие `/metrics` без контекста проекта или страницы метрик онтологии;
прямой вызов `GET /api/v1/metrics/ontologies`.

### Связанные артефакты

`apps/services/api-gateway/routes.go`,
[metrics-service](../apps/services/metrics-service/main.py),
`apps/services/frontend/src/api/metrics.ts`,
[MetricsPage.vue](../apps/services/frontend/src/pages/MetricsPage.vue).

## KI-047

### Суть проблемы

`GET /api/v1/versioning/tags` всегда возвращает пустой список
`{"items":[],"total":0}`: в `versioning-service` нет домена тегов, а
gateway-обработчик отдаёт заглушку.

### Влияние

Теги версий недоступны в UI версионирования и в ref-загрузке; релизные метки
(`v1.0.0`) не представлены как полноценные теги репозитория.

### Условия проявления

Запрос `GET /api/v1/versioning/tags` или открытие раздела тегов/рефов в
Versioning.

### Связанные артефакты

`apps/services/api-gateway/routes.go` (`HandleListTags`),
[versioning-service](../apps/services/versioning-service),
[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue).

## KI-048

### Суть проблемы

Комментарии в dev-базе записаны дважды — под `project.id` и под
`project.ontology_id`: 22 строки соответствуют 11 логическим тредам. В
`ontology_id` присутствуют как реальные ID онтологий, так и ID проектов.

### Влияние

Счётчик комментариев завышен вдвое (22 вместо 11), а списки комментариев
зависят от того, какой идентификатор передал клиент; один и тот же тред может
отображаться в двух областях.

### Условия проявления

Посев комментариев через `make seed-dev`, подсчёт через
`GET /api/v1/comments/count`, запрос комментариев по `project.id` или
`ontology_id`.

### Связанные артефакты

[deploy/seeds/dev/seed.mjs](../deploy/seeds/dev/seed.mjs),
[commenting-service](../apps/services/commenting-service/handlers.go),
`apps/services/frontend/src/api/comments.ts`.

## KI-049

### Суть проблемы

Публичные онтологии в профилях авторов `alice` и `bob` возвращают
`demo-product` и `demo-process`, которые не совпадают с ID реальных проектов
и онтологий dev-окружения.

### Влияние

Ссылки из `AuthorProfilePage` ведут на несуществующие онтологии; профиль
показывает контент, которого нет в каталоге проектов.

### Условия проявления

Открытие `/authors/alice` или `/authors/bob` и переход по карточке онтологии.

### Связанные артефакты

[apps/services/social-service/store.go](../apps/services/social-service/store.go),
`apps/services/frontend/src/api/social.ts`,
[AuthorProfilePage.vue](../apps/services/frontend/src/pages/AuthorProfilePage.vue).

