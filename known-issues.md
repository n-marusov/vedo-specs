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
| [`KI-021`](#ki-021) | `/metrics` падает и ломает RouterView | Critical | MetricsPage, router, AppShell | `open` | ux-owner |
| [`KI-022`](#ki-022) | Layout Workspace: гигантская активная вкладка и обрезанные панели | Critical | OntologyWorkspace, graph, property panel | `open` | ux-owner |
| [`KI-023`](#ki-023) | Горизонтальный overflow на 375px в Dashboard и Workspace | Critical | DashboardPage, OntologyWorkspace, responsive | `open` | ux-owner |
| [`KI-024`](#ki-024) | UUID проекта вместо имени в заголовках и хлебных крошках | Major | project pages, breadcrumbs, DeploymentsPage | `open` | ux-owner |
| [`KI-025`](#ki-025) | Members: чужое имя онтологии и битые данные участников | Major | MembersPage, org API | `open` | platform-owner |
| [`KI-026`](#ki-026) | Непереведённые ключи и англоязычные блоки в ru-локали | Major | VersioningPage, DashboardPage, locales | `open` | ux-owner |
| [`KI-027`](#ki-027) | Сырые технические ошибки вместо пользовательских состояний | Major | Versioning, SPARQL, Workspace, AuthorProfile, PublicOntology | `open` | ux-owner |
| [`KI-028`](#ki-028) | Поиск в шапке не работает, `/search` — пустая инструкция | Major | AppTopbar, SearchPage, CommandPalette | `open` | ux-owner |
| [`KI-029`](#ki-029) | Нативные `<select>` ломают dark-тему и состояние placeholder | Major | CreateProject, Issues, Releases, SPARQL, Versioning, MergeRequests | `open` | ux-owner |
| [`KI-030`](#ki-030) | Валидация создания проекта не показывает ошибку в зоне видимости | Major | CreateProjectPage | `open` | ux-owner |
| [`KI-031`](#ki-031) | Дублирующиеся действия и заголовки на Issues и других страницах | Major | IssuesPage, AgentSandboxPage, CommissionsPage, AgentPolicyPage | `open` | ux-owner |
| [`KI-032`](#ki-032) | Releases: лишний «Повторить», ISO-время и дубли карточек | Major | ReleasesPage, ReleaseList | `open` | ux-owner |
| [`KI-033`](#ki-033) | SPARQL: поле «Значение» выходит за карточку и перекрывает редактор | Major | SPARQLPage, SparqlBuilder | `open` | ux-owner |
| [`KI-034`](#ki-034) | Disabled-кнопки выглядят активными, текст низкоконтрастный | Major | ui-kit, SPARQLPage, ReleasesPage, Workspace, SponsorshipPanel | `open` | ux-owner |
| [`KI-035`](#ki-035) | Scrim палитры и drawer не перекрывает верхнюю панель | Major | CommandPalette, AppShell, mobile nav | `open` | ux-owner |
| [`KI-036`](#ki-036) | Сессия: долгий callback и 5-минутный токен без refresh | Major | auth/session, AuthCallbackPage, API | `open` | platform-owner |
| [`KI-037`](#ki-037) | Переходы между страницами 3–5 с без индикатора загрузки | Major | router, lazy pages, AppShell | `open` | ux-owner |
| [`KI-038`](#ki-038) | Публичные страницы: склейка текста, нативные radio, shell | Major | AuthorProfilePage, PublicOntologyPage | `open` | ux-owner |
| [`KI-039`](#ki-039) | Навигация: обрезанные подписи, нет активного пункта и меню проекта | Major | AppSidebar, GroupSidebar, Workspace | `open` | ux-owner |
| [`KI-040`](#ki-040) | Group detail и Validation: пустые страницы без состояния | Minor | GroupDetailPage, ValidationPage | `open` | ux-owner |
| [`KI-041`](#ki-041) | Viewer видит активные действия создания | Minor | ProjectsPage, AppTopbar, RBAC UI | `open` | ux-owner |
| [`KI-042`](#ki-042) | Доступные имена и цели: «0 0 0», звёзды, иконки действий | Minor | ProjectsPage, GroupsPage, ReleasesPage, AgentSandboxPage | `open` | ux-owner |
| [`KI-043`](#ki-043) | Versioning: UUID в колонке «Ветка», активный CTA при пустых base/target | Minor | VersioningPage, CommitHistory, DiffView | `open` | ux-owner |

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

## KI-021

### Суть проблемы

При открытии `/metrics` (1365×768, роль `owner`, без параметра проекта)
страница рендерит пустой `<main>`, в консоли появляется
`Unhandled error during execution of component update at <RouterView>` и
отклонённый промис `Missing required param "id"`. После этого любая
SPA-навигация по приложению также показывает пустой `<main>` до полной
перезагрузки страницы.

### Влияние

Маршрут метрик полностью недоступен, а его падение ломает навигацию по
остальному приложению до перезагрузки.

### Условия проявления

Прямой переход на `/metrics` или SPA-переход на него из любого раздела
(наблюдалось 2026-12-24 на `http://localhost:3000`).

### Связанные артефакты

`apps/services/frontend/src/pages/MetricsPage.vue` (хлебные крошки с
`ontology-workspace` и пустым `id`), `apps/services/frontend/src/router/index.ts`,
`apps/services/frontend/src/layouts/AppShell.vue`.

## KI-022

### Суть проблемы

В `OntologyWorkspace` при 1365×768 с развёрнутой боковой панелью активная
вкладка `.nav-switcher__btn--active` растянута в синий блок 143×565 px,
остальные вкладки — 91×565 и 92×565 px. Центральная область графа сжата до
61 px (текст `graph-empty` переносится в колонку 32 px, `scrollWidth` 74 > 60),
панель свойств 340 px обрезана правым краем viewport (`scrollWidth` 436 >
339), `.abox-bulk-toolbar` 423 > 313 — кнопки «Удалить выбранные» и «Снять
выбор» уходят за экран, `.workspace-content` и `.workspace-row` имеют
`scrollWidth` 974 при `clientWidth` 877. Горизонтальная прокрутка скрыта,
поэтому обрезанные элементы недоступны. После сворачивания боковой панели
граф расширяется до 340 px, но кнопка «Таблица» в его тулбаре всё равно
обрезана, а панель свойств по-прежнему имеет внутренний overflow. Левая
`GroupSidebar` шириной 240 px содержит только заголовок «ГРУППА ПРОЕКТА» и
пуста. В заголовке Workspace рядом с UUID отображается подчёркнутая ссылка
«Обзор», а тултип выбранного класса «Event» перекрывает поле поиска классов.

### Влияние

Основной экран редактирования онтологии непригоден: панели и кнопки
массовых действий обрезаны, граф нечитаем, значительная часть ширины занята
пустой боковой панелью.

### Условия проявления

Открытие `/project/:id/workspace` при 1365×768 (светлая и тёмная темы;
развёрнутая и свёрнутая основная боковая панель).

### Связанные артефакты

`apps/services/frontend/src/pages/OntologyWorkspace.vue`,
`.nav-switcher`, `.graph-panel`, `.property-panel`, `.abox-bulk-toolbar`,
`design/gui-tree.yaml` (`OntologyWorkspace`, splitter, responsive).

## KI-023

### Суть проблемы

На 375×812 `DashboardPage` сохраняет двухколоночную нижнюю сетку:
`.dash-left` и `.activity-card` имеют ширину 743 px, правая граница карточки
внимания — 763 px. Кнопка фильтра «Всё», переключатель «Вся команда / Мои» и
правая колонка «Недавние онтологии» оказываются за пределами viewport;
`overflow-x` документа скрыт, поэтому до них нельзя доскроллить. В
`OntologyWorkspace` на 375px контент также имеет ширину 743 px: активная
вкладка занимает 140×515 px, вкладки и панели уходят за правый край, левая
панель классов и правый инспектор не открываются как drawer (несмотря на
`breakpoint_drawer: 1024px`). Заголовок мобильного drawer «РАБОЧЕЕ
ПРОСТРАНСТВО» переносится на две строки.

### Влияние

На мобильной ширине недоступны элементы управления дашборда и почти весь
редактор онтологии; интерфейс визуально обрезан без возможности прокрутки.

### Условия проявления

Viewport 375×812, светлая и тёмная темы; `/dashboard/home` (проскроллить вниз)
и `/project/:id/workspace`.

### Связанные артефакты

`apps/services/frontend/src/pages/DashboardPage.vue` (`.dash-left`,
`.attention-card`, `.activity-card`),
`apps/services/frontend/src/pages/OntologyWorkspace.vue`,
`apps/services/frontend/src/layouts/AppShell.vue`, адаптивные стили.

## KI-024

### Суть проблемы

Вместо имени проекта «Event» интерфейс показывает сырой UUID
`051473c6-3218-4e1f-967b-9cc37be9c312`: в хлебных крошках и заголовках
Workspace, Overview (H1), Releases, SPARQL (контекст), Members (крошки),
Validation (контекст), SHACL, Issues, Agent, Versioning и в заголовке
Workspace рядом со ссылкой «Обзор». В крошках Releases отсутствует уровень
«Проекты». На странице Deployments карточка показывает `онтология · vv1.0.0`
(двойное `v`) и UUID в URL/строке статуса.

### Влияние

Пользователь не видит, с каким проектом работает; технические
идентификаторы снижают доверие и затрудняют навигацию.

### Условия проявления

Любая страница `/project/:id/*` и `/dashboard/deployments` при 1365×768.

### Связанные артефакты

`OntologyWorkspace.vue`, `OntologyOverviewPage.vue`, `ReleasesPage.vue`,
`SPARQLPage.vue`, `MembersPage.vue`, `ValidationPage.vue`, `ShaclPage.vue`,
`VersioningPage.vue`, `IssuesPage.vue`, `AgentSandboxPage.vue`,
`DeploymentsPage.vue`, общий компонент хлебных крошек.

## KI-025

### Суть проблемы

На странице Members проекта Event выводится «Управление доступом для:
ProductOntology». Участники отображаются как `system` и `user-123` с ролью
«Владелец» и адресами `@vedo.local` (отсутствует локальная часть). Бейдж
количества «2» вынесен в правый верхний угол отдельно от заголовка, а
действия добавления участника не видно даже для роли `owner`.

### Влияние

Экран управления доступом вводит в заблуждение: имя защищаемой онтологии и
данные участников не соответствуют проекту, приглашение участников
недоступно.

### Условия проявления

Открытие `/project/051473c6-3218-4e1f-967b-9cc37be9c312/members` под
пользователем Frank Owner.

### Связанные артефакты

`apps/services/frontend/src/pages/MembersPage.vue`,
`apps/services/frontend/src/api/org.ts`, данные `/api/v1/projects/:id/members`.

## KI-026

### Суть проблемы

В русской локали отображается сырой ключ `versioning.title` (хлебные крошки и
заголовок на страницах коммитов, ветвей, сравнения, тегов, графа и
merge requests). Дашборд содержит англоязычные блоки: «Review requested»,
«Mentions», «Waiting for me», «Projects», «Visible projects», «Merge requests
awaiting your review», «Mentions in discussions», «Items waiting on your
action», «All team», «Recent». Сообщения об ошибках также приходят на
английском: `Token has expired`, `Request failed with status code 500/404`.

### Влияние

Смешение языков и сырые ключи выглядят как сломанная локализация; часть
текста непонятна пользователю русскоязычного интерфейса.

### Условия проявления

Русская локаль (`vedo-locale=ru`), страницы Versioning, Dashboard, SPARQL,
Workspace, AuthorProfile, командная палитра.

### Связанные артефакты

`apps/services/frontend/src/pages/VersioningPage.vue`,
`DashboardPage.vue`, `apps/services/frontend/src/locales/ru.json`,
`en.json`, компонент хлебных крошек.

## KI-027

### Суть проблемы

Вместо пользовательских состояний показываются сырые технические ошибки:
`Не удалось загрузить данные версионирования: ApolloError: GraphQL response c…`
(граф репозитория), `Request failed with status code 500` дважды красным
текстом в «Визуальном построителе» и «Сохранённых запросах» SPARQL,
`Request failed with status code 404` на `/authors/<несуществующий>`,
`Не удалось загрузить онтологию: Token has expired` в Workspace,
`Token has expired` в командной палитре. В состоянии ошибки публичной
онтологии одновременно показывается баннер «Вы просматриваете опубликованный
снимок. Редактирование отключено.».

### Влияние

Пользователь не понимает, что произошло и что делать; технические детали
утекают в UI, а противоречивый баннер вводит в заблуждение.

### Условия проявления

Ошибка GraphQL/HTTP/истёкший токен или отсутствующая сущность на страницах
Versioning (graph), SPARQL, Workspace, AuthorProfile, PublicOntology,
командной палитре.

### Связанные артефакты

`VersioningPage.vue`, `SPARQLPage.vue`, `AuthorProfilePage.vue`,
`OntologyWorkspace.vue`, `PublicOntologyPage.vue`, `CommandPalette.vue`,
`apps/services/frontend/src/api/http.ts` и обработка ошибок API.

## KI-028

### Суть проблемы

Поле поиска в шапке «Поиск или переход…» принимает текст (например,
`event`), но не показывает подсказок и не реагирует на Enter — остаётся
`/dashboard/home`. Страница `/search` содержит только текст «Нажмите Ctrl+K
или /, чтобы открыть палитру команд» и не выполняет поиск. Палитра
открывается по Ctrl+K и по кнопке поиска на мобильном, но не по вводу в
десктопное поле шапки.

### Влияние

Основная точка входа для поиска и перехода по разделам не работает;
поведение поиска различается между desktop и mobile.

### Условия проявления

Ввод в `.header-search-input` и Enter на desktop; открытие `/search`;
сравнение с мобильной кнопкой поиска.

### Связанные артефакты

`apps/services/frontend/src/components/layout/AppTopbar.vue` (или компонент
шапки), `apps/services/frontend/src/pages/SearchPage.vue`,
`CommandPalette.vue`.

## KI-029

### Суть проблемы

В тёмной теме нативные `<select>` отображаются с серо-оливковым фоном
(`#4a4a45`), который не совпадает с тёмными полями ввода и карточками:
«Выберите группу» на создании проекта, «Шаблон» в форме Issues, «Видимость»
в диалоге публикации, выбор проекта «Event» на Merge Requests, селекты класса
в SPARQL, фильтры ветки/автора в Versioning, селекты тулбара графа
(«Глубина», «Тип», «Dagre»). Placeholder («Выберите группу») оформлен как
выбранное значение.

### Влияние

Формы выглядят несогласованными, элементы выбора — как системные или
неактивные; неясно, выбрано ли значение.

### Условия проявления

Тёмная тема, 1365×768; перечисленные страницы и диалоги.

### Связанные артефакты

`CreateProjectPage.vue`, `IssuesPage.vue`, `ReleasesPage.vue` (диалог),
`MergeRequestsPage.vue`, `SPARQLPage.vue`, `VersioningPage.vue`,
`OntologyWorkspace.vue`, глобальные стили форм / ui-kit `Select`.

## KI-030

### Суть проблемы

При отправке пустой формы «Создать проект» с прокрученной вниз страницы
показывается только ошибка «Группа обязательна» (12px, красный) над видимой
областью (`top: -103.5` при `scrollTop: 378`). Фокус остаётся на `BODY`,
автоскролла и сводки ошибок нет, поле не получает визуального invalid-состояния,
ошибка для пустого «Название проекта» не показывается.

### Влияние

Пользователь нажимает основную кнопку и не видит никакой реакции; ошибку
нужно искать прокруткой вверх.

### Условия проявления

`/dashboard/projects/new`, клик «Создать проект» с пустыми полями при
прокрутке к футеру формы.

### Связанные артефакты

`apps/services/frontend/src/pages/CreateProjectPage.vue`, обработка
валидации формы.

## KI-031

### Суть проблемы

На Issues одновременно отображаются две одинаковые основные кнопки «Новая
проблема» (в заголовке страницы и в заголовке карточки). После открытия формы
кнопка в заголовке меняется на синюю primary-кнопку «Отмена», при этом в
форме есть вторая «Отмена»; сама форма не имеет заголовка и карточки. H1 и H2
дублируются: «Проблемы» (Issues), «Песочницы» (Agent), «Комиссии»
(Commissions), «Политика автономии» (Agent Policy).

### Влияние

Неясно, какое действие является основным; дублирующиеся кнопки и заголовки
создают визуальный шум и риск случайной отмены/повторного открытия.

### Условия проявления

`/project/:id/issues` (до и после нажатия «Новая проблема»),
`/project/:id/agent`, `/commissions`, `/organization/agent-policy`.

### Связанные артефакты

`IssuesPage.vue`, `IssueForm`, `AgentSandboxPage.vue`,
`CommissionsPage.vue`, `AgentPolicyPage.vue`.

## KI-032

### Суть проблемы

На Releases в успешном состоянии (релиз `v1.0.0` загружен) рядом с
«Опубликовать снимок» всегда показана кнопка «Повторить»; она же видна в
состоянии загрузки. Карточка релиза показывает автора как «— · 24.12.2026»,
время публикации — сырой ISO
`2026-12-24T17:50:06.886717197Z`, ниже выводится вторая карточка «Initial
release» с тем же `v1.0.0` на другом фоне и необъяснимым чипом «Initial
seeded ontology».

### Влияние

Экран релизов выглядит незавершённым: retry в success-состоянии путает,
технические даты и дубли карточек снижают доверие к опубликованным данным.

### Условия проявления

`/project/:id/releases` после загрузки списка релизов.

### Связанные артефакты

`ReleasesPage.vue`, `ReleaseList`, `ReleaseCard`, API релизов.

## KI-033

### Суть проблемы

В SPARQL-конструкторе поле «Значение» в строке фильтра выходит за правую
границу карточки «Визуальный построитель» (карточка заканчивается на x=424,
поле — на x=545) и перекрывает область карточки редактора; поля «Свойство» и
«Значение» стоят почти вплотную. В тулбаре редактора подпись «Формат
результата» находится выше селекта, из-за чего селект смещён вниз
относительно кнопок «Запустить»/«Форматировать»/«Экспорт».

### Влияние

Элементы формы визуально наезжают друг на друга, строку фильтра неудобно
заполнять; тулбар выглядит разбалансированным.

### Условия проявления

`/project/:id/query` при 1365×768 (в т.ч. после ошибки загрузки классов).

### Связанные артефакты

`apps/services/frontend/src/pages/SPARQLPage.vue`, `SparqlBuilder`,
`SPARQLQueryEditor`.

## KI-034

### Суть проблемы

Disabled-кнопки сохраняют насыщенную primary-заливку или получают светлую
лавандовую заливку с низкоконтрастным текстом: «▶ Запустить»,
«Форматировать», «Экспорт», «Сохранить» (SPARQL), «Опубликовать» (диалог
публикации), «Сохранить» (Workspace), «Копировать» (Releases). Кнопка
«Поддержать» на профиле автора имеет `disabled=true`, но фон `rgb(63, 91,
224)` и белый текст, то есть выглядит активной. Оба radio-выбора тарифа
поддержки имеют `checked=false`, хотя визуально первый выглядит выбранным.

### Влияние

Пользователь не может отличить доступное действие от заблокированного;
неактивные подписи плохо читаются, а мнимо выбранный тариф вводит в
заблуждение.

### Условия проявления

SPARQL, диалог публикации релиза, Workspace, профиль автора
(`/authors/alice`), светлая и тёмная темы.

### Связанные артефакты

ui-kit кнопки / токены состояний (`--primary`, disabled-стили),
`SPARQLPage.vue`, `ReleasesPage.vue`, `OntologyWorkspace.vue`,
`SponsorshipPanel.vue`.

## KI-035

### Суть проблемы

Затемнение (scrim) командной палитры на desktop начинается ниже верхней
панели: шапка остаётся яркой и доступной, поле поиска в шапке видно
одновременно с полем палитры. На mobile открытые drawer и палитра также
оставляют правую часть верхней панели (тема, аватар) незатемнённой. При этом
диалог публикации затемняет весь viewport, включая шапку — поведение
overlay-слоёв несогласовано. После закрытия палитры синий focus-ring остаётся
на кнопке поиска в шапке.

### Влияние

Модальные и drawer-слои не изолируют фон; возможны случайные клики по шапке и
путаница из-за двух одновременных полей поиска.

### Условия проявления

Ctrl+K на desktop (1365×768); hamburger drawer и кнопка поиска на 375×812;
сравнение с диалогом «Опубликовать снимок».

### Связанные артефакты

`CommandPalette.vue`, `apps/services/frontend/src/layouts/AppShell.vue`,
мобильный navigation drawer, `ReleaseList` / диалог публикации.

## KI-036

### Суть проблемы

После корпоративного SSO страница `/auth/callback` показывает «Выполняется
вход…» около 11–14 секунд до перехода в приложение (наблюдалось многократно).
Access-token живёт 300 секунд (`exp - iat = 300`), refresh не выполняется:
после истечения API-запросы возвращают `Token has expired`, приложение не
перенаправляет на `/login` и не предлагает войти повторно; пользователь
видит ошибки загрузки и кнопки «Повторить», после чего вынужден вручную
повторять SSO.

### Влияние

Сессия обрывается каждые 5 минут; незавершённые действия и формы теряются,
работа с длинными сценариями (редактор, review) практически невозможна без
постоянного перелогина.

### Условия проявления

Вход через SSO и использование приложения дольше 5 минут (1365×768 и
375×812).

### Связанные артефакты

`apps/services/frontend/src/auth/session.ts`,
`apps/services/frontend/src/pages/AuthCallbackPage.vue`,
`apps/services/frontend/src/router/index.ts`, API-интерцепторы.

## KI-037

### Суть проблемы

При SPA-переходах URL меняется сразу, но предыдущая страница остаётся на
экране 3–5 секунд без индикатора загрузки, после чего появляется новая
страница или её loading-состояние. Наблюдалось: Validation → Releases (~5 с),
домашняя → Workspace (~4 с до «Загрузка онтологии…»), ранее — Projects →
Workspace и Projects → Reload. При жёсткой перезагрузке `<main>` также
остаётся пустым несколько секунд.

### Влияние

Интерфейс выглядит зависшим; пользователь нажимает элементы повторно или
считает, что переход не сработал.

### Условия проявления

SPA-навигация между крупными разделами на `http://localhost:3000`
(dev-сборка, 2026-12-24).

### Связанные артефакты

`apps/services/frontend/src/router/index.ts` (lazy-компоненты страниц),
`AppShell.vue`, загрузка данных страниц.

## KI-038

### Суть проблемы

На публичном профиле автора (`/authors/alice`) строка онтологии выводится
без разделителя: «Product OntologyProducts and categories». Тарифы поддержки
— нативные radio 12×12 без выбранного по умолчанию значения, при этом
кнопка «Поддержать» disabled и выглядит активной (см. KI-034). Страница
открыта внутри авторизованного shell (сайдбар «Рабочее пространство», шапка),
хотя маршрут публичный. На `/public/:id` при ошибке загрузки заголовок
«Публичная онтология» дублируется, а баннер «Вы просматриваете опубликованный
снимок…» показывается даже когда снимок не загружен.

### Влияние

Публичные страницы выглядят сырыми и противоречивыми; публичный профиль
раскрывает внутреннюю навигацию рабочего пространства.

### Условия проявления

`/authors/alice`, `/authors/<несуществующий>`,
`/public/051473c6-3218-4e1f-967b-9cc37be9c312` (и `/public/<ontology_id>`).

### Связанные артефакты

`apps/services/frontend/src/pages/AuthorProfilePage.vue`,
`SponsorshipPanel.vue`, `PublicOntologyPage.vue`,
`apps/services/frontend/src/layouts/AppShell.vue`.

## KI-039

### Суть проблемы

В развёрнутом сайдбаре (240 px) подписи обрезаны: «Запросы на слиян…»
(`scrollWidth` 132 > `clientWidth` 128) и «Свернуть боковую пан…» (171 > 160).
Счётчики `0` показываются у всех пунктов и в шапке, хотя не несут информации.
На маршрутах `/project/:id/*` ни один пункт сайдбара не активен (нет active
rail), а собственного меню проекта в оболочке нет: доступ к Releases, Query,
Members, Validation, Issues, Agent, Versioning возможен только по URL или
отдельным ссылкам с Overview/Workspace. В Workspace левая `GroupSidebar`
шириной 240 px пуста (только заголовок «ГРУППА ПРОЕКТА»).

### Влияние

Пользователь теряет контекст раздела и не может перейти между разделами
проекта через навигацию; обрезанные подписи ухудшают читаемость.

### Условия проявления

Развёрнутый сайдбар 240 px, страницы `/dashboard/*` и `/project/:id/*`.

### Связанные артефакты

`apps/services/frontend/src/layouts/AppShell.vue` / сайдбар,
`apps/services/frontend/src/pages/OntologyWorkspace.vue` (`GroupSidebar`),
`design/gui-tree.yaml` (`ProjectSidebar`, `GroupSidebar`).

## KI-040

### Суть проблемы

Страница группы `/dashboard/groups/:id` показывает только заголовок и три
статических показателя («0 Подгруппы», «Проекты», «Участники»), визуально
похожих на вкладки, но не кликабельных; списков проектов/участников и
контента под ними нет, ниже — пустое пространство. На `/project/:id/validation`
после «Последняя валидация: Никогда» выводится только разделительная линия
без пустого состояния или подсказки.

### Влияние

Страницы выглядят пустыми/недоделанными; пользователь не понимает, есть ли
данные и как их получить.

### Условия проявления

`/dashboard/groups/5c116351-a04e-46ce-b403-fdd51b1fb9f3` и
`/project/:id/validation` до первого запуска валидации.

### Связанные артефакты

`apps/services/frontend/src/pages/GroupDetailPage.vue`,
`ValidationPage.vue`.

## KI-041

### Суть проблемы

Под пользователем `Alice Viewer` (роль `viewer`) на страницах Projects и в
шапке активны и доступны кнопки создания: «Новый проект», «Форкнуть
демо-проект», пункт «+» с меню «Новый проект / Новая группа». Они не
скрыты и не заблокированы, хотя роль не предполагает создание.

### Влияние

Read-only пользователь видит недоступные действия и может получить
непонятную ошибку после клика; интерфейс не отражает права роли.

### Условия проявления

Вход как `alice` / роль `viewer`, страницы `/dashboard/projects` и шапка.

### Связанные артефакты

`ProjectsPage.vue`, `AppTopbar.vue`, `CommandPalette.vue`, проверка ролей в
UI.

## KI-042

### Суть проблемы

Доступные имена и размеры целей не отражают смысл элементов: строки
проектов/групп озвучиваются как `Event Публичный 0 0 0` (три счётчика без
подписей), кнопка звезды на Releases — «Отметить онтологию» с отдельным
неподписанным «0», ссылка «Политика автономии» на странице Agent имеет
высоту 20 px (меньше 24 px), иконки действий в таблице участников мелкие и
без подписей, цветовые счётчики в строках списка — 11–12 px.

### Влияние

Пользователи скринридеров не понимают значения счётчиков и назначения
иконок; мелкие цели затрудняют наведение и клик.

### Условия проявления

`/dashboard/projects`, `/dashboard/groups`, `/project/:id/releases`,
`/project/:id/agent`, `/project/:id/members`.

### Связанные артефакты

`ProjectsPage.vue`, `GroupsPage.vue`, `ReleasesPage.vue`,
`AgentSandboxPage.vue`, `MembersPage.vue`, ui-kit `Badge`/`IconButton`.

## KI-043

### Суть проблемы

В таблице коммитов Versioning колонка «Ветка» содержит UUID
(`80e91df9-47e8-4b94-9103-727e5a46b62`) вместо имени ветки; в строке
фильтров между селектом ветки и селектом автора разрыв ~119 px против 20 px
до поиска. На странице сравнения ревизий кнопка «Создать запрос на слияние»
активна при пустых базе и цели (`База: —`, `Цель: —`) и нуле изменений.

### Влияние

Таблица вводит в заблуждение о ветке коммита; фильтры выглядят
разбалансированными; действие можно запустить в заведомо невалидном
состоянии.

### Условия проявления

`/project/:id/versioning/commits` и
`/project/:id/versioning/compare`.

### Связанные артефакты

`apps/services/frontend/src/pages/VersioningPage.vue`, `CommitHistory`,
`DiffView`.
