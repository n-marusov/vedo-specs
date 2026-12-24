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
| [`KI-008`](#ki-008) | Dashboard/Inbox API отсутствуют в gateway | Critical | Dashboard, Inbox, shell counters, CommandPalette | `fixed` | platform-owner |
| [`KI-009`](#ki-009) | Проект из списка не открывается в Workspace/Overview | Critical | Projects, Workspace, Overview | `fixed` | domain-architect |
| [`KI-010`](#ki-010) | Публичный просмотр онтологии возвращает 401 | Major | PublicOntologyPage, public-browse-api | `fixed` | platform-owner |
| [`KI-011`](#ki-011) | Маршрут `/metrics` перехвачен Prometheus-заглушкой nginx | Major | MetricsPage, nginx.conf | `fixed` | platform-owner |
| [`KI-012`](#ki-012) | Versioning/MR/Validation API-заглушки и отсутствие обратной связи | Major | Versioning, Merge Requests, Validation, Comments | `fixed` | platform-owner |
| [`KI-013`](#ki-013) | Мёртвые и не соответствующие контракту элементы управления | Major | Shell, Dashboard, Projects, Workspace | `fixed` | ux-owner |
| [`KI-014`](#ki-014) | Кнопка «Справка» ведёт на 404 | Minor | AppShell, router | `fixed` | ux-owner |
| [`KI-015`](#ki-015) | Тестовый стек: `SKIP_AUTH=true` без `DEV_JWT_TOKEN` | Major | docker-compose.test.yml, frontend config | `fixed` | platform-owner |
| [`KI-016`](#ki-016) | Контраст `.branch-badge` в dark (axe serious) | Minor | VersioningPage | `fixed` | ux-owner |
| [`KI-017`](#ki-017) | Runtime-загрузка Google Fonts в `index.html` | Major | frontend index.html | `fixed` | ux-owner |
| [`KI-018`](#ki-018) | Shell запрашивает счётчики на standalone-страницах | Minor | AppShell | `fixed` | ux-owner |
| [`KI-019`](#ki-019) | Горизонтальный overflow публичного лендинга | Minor | publish-browse-ui LandingPage, base.css | `fixed` | ux-owner |
| [`KI-020`](#ki-020) | Отключённые OAuth-провайдеры без пояснения | Minor | LoginPage | `fixed` | ux-owner |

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

## KI-008

### Исправление

Статус: `fixed`. Регрессионное покрытие: `handlers/dashboard_inbox_search_test.go`, `review_routes_test.go`, `src/__tests__/DashboardPage.spec.ts`, `InboxPage.spec.ts`, `RemediationRoutes.spec.ts`.

### Суть проблемы

API Gateway в тестовом стенде не реализует REST-эндпоинты, которые вызывает
оболочка и дашборд: `GET /api/v1/dashboard` и `GET /api/v1/inbox/counters`
отвечают `404 GATEWAY-NOT-FOUND`, `GET /api/v1/inbox` — `404`,
`GET /api/v1/groups/vedo-demos/projects` — `401`, поиск в Command Palette
возвращает `The requested API endpoint does not exist.`.

### Влияние

Dashboard показывает `Failed to load dashboard`, счётчики в сайдбаре и хедере
всегда `0`, Inbox пуст/ошибка, Retry не меняет состояние, Command Palette
показывает ошибку API вместо результатов поиска.

### Условия проявления

Открытие `/dashboard/home`, `/dashboard/inbox`, ввод запроса в topbar-поиск
или Command Palette на тестовом стеке.

### Связанные артефакты

`apps/services/frontend/src/api/dashboard.ts`, `api/inbox.ts`,
`AppShell.vue`, `REQ-FR-ui.experience.gui-implementation`.

## KI-009

### Исправление

Статус: `fixed`. Регрессионное покрытие: `handlers/project_resolver_test.go`, `review_routes_test.go`, `src/__tests__/ProjectsPage.spec.ts`, `OntologyOverviewPage.spec.ts`, `tests/e2e/specs/design/remediation.spec.ts`.

Slug, UUID проекта и paired `ontology_id` резолвятся в gateway; frontend передаёт канонический `project.id` в project-scoped вызовы.

### Суть проблемы

Список проектов возвращает `id = 44444444-…` и `slug = demo-project`, но
`GET /api/v1/projects/{slug}` отвечает `404`, а `GET /api/v1/projects/{ontology_id}`
(из поля `ontology_id`) — тоже `404`/`400 repository/branches`. Строка проекта
на `/dashboard/projects` ведёт на `/project/demo-project/workspace`, где
Workspace и Overview показывают `Project not found`. Прямой маршрут по UUID
проекта открывает Workspace, но без метаданных проекта.

### Влияние

Основной пользовательский сценарий «Проекты → открыть проект → Workspace /
Overview» не работает; 404 на `repository/branches`/`commits` усиливает
ошибку.

### Условия проявления

Клик по строке проекта в `/dashboard/projects` или прямой переход на
`/project/<slug>/workspace`, `/project/<slug>/overview`.

### Связанные артефакты

`apps/services/frontend/src/pages/ProjectsPage.vue`,
`composables/useVersionContext.ts`, api-gateway project routes,
`REQ-FR-ui.experience.gui-implementation`.

## KI-010

### Исправление

Статус: `fixed`. Регрессионное покрытие: `public_routes_test.go`, `src/__tests__/PublicOntology.spec.ts`, `tests/e2e/specs/design/remediation.spec.ts`.

### Суть проблемы

Публичный просмотр `GET /api/v1/ontologies/{id}` возвращает `401 Unauthorized`,
хотя по контракту public-browse-api должен обслуживать опубликованный снимок
без аутентификации. Страница `/public/:id` показывает
`Failed to load published ontology` и кнопку Retry, которая повторяет тот же
401.

### Влияние

Публичный read-only просмотр недоступен без токена; нарушается требование
публичного снимка и категория F WCAG-сценариев.

### Условия проявления

Открытие `/public/<id>` без сессии (и с сессией — эндпоинт всё равно
отклоняет запрос).

### Связанные артефакты

`apps/services/frontend/src/composables/usePublicOntology.ts`,
`pages/PublicOntologyPage.vue`, public-browse-api, `ADR-DES.UI.public-landing-architecture`.

## KI-011

### Исправление

Статус: `fixed`. Регрессионное покрытие: `src/__tests__/RemediationRoutes.spec.ts`, `tests/e2e/specs/design/remediation.spec.ts`; scrape path `/internal/metrics` in `deploy/observability/prometheus/prometheus.yml`.

`/metrics` обслуживает SPA, Prometheus скрейпит `/internal/metrics`.

### Суть проблемы

Nginx-конфиг фронтенда обслуживает `location = /metrics` файлом
`metrics.txt` (Prometheus exposition) без query-параметров. Vue-маршрут
`/metrics` (`MetricsPage`) доступен только как `/metrics?…`; прямой переход
`/metrics` возвращает `text/plain` с `vedo_stub_requests_total`.

### Влияние

Страница метрик недоступна по проектному маршруту; пользователь видит сырой
Prometheus-текст. Prometheus scrape и UI-маршрут конфликтуют по одному пути.

### Условия проявления

Переход в `/metrics` или клик по маршруту метрик.

### Связанные артефакты

`apps/services/frontend/nginx.conf` (`location = /metrics`),
`pages/MetricsPage.vue`, `router/index.ts`, `deploy/observability/prometheus/prometheus.yml`.

## KI-012

### Исправление

Статус: `fixed`. Регрессионное покрытие: `handlers/validation_handler_test.go`, `review_routes_test.go`, `src/__tests__/ValidationPage.spec.ts`, `MergeRequestsPage.spec.ts`, `CommentsPage.spec.ts`, `VersioningPage.spec.ts`, `MergeRequestDetailPage.spec.ts`.

MR-эндпоинты остаются явными `501 + x-vedo-status: planned` по ADR (M10); UI показывает planned-состояние вместо тихой ошибки.

### Суть проблемы

Эндпоинты версионирования, MR, валидации и комментариев в тестовом стенде
отвечают заглушками: `repository/commits` — `503`, `repository/branches` —
`400`, `/api/v1/versioning/tags` — `404`, `projects/{id}/merge_requests` —
`501`, `ontologies/{id}/validate` — `415`, `ontologies/default/comments` — `503`.
Кнопки действий (Validation «Запустить валидацию», «Сравнить», фильтры MR,
Retry, «Отправить» в комментариях) не показывают явной ошибки пользователю
или выглядят как no-op. `/comments` без project-контекста обращается к
`ontologies/default/comments`.

### Влияние

Версионирование, сравнение ревизий, MR-ревью, валидация и комментарии
неработоспособны на стенде; пользователь не получает понятной обратной связи
об ошибке.

### Условия проявления

Любое действие на `/project/:id/versioning/*`, `/dashboard/merge_requests`,
`/project/:id/validation`, `/comments`.

### Связанные артефакты

`pages/VersioningPage.vue`, `pages/MergeRequestsPage.vue`,
`pages/ValidationPage.vue`, `pages/CommentsPage.vue`,
`REQ-FR-ui.experience.semantic-diff-review`, `REQ-FR-ui.experience.merge-request-detail`.

## KI-013

### Исправление

Статус: `fixed`. Регрессионное покрытие: `src/__tests__/DropdownMenu.spec.ts`, `ShellMenus.spec.ts`, `DashboardPage.spec.ts`, `ProjectsPage.spec.ts`, `tests/e2e/specs/design/remediation.spec.ts`.

### Суть проблемы

Часть видимых элементов управления не выполняет заявленное действие:
- topbar «Меню пользователя» (`header-avatar-menu`) не открывает меню;
- topbar «Создать» сразу переходит в `/dashboard/projects` вместо popup-меню
  `New project` / `New group` из `design/gui-tree.yaml`;
- Dashboard «Задать статус» — no-op;
- Projects кнопка «Project actions» (`MoreVertical`) — no-op (меню действий нет);
- Workspace «Опубликовать» (`workspace-publish`) — no-op без диалога/перехода;
- Retry-кнопки при ошибке API не дают видимой реакции (запрос повторяется с тем
  же 404/503).

### Влияние

Пользователь нажимает элементы управления и не видит результата; нарушается
контракт навигации/действий и доверие к интерфейсу.

### Условия проявления

Клики по перечисленным кнопкам на `/dashboard/home`,
`/dashboard/projects`, `/project/<id>/workspace`, `/dashboard/merge_requests`,
`/dashboard/inbox`, `/project/<id>/releases`.

### Связанные артефакты

`components/layout/AppTopbar.vue`, `components/layout/AppShell.vue`,
`components/projects/ProjectRow.vue`, `pages/DashboardPage.vue`,
`pages/OntologyWorkspace.vue`, `design/gui-tree.yaml`.

## KI-014

### Исправление

Статус: `fixed`. Регрессионное покрытие: `src/__tests__/RemediationRoutes.spec.ts`, `tests/e2e/specs/design/remediation.spec.ts`.

### Суть проблемы

Кнопка «Справка» в topbar и сайдбаре выполняет `router.push('/help')`, но
маршрута `/help` нет — открывается страница 404.

### Влияние

Пользователь не может попасть в справку; навигация ведёт на ошибку.

### Условия проявления

Клик по «Справка» в сайдбаре или topbar.

### Связанные артефакты

`src/layouts/AppShell.vue`, `src/router/index.ts`, `src/locales/ru.json`.

## KI-015

### Исправление

Статус: `fixed`. Регрессионное покрытие: `deploy/docker-compose.test.yml`, `Makefile` (ENV=test mints `VEDO_DEV_JWT_TOKEN`), verified by `docker compose config` and `deploy/dev-jwt/gen-dev-jwt.js`.

`make docker-up ENV=test` минтит dev JWT и передаёт его frontend-контейнеру.

### Суть проблемы

`deploy/docker-compose.test.yml` выставляет `VEDO_SKIP_AUTH: "true"`, но не
передаёт `VEDO_DEV_JWT_TOKEN`, поэтому `config.js` содержит
`DEV_JWT_TOKEN: ""`. Frontend в SKIP_AUTH использует mock-токен
`skip-auth-token`, а API Gateway принимает только dev JWT → все реальные
API-вызовы возвращают `401 Invalid or expired token` (Dashboard показывает
`Failed to load dashboard: Invalid or expired token`). E2E design-тесты
маскируют проблему подменой `/api/v1/**` через `page.route`.

### Влияние

Реальный UI на тестовом стеке (без mocks) неработоспособен для любого
пользователя; проверки, запущенные без fixtures, дают ложную картину.

### Условия проявления

Открытие тестового frontend (порт 13000) без инъекции `vedo_session`.

### Связанные артефакты

`deploy/docker-compose.test.yml`, `apps/services/frontend/docker-entrypoint.sh`,
`apps/services/frontend/src/auth/session.ts`,
`tests/e2e/specs/design/fixtures.ts`.

## KI-016

### Суть проблемы

В dark-теме плашка `.branch-badge` на `/project/:id/versioning/commits`
использовала `color: var(--primary)` (`#3F5BE0`) на фоне `#090B10` — контраст
3.54:1 (< 4.5:1); axe фиксировал serious `color-contrast`.

### Влияние

Нарушение WCAG 2.2 AA 1.4.3; design-gate `a11y.spec.ts` падал в dark.

### Условия проявления

Открытие истории коммитов в dark-теме.

### Связанные артефакты

`apps/services/frontend/src/pages/VersioningPage.vue` (исправлено на
`--primary-text` / `--primary-border`), `tests/e2e/specs/design/a11y.spec.ts`.

## KI-017

### Суть проблемы

`apps/services/frontend/index.html` подключал Google Fonts runtime CDN
(`IBM Plex Mono` и `Inter`) вопреки требованию self-hosted шрифтов и запрету
runtime Google Fonts CDN из `REQ-FR-ui.experience.customization` F2/AC-2.

### Влияние

Внешняя зависимость от сети/CDN, утечка запросов, расхождение с Lattice
типографикой (Inter + JetBrains Mono self-hosted).

### Условия проявления

Загрузка любой страницы frontend до фикса.

### Связанные артефакты

`apps/services/frontend/index.html` (ссылки удалены),
`src/styles/fonts.css`, `REQ-FR-ui.experience.customization`.

## KI-018

### Суть проблемы

`AppShell.vue` запускал загрузку `/api/v1/inbox/counters` и `/api/v1/dashboard`
до разрешения маршрутизатора, поэтому standalone-страницы (`/login`,
`/public/:id`, `/auth/callback`) также отправляли запросы счётчиков и писали
404 в консоль.

### Влияние

Лишние сетевые запросы и шум консоли на публичных/гостевых маршрутах.

### Условия проявления

Открытие `/login` или `/public/:id`.

### Связанные артефакты

`apps/services/frontend/src/layouts/AppShell.vue` (добавлен
`await router.isReady()` перед проверкой `showShell`).

## KI-019

### Суть проблемы

Публичный лендинг `publish-browse-ui` не имел глобального `box-sizing:
border-box` и сброса `body`; секции с `width: 100%` и padding вызывали
горизонтальный overflow на 1440px и 320px, `body` был прозрачным. Хедер на
320px также выходил за viewport.

### Влияние

Нарушение 320px/200% zoom gate и визуальная деградация на мобильных.

### Условия проявления

Открытие лендинга на 1440px и 320px.

### Связанные артефакты

`apps/services/publish-browse-ui/src/styles/base.css` (добавлен),
`src/pages/LandingPage.vue` (адаптивный хедер), `design/UI-ACCEPTANCE.md`.

## KI-020

### Исправление

Статус: `fixed`. Регрессионное покрытие: `src/__tests__/LoginPage.spec.ts`.

### Суть проблемы

На `/login` четыре из пяти OAuth-провайдеров (VK ID, Yandex ID, Mail.ru,
Google) отключены (`disabled`) без видимого пояснения, почему они недоступны;
активна только корпоративная SSO. Это соответствует текущей конфигурации
`AUTH_BOUNDARY`, но UX не сообщает пользователю причину.

### Влияние

Пользователь видит неактивные кнопки без объяснения; снижается доверие и
непонятно, что делать дальше.

### Условия проявления

Открытие `/login`.

### Связанные артефакты

`apps/services/frontend/src/pages/LoginPage.vue`,
`REQ-NFR-ui.usability.wcag-mvp-scenarios` (категория A),
`REQ-NFR-ui.usability.error-feedback`.
