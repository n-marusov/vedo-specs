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
| [`KI-007`](#ki-007) | Реестр прецедентов и матрица US→UC расходятся с файлами | Minor | `specs/use-cases/README.md`, traceability | `fixed` | qa-lead |
| [`KI-044`](#ki-044) | Данные dev-окружения в in-memory хранилищах теряются при рестарте | Major | api-gateway, social-service, publisher-service, mcp-server | `fixed` | platform-owner |
| [`KI-045`](#ki-045) | Validation checks всегда пусты, rerun ничего не пересчитывает | Major | ValidationPage, validation_handler | `open` | platform-owner |
| [`KI-046`](#ki-046) | Metrics ontology endpoints возвращают 404 | Major | MetricsPage, metrics-service, api-gateway | `open` | platform-owner |
| [`KI-047`](#ki-047) | Домен тегов версий отсутствует, /versioning/tags пуст | Minor | VersioningPage, versioning-service | `open` | domain-architect |
| [`KI-048`](#ki-048) | Комментарии дублируются под project.id и ontology_id | Major | commenting-service, seed, CommentsPage | `fixed` | domain-architect |
| [`KI-049`](#ki-049) | Профили авторов ссылаются на несуществующие demo-онтологии | Minor | AuthorProfilePage, social-service | `fixed` | platform-owner |
| [`KI-050`](#ki-050) | Workspace и Overview показывают UUID проекта вместо имени | Major | OntologyWorkspace, OntologyOverviewPage, project context | `fixed` | ux-owner |
| [`KI-051`](#ki-051) | Хлебные крошки Members и Merge requests без уровня проекта | Minor | MembersPage, MergeRequestsPage, Breadcrumbs | `fixed` | ux-owner |
| [`KI-052`](#ki-052) | Синие поверхности графа с низкоконтрастным текстом | Major | GraphVisualization, tokens, светлая/тёмная тема | `fixed` | ux-owner |
| [`KI-053`](#ki-053) | Hover активной вкладки вида снижает контраст текста до 2.77:1 | Minor | OntologyWorkspace, светлая тема | `fixed` | ux-owner |
| [`KI-054`](#ki-054) | Тулбар и контролы графа: «Таблица», дублированный зум, доступность | Major | GraphVisualization, Vue Flow Controls | `fixed` | ux-owner |
| [`KI-055`](#ki-055) | Правая панель свойств: вложенная прокрутка и обрезание контента | Major | OntologyWorkspace, PropertyPanel | `fixed` | ux-owner |
| [`KI-056`](#ki-056) | ABox bulk toolbar обрезает кнопки массовых действий | Major | AboxBulkToolbar, OntologyWorkspace | `fixed` | ux-owner |
| [`KI-057`](#ki-057) | Инспектор свойств недоступен на ширине 1024–1280px | Major | OntologyWorkspace, адаптивная вёрстка | `fixed` | ux-owner |
| [`KI-058`](#ki-058) | Workspace на 375px: дубль «Иерархия классов», тесный тулбар графа | Major | OntologyWorkspace, GraphVisualization, адаптивная вёрстка | `fixed` | ux-owner |
| [`KI-059`](#ki-059) | Диалоги создания сущностей: подписи не связаны с текстовыми полями | Major | CreateClassDialog, CreatePropertyDialog, CreateIndividualDialog | `fixed` | ux-owner |
| [`KI-060`](#ki-060) | Вкладка «История» дублирует заголовок и вкладки сущности | Minor | PropertyPanel, EntityHistoryPanel | `fixed` | ux-owner |
| [`KI-061`](#ki-061) | Endpoint истории сущности 404, панель показывает сырую ошибку | Major | EntityHistoryPanel, api/versioning, api-gateway | `fixed` | platform-owner |
| [`KI-062`](#ki-062) | Список ревизий показывает сырые UUID коммитов | Major | RevisionContextSwitcher, useVersionContext | `fixed` | ux-owner |
| [`KI-063`](#ki-063) | Даты, статусы и типы в сыром/английском формате | Minor | IssuesPage, AgentSandboxPage, ReleaseList, Overview, PropertyPanel | `fixed` | ux-owner |
| [`KI-064`](#ki-064) | Overview противоречит страницам Validation и Merge requests | Major | OntologyOverviewPage, ValidationPage, MergeRequestsPage | `fixed` | platform-owner |
| [`KI-065`](#ki-065) | Боковая навигация: переносы, дубли и активный пункт вне экрана | Minor | WorkspaceSidebar, AppShell | `fixed` | ux-owner |
| [`KI-066`](#ki-066) | Центральная панель иерархии пуста, карточка класса прижата к краю | Minor | OntologyWorkspace, detail-panel | `fixed` | ux-owner |
| [`KI-067`](#ki-067) | Мелкие цели: чекбокс индивида 12×12 и ссылки высотой 18px | Minor | OntologyWorkspace, Overview, Releases | `fixed` | ux-owner |
| [`KI-068`](#ki-068) | Validation: дублируется CTA «Запустить валидацию» | Minor | ValidationPage | `fixed` | ux-owner |
| [`KI-069`](#ki-069) | Создание класса/свойства/индивида в Workspace падает с 422 | Critical | CreateClassDialog, CreatePropertyDialog, CreateIndividualDialog, api/ontology | `fixed` | platform-owner |
| [`KI-070`](#ki-070) | Ошибки useErrorPresentation не отображаются в интерфейсе | Major | useErrorPresentation, Workspace, Publish, SPARQL, SHACL, AI | `fixed` | ux-owner |
| [`KI-071`](#ki-071) | Сохранение черновика Workspace: PUT /draft возвращает 404 | Major | useDraftState, OntologyWorkspace, api-gateway | `fixed` | platform-owner |
| [`KI-072`](#ki-072) | Редактирование и удаление классов/свойств и значений индивидов отсутствуют в GUI | Major | OntologyWorkspace, PropertyPanel, api/ontology | `fixed` | ux-owner |
| [`KI-073`](#ki-073) | Drag-and-drop иерархии классов не сохраняется | Major | ClassTree, OntologyWorkspace, US-editor.classes.hierarchy-drag-drop | `fixed` | ux-owner |
| [`KI-074`](#ki-074) | CreateClassDialog: родитель ограничен owl:Thing / none | Major | CreateClassDialog, US-editor.classes.create-parents | `fixed` | ux-owner |
| [`KI-075`](#ki-075) | SPARQL endpoint игнорирует ontologyId и смешивает данные онтологий | Critical | api-gateway, ontology-service, SPARQLPage | `fixed` | platform-owner |
| [`KI-076`](#ki-076) | Штатные SPARQL-запросы отклоняются, ошибка неинформативна | Major | SPARQLPage, api/sparql, api-gateway, ontology-service | `fixed` | platform-owner |
| [`KI-077`](#ki-077) | Форк демо-проекта недоступен: пустой quick start и 404 | Major | DashboardPage, ForkQuickStart, fork.ts, api-gateway | `fixed` | platform-owner |
| [`KI-078`](#ki-078) | Палитра команд не фильтрует результаты поиска | Major | CommandPalette, SearchPage, useCommandPalette | `fixed` | ux-owner |
| [`KI-079`](#ki-079) | Проектные команды палитры доступны без контекста проекта | Minor | CommandPalette, useCommandPalette | `fixed` | ux-owner |
| [`KI-080`](#ki-080) | Входящие: пункты не ведут к целевым объектам | Major | InboxPage, dev_seed.go, inbox_handler | `open` | platform-owner |
| [`KI-081`](#ki-081) | Страница комментариев недоступна без query-параметра проекта | Major | CommentsPage, router, InboxPage | `open` | ux-owner |
| [`KI-082`](#ki-082) | Group detail: проектная навигация с groupId, группа недостижима из списка | Major | GroupDetailPage, GroupsPage, WorkspaceSidebar | `fixed` | ux-owner |
| [`KI-083`](#ki-083) | Участники: нельзя добавить участника; роли Maintainer/Developer показаны как «Наблюдатель» | Major | MembersPage, api/org, OntologyOverviewPage | `fixed` | ux-owner |
| [`KI-084`](#ki-084) | Ветки: нет создания/переключения, все ветки «default», вкладка «Активные» пуста | Major | VersioningPage, BranchList, versioning-service | `open` | domain-architect |
| [`KI-085`](#ki-085) | Сравнение ревизий: нельзя выбрать базу и цель | Major | VersioningPage, SemanticDiffView | `open` | ux-owner |
| [`KI-086`](#ki-086) | Граф репозитория: endpoint 404 | Major | VersioningPage, RepositoryGraph, api-gateway | `open` | platform-owner |
| [`KI-087`](#ki-087) | В таблице коммитов Versioning автор виден только как инициалы | Minor | CommitHistory, VersioningPage | `open` | ux-owner |
| [`KI-088`](#ki-088) | Необратимые действия выполняются без подтверждения | Major | MergeRequestDetailPage, DeploymentsPage | `fixed` | ux-owner |
| [`KI-089`](#ki-089) | Deployments: дублированный фильтр и строки с UUID/user-123 | Minor | DeploymentsPage | `fixed` | ux-owner |
| [`KI-090`](#ki-090) | Merge requests: вкладка «Поиск» не ищет, фильтр не соответствует содержимому | Major | MergeRequestsPage, MergeRequests, ru.json | `open` | ux-owner |
| [`KI-091`](#ki-091) | Лента коммитов /commits — статическая заглушка без фильтров и сравнения | Major | RecentCommits, RecentCommitsPage | `open` | ux-owner |
| [`KI-092`](#ki-092) | SHACL Rule Builder: тупиковое пустое состояние и нет точки входа | Major | ShaclPage, SHACLRuleBuilder | `open` | ux-owner |
| [`KI-093`](#ki-093) | Overview: чек-лист «Создайте первый класс» не учитывает классы | Minor | OntologyOverviewPage | `fixed` | ux-owner |
| [`KI-094`](#ki-094) | Неполная локализация оболочки: английские подписи в русском UI и наоборот | Minor | DashboardPage, IssuesPage, AppShell, locales | `fixed` | ux-owner |
| [`KI-095`](#ki-095) | Неверная плюрализация счётчика во Входящих («элемент(ов)») | Minor | InboxPage, locales/ru.json | `fixed` | ux-owner |
| [`KI-096`](#ki-096) | Публичный просмотр демо-онтологии статичен, «All demos» на английском | Major | publish-browse-ui, DemoOntologyView | `open` | ux-owner |
| [`KI-097`](#ki-097) | Профиль автора: онтологии не кликабельны, заголовок и описание слиты | Minor | AuthorProfilePage | `open` | ux-owner |
| [`KI-098`](#ki-098) | Отсутствуют GUI-экраны для части US (support, admin, account, annotations) | Major | router, AppShell, AnnotationDialog, ticket components | `open` | specs-maintainer |
| [`KI-099`](#ki-099) | Releases: один релиз показан двумя карточками и техническим сообщением | Minor | ReleasesPage, ReleaseList | `open` | ux-owner |
| [`KI-100`](#ki-100) | Overview: запрос классов с `page=0` возвращает 400 | Minor | OntologyOverviewPage, api/ontology, api-gateway | `open` | platform-owner |
| [`KI-101`](#ki-101) | Workspace: имя индивида дублируется в каждой строке таблицы | Minor | OntologyWorkspace, ABox-таблица | `open` | ux-owner |
| [`KI-102`](#ki-102) | Граф: переключение TBox↔ABox не пересчитывает масштаб | Major | GraphVisualization, OntologyWorkspace | `open` | ux-owner |
| [`KI-103`](#ki-103) | Инспектор: «История» и «Авторство» дублируют записи, «База» показывает UUID | Major | PropertyPanel, EntityHistoryPanel, versioning-service | `open` | ux-owner |
| [`KI-104`](#ki-104) | Вкладка «Связи» индивида пуста при наличии ссылочных свойств | Minor | PropertyPanel | `open` | ux-owner |
| [`KI-105`](#ki-105) | Коммиты не изолированы по проекту: видны коммиты других онтологий | Critical | VersioningPage, RevisionContextSwitcher, versioning-service, api-gateway | `open` | platform-owner |
| [`KI-106`](#ki-106) | SPARQL: успешный SELECT возвращает строки, но UI показывает «Нет результатов» | Major | SPARQLPage, api/sparql, api-gateway | `fixed` | platform-owner |
| [`KI-107`](#ki-107) | Комментарии: страница показывает «Комментариев пока нет» при 11 комментариях | Major | CommentsPage, commenting-service, api-gateway | `open` | platform-owner |
| [`KI-108`](#ki-108) | Validation: «Последняя валидация» и «Валидация ещё не запускалась» одновременно | Major | ValidationPage | `open` | platform-owner |
| [`KI-109`](#ki-109) | Deployments: новое развёртывание без имени онтологии, дубль версии и SHA | Minor | DeploymentsPage, publisher-service | `open` | platform-owner |
| [`KI-110`](#ki-110) | Лента /commits: сырой UUID ветки, строки не кликабельны, «Мои проекты» пуст | Minor | RecentCommits, RecentCommitsPage | `open` | ux-owner |
| [`KI-111`](#ki-111) | MR detail: дата комментария в формате en-US и «Validation passed» | Minor | MergeRequestDetailPage | `open` | ux-owner |
| [`KI-112`](#ki-112) | ABox-тулбар: поповеры «Столбцы» и «Фильтр» перекрываются и не закрываются по Esc | Minor | AboxObjectsToolbar | `open` | ux-owner |
| [`KI-113`](#ki-113) | Agent Sandbox: «Новая песочница» создаёт дубликаты без диалога | Minor | AgentSandboxPage | `open` | ux-owner |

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

### Актуализация (2026-12-29)

В GUI подтверждено: создание класса в Workspace (`POST /ontologies/:id/classes`)
возвращает `201` и записывает коммит `05ff8c03` («Ontology mutation commit
recorded; Neo4j materialization deferred to merge/checkout»), но класс
`AuditProbe` не появляется в списке и в графе (`GET .../classes/AuditProbe` →
`404`); диалог закрывается без ошибки.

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

### Решение (2026-12-25)

`specs/use-cases/README.md` сверен с фактическим корпусом (76 UC в 17 доменах,
полный реестр и матрица US→UC); `tools/sdd-migration/check_traceability.py`
подтверждает 119 US, 76 UC, 121 ребро US→UC, 0 пропусков и 0 waiver-исключений;
`specs/traceability.yaml` перегенерирован (647 связей);
`tools/scripts/specs-validate.sh --fast` — 11/11 PASS (exit 0).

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

### Решение KI-044 (2026-12-25)

Состояние сервисов перенесено в PostgreSQL: `social-service` (`SOCIAL_DATABASE_URL`,
миграции `001`/`002`), `api-gateway` (`vedo_gateway`/`vedo_queries`, миграции
`002`/`003`, startup-seed), `mcp-server` (`vedo_mcp`, `001_mcp_audit.sql`),
`publisher-service` (`vedo_publisher`, sqlx 0.7, `001_publisher_store.sql`).
`ensure-dbs.sh` создаёт все БД и перезапускает владельца при отсутствии таблиц;
при незаданном URL остаётся in-memory fallback. Регрессия:
`tests/e2e/specs/m7/persistence.spec.ts` — создаёт issue/star, saved query,
agent policy, release/deployment и MCP audit, перезапускает
`social-service`, `publisher-service`, `api-gateway`, `mcp-server` и проверяет
сохранность (1 passed, 19.4s); `go test ./...` social/mcp, `cargo test -p
publisher-service`, gateway integration persistence tests — PASS.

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

### Актуализация (2026-12-29)

`GET /projects/:id/repository/validation/checks` и
`POST .../validation/checks/rerun` по-прежнему возвращают
`{"success":true,"data":{"items":[]},"metadata":{"total":0}}`. Страница
Validation больше не показывает вкладку/список проверок — в UI остался только
отчёт; при этом страница одновременно выводит «Последняя валидация:
26.12.2026, 20:10» и пустое состояние «Валидация ещё не запускалась»
(см. KI-108).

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

### Актуализация (2026-12-29)

`GET /metrics/ontologies/:id` теперь возвращает живые счётчики
(`class_count:4, property_count:6, individual_count:4, axiom_count:14`), и
Overview/карточки онтологии их показывают. Но `GET /metrics/ontologies` —
заглушка `{"items":[],"total":0}`, а `listAllMetrics()` в
`api/metrics.ts` ожидает массив (`Array.isArray(data)`), поэтому лендинг
`/metrics` всегда пишет «Пока нет онтологий с метриками.».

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

### Решение KI-048 (2026-12-25)

Комментарии канонизируются на `ontology_id` парного онтологии проекта:
gateway `CommentHandler` резолвит project/ontology alias через
`ProjectOntologyResolver`, `commenting-service` фильтрует count по canonical id,
`deploy/seeds/dev/cleanup-comment-aliases.sql` (вызывается из `ensure-dbs.sh`)
идемпотентно переносит и дедуплицирует legacy-строки. Повторный `make seed-test`
логирует `comments.count total=11 expected=11 outcome=ok`; unit/Playwright тесты
(`handlers_canonical_test.go`, `comment_handler_test.go`,
`comments-dedupe.spec.ts`) покрывают project/ontology parity.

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

### Решение KI-049 (2026-12-25)

Author ontology links перенесены в `social-service` таблицу `author_ontologies`
(`migrations/002_author_ontologies.sql`), заполняются `deploy/seeds/dev/seed.mjs`
реальными project/ontology UUID (7 связей для alice/bob/user-123, лог
`author_ontologies seeded links=7`); `AuthorProfilePage` рендерит RouterLink на
реальный проект; `publish-browse-ui/src/data/demos.ts` остаётся статичным
демо-лендингом с документированным решением; `handlers_test.go` больше не
ссылается на `demo-product`.

## KI-050

### Суть проблемы

`GET /api/v1/projects/e5717df6-2b82-414e-8708-1bf41c27e01a`
возвращает `200` с `data.name = "Organization"`, но Workspace показывает
сырой UUID `e5717df6-2b82-414e-8708-1bf41c27e01a` в хлебных крошках и в
заголовке тулбара, а Overview — в крошках и H1. На Releases, Validation,
Issues и Agent для того же проекта отображается «Organization». В тулбаре
Workspace UUID и подчёркнутая ссылка «Обзор» идут вплотную без разделителя.

### Влияние

Пользователь не видит, с каким проектом работает, в основном экране
редактирования и в обзоре; технический идентификатор занимает место
человекочитаемого имени.

### Условия проявления

`/project/<id>/workspace` и `/project/<id>/overview` при 1365×768, светлая и
тёмная темы (наблюдалось 2026-12-25).

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`ontologyName = projectName || ontologyId`),
[useVersionContext.ts](../apps/services/frontend/src/composables/useVersionContext.ts)
(`loadFromRest` читает `source.name` без разворота обёртки `{data: ...}`),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue),
[OntologyToolbar.vue](../apps/services/frontend/src/components/organisms/OntologyToolbar.vue),
[api/ontology.ts](../apps/services/frontend/src/api/ontology.ts)
(`getOntologyOverview`), для сравнения
[api/org.ts](../apps/services/frontend/src/api/org.ts) (`getProject`
разворачивает `data?.data`).

## KI-051

### Суть проблемы

Хлебные крошки проектных страниц построены по разной иерархии. На Members
путь `Рабочее пространство › Organization › Участники` — отсутствует уровень
«Проекты». На Merge requests путь `Рабочее пространство › Запросы на
слияние` — отсутствуют и «Проекты», и имя проекта. На Releases, Validation,
Issues и Agent путь имеет вид
`Рабочее пространство › Проекты › Organization › …`.

### Влияние

Единая навигационная иерархия нарушена; со страницы Merge requests нельзя
вернуться в контекст проекта через крошки.

### Условия проявления

`/project/:id/members` и `/project/:id/merge_requests` при 1365×768.

### Связанные артефакты

[MembersPage.vue](../apps/services/frontend/src/pages/MembersPage.vue)
(массив `breadcrumbs`),
[MergeRequestsPage.vue](../apps/services/frontend/src/pages/MergeRequestsPage.vue)
(массив `breadcrumbs`), компоненты `PageHeader` / `Breadcrumbs`.

## KI-052

### Суть проблемы

Семантический токен `--surface-primary` равен `--primary`
(`#2F4AD0` в светлой теме, `#3F5BE0` в тёмной), но используется как фон
тулбара, статусной строки и узлов графа
(`.graph-viz__toolbar`, `.graph-viz__status`,
`.graph-viz__flow-node`). Текст при этом берётся из `--text-primary`,
`--text-secondary` и `--text-muted`:

- светлая тема: текст кнопок и узлов `#0B0E14` на `#2F4AD0` — 2.77:1;
  подписи «Глубина:», «Тип:» (`#4A5464`) — 1.10:1; статус (`#5B6478`) —
  1.18:1;
- тёмная тема: подписи `#9AA3B5` на `#3F5BE0` — 2.19:1, статус
  `#8B94A7` — 1.82:1.

Узлы графа в светлой теме выглядят синими с тёмными подписями, тулбар и
статусная строка — как сплошной синий блок.

### Влияние

Параметры графа («Глубина:», «Тип:»), счётчики «3 / 3 узлов», «0 / 0
связей» и подписи узлов читаются с трудом; граф визуально выглядит
сломанным в обеих темах.

### Условия проявления

Вкладки «Граф TBox» и «Граф ABox» на `/project/:id/workspace` при 1365×768
и 375×812, светлая и тёмная темы.

### Связанные артефакты

[GraphVisualization.vue](../apps/services/frontend/src/components/organisms/GraphVisualization.vue)
(`.graph-viz__toolbar`, `.graph-viz__status`, `.graph-viz__flow-node`),
[tokens.css](../apps/services/frontend/src/styles/tokens.css)
(`--surface-primary: var(--primary)`), `design/tokens.json`
(`semantic.*.surface-primary`); тот же токен используют
`CollapsedGroupSidebar.vue`, `MetricsDashboard.vue`, `SequencePreview.vue`,
`RepositoryGraph.vue`.

## KI-053

### Суть проблемы

В светлой теме активная вкладка вида (`.nav-switcher__btn--active`)
нормально рисует белый текст `#FFFFFF` на `#2F4AD0`, но при наведении
курсора цвет становится `#0B0E14` на том же фоне — контраст 2.77:1.
Селектор `.nav-switcher__btn:hover` (специфичность 0,2,0) переопределяет
`.nav-switcher__btn--active` (0,1,0).

### Влияние

Наведение курсора на активную вкладку «Иерархия классов», «Граф TBox» или
«Граф ABox» делает её подпись почти нечитаемой; визуально вкладка
«мигает» при взаимодействии.

### Условия проявления

Светлая тема, `/project/:id/workspace`, наведение на активную вкладку вида.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.nav-switcher__btn:hover`, `.nav-switcher__btn--active`).

## KI-054

### Суть проблемы

В тулбаре и контролах графа:

- кнопка «Таблица» (`.graph-viz__tool--table`) имеет размер 32×32 при
  `scrollWidth` 43 и `clientWidth` 30: текст выходит за границы кнопки и
  сливается с соседним select «Dagre»; на синем фоне рамка кнопки
  почти неразличима;
- в верхнем тулбаре кнопки зума нарисованы текстовыми глифами `+`, `−`,
  `⊡`, а в правом нижнем углу Vue Flow `Controls` дублирует зум и
  показывает кнопку `vue-flow__controls-interactive` (замок): в `Controls`
  передан `:show-lock="false"`, но такого пропа у компонента нет — есть
  `showInteractive` со значением по умолчанию `true`; четыре нижние кнопки
  26×27 не имеют `title` и `aria-label`;
- корневой `.graph-viz` объявляет `role="img"` с `aria-label`, хотя внутри
  находятся интерактивные кнопки, select и таблица.

### Влияние

Кнопка «Таблица» визуально обрезана и не выглядит кнопкой; два набора
контролов зума различаются стилем и иконками; вспомогательные технологии
получают контейнер как изображение и не имеют имён для icon-only кнопок.

### Условия проявления

Вкладки «Граф TBox» и «Граф ABox» на `/project/:id/workspace`, 1365×768 и
375×812, светлая и тёмная темы.

### Связанные артефакты

[GraphVisualization.vue](../apps/services/frontend/src/components/organisms/GraphVisualization.vue)
(разметка тулбара, `role="img"`, `Controls`, `.graph-viz__tool`),
`design/component-states.md` (правила иконок и целей).

## KI-055

### Суть проблемы

У выбранного класса правая панель свойств создаёт вложенную прокрутку и
обрезает содержимое. Внешний `<aside class="property-panel card-side
panel-right">` шириной 340 px и `padding: 12px` содержит дочерний корневой
элемент `PropertyPanel` с тем же классом `.property-panel`; из-за
scoped-CSS внешние стили (включая `width: 340px`, `height: 340px`,
`overflow: auto`, `padding: 12px`) применяются и к внутреннему элементу.
В результате:

- внутренняя панель 340×340 начинается с x=1038 и уходит до x=1378 за
  правый край viewport (1365); её вертикальный скроллбар не виден;
- `scrollWidth` внешней панели — 436 при `clientWidth` 339;
- вкладки «Общее / Свойства / Связи / История» занимают 315×85 и
  переносятся на две строки («История» уходит на вторую);
- контент у правого края обрезается (`overflow-x: hidden`).

### Влияние

Инспектор сущности выглядит обрезанным; прокрутка «застревает» во
внутреннем контейнере с невидимым скроллбаром; вкладки переносятся и
теряют читаемость.

### Условия проявления

Выбранный класс в «Иерархии классов», «Графе TBox» или «Графе ABox» при
1365×768, светлая и тёмная темы.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`<aside class="property-panel …">`, стили `.property-panel`),
[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue)
(корневой `.property-panel`).

## KI-056

### Суть проблемы

В правой панели «Индивиды» тулбар массовых действий не помещается в
ширину панели: `.abox-bulk-toolbar` имеет ширину 315 px, а
`.abox-bulk-toolbar__actions` — 411×41 px (x=1051…1462) без переноса
строк. Кнопки «Изменить выбранные» (100×41), «Экспортировать выбранные»
(132×41) и «Удалить выбранные» (100×41, обрезана правым краем панели)
переносят подписи на две строки; «Снять выбор» (x=1395) полностью
находится за пределами видимой области панели. Тулбар отображается и при
0 выбранных, кнопки в этом состоянии полупрозрачны (`opacity: 0.5`), но
выглядят как обычные белые кнопки.

### Влияние

Кнопки массового редактирования, экспорта, удаления и снятия выбора
частично или полностью недоступны; панель выглядит сломанной при любом
состоянии выбора.

### Условия проявления

`/project/:id/workspace`, правая панель «Индивиды», класс выбран или не
выбран, 1365×768, светлая и тёмная темы.

### Связанные артефакты

[AboxBulkToolbar.vue](../apps/services/frontend/src/components/organisms/AboxBulkToolbar.vue)
(`.abox-bulk-toolbar`, `.abox-bulk-toolbar__actions`, `:disabled`),
[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.property-panel`).

## KI-057

### Суть проблемы

На ширине 1024–1280 px инспектор свойств скрыт без возможности открыть
его. Правило `@media (max-width: 1280px)` задаёт `.property-panel
{ display: none }` и скрывает `.splitter`, а кнопки-триггеры
`.nav-switcher__drawer-btn` («Иерархия классов», «Индивиды») появляются
только в `@media (max-width: 1023px)`. На 1200×768: `aside.property-panel`
— `display: none`, `.splitter` — `display: none`, обе drawer-кнопки —
`display: none`; других видимых переключателей панели нет.

### Влияние

В диапазоне 1024–1280 px нельзя открыть свойства выбранной сущности,
список индивидов и AI-подсказки — редактор теряет значимую часть
функциональности.

### Условия проявления

Viewport 1200×768 (и любая ширина 1024–1280 px), `/project/:id/workspace`,
вкладки «Иерархия классов», «Граф TBox», «Граф ABox».

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`@media (max-width: 1280px)`, `@media (max-width: 1023px)`,
`.property-panel`, `.nav-switcher__drawer-btn`).

## KI-058

### Суть проблемы

На 375×812 в Workspace:

- в переключателе вида две соседние строки содержат одинаковую подпись
  «Иерархия классов»: вкладка 143×32 и drawer-кнопка 127×32; рядом с ней
  drawer-кнопка «Индивиды» 79×32;
- тулбар графа занимает 113 px по высоте (две строки) на 375 px;
  кнопка «Таблица» остаётся 32×32 при `scrollWidth` 43, подписи
  «Глубина:»/«Тип:» и статус «3 / 3 узлов · 0 / 0 связей» не читаются
  на синем фоне;
- блок `vue-flow__controls` 26×108 расположен в [333, 662] и нижним краем
  попадает на статусную строку графа (y=741…768);
- тулбар онтологии переносится на четыре строки.

### Влияние

На мобильной ширине неясно, какая из двух одинаково подписанных кнопок
открывает дерево классов, а какая меняет вид; управление графом занимает
треть экрана и перекрывает статус.

### Условия проявления

Viewport 375×812, `/project/:id/workspace`, вкладка «Граф TBox» (аналогично
для «Граф ABox»), светлая и тёмная темы.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.nav-switcher__drawer-btn`, адаптивные media-запросы),
[GraphVisualization.vue](../apps/services/frontend/src/components/organisms/GraphVisualization.vue)
(`.graph-viz__toolbar`, `Controls`).

## KI-059

### Суть проблемы

В диалогах создания сущностей видимые подписи текстовых полей не связаны
с полями программно:

- `CreateClassDialog`: «IRI класса», «rdfs:label *», «rdfs:comment» —
  `<label>` без `for`, у `<input>`/`<textarea>` нет `id`, `aria-label` и
  `labels` пуст; связан только select «Подкласс» (`for="select-подкласс"`);
- `CreatePropertyDialog`: «Название свойства», «Домен», «Диапазон» —
  у трёх текстовых полей `labels: []`; связан только select «Тип
  свойства»;
- `CreateIndividualDialog`: «Имя индивида» — поле без связи; связан только
  select «Класс».

### Влияние

Screen reader не озвучивает назначение полей «Название свойства», «Домен»,
«Диапазон», «rdfs:label» и «Имя индивида»; ошибки валидации и подсказки не
привязаны к полям.

### Условия проявления

Кнопка «Создать» в тулбаре Workspace → «Класс» / «Свойство» / «Индивид».

### Связанные артефакты

[CreateClassDialog.vue](../apps/services/frontend/src/components/ontology/CreateClassDialog.vue),
[CreatePropertyDialog.vue](../apps/services/frontend/src/components/ontology/CreatePropertyDialog.vue),
[CreateIndividualDialog.vue](../apps/services/frontend/src/components/ontology/CreateIndividualDialog.vue)
(`<label class="ff-label">`, `.form-field`).

## KI-060

### Суть проблемы

Во вкладке «История» инспектора свойств отображается вложенный
`EntityHistoryPanel` со своим заголовком `Employee`, собственными
вкладками «История / Авторство» и кнопками «Копировать IRI / Копировать
ссылку», хотя снаружи уже есть заголовок `Employee` и вкладка «История».
В результате подряд видны два заголовка `Employee` и две вкладки
«История»; внешние вкладки при этом перенесены на две строки.

### Влияние

Пользователь видит две вложенные группы вкладок с одинаковыми названиями и
повторяющийся заголовок; непонятно, какая из вкладок «История» активна и
как переключаться между историей и авторством.

### Условия проявления

Выбран класс в Workspace, открыта вкладка «История» инспектора, 1365×768.

### Связанные артефакты

[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue)
(вкладка `history`),
[EntityHistoryPanel.vue](../apps/services/frontend/src/components/organisms/EntityHistoryPanel.vue)
(`entity-history__header`, `entity-history__tabs`).

## KI-061

### Суть проблемы

`GET /api/v1/projects/:id/repository/entities/:entityId/history` и
`/blame` возвращают `404` с телом
`{"error":{"code":"GATEWAY-NOT-FOUND","message":"The requested API endpoint does not exist."}}`
(проверено для project id и ontology id). Панель `EntityHistoryPanel`
выводит это английское сообщение в красном `role="alert"` без локализации
и без кнопки повтора.

### Влияние

Вкладки «История» и «Авторство» сущности не работают ни для одного класса;
сырой английский текст ошибки шлюза попадает в русскоязычный интерфейс.

### Условия проявления

Workspace → выбрать класс → инспектор → «История» (внешняя вкладка) и
«История»/«Авторство» (внутренние вкладки).

### Связанные артефакты

[api/versioning.ts](../apps/services/frontend/src/api/versioning.ts)
(`getEntityHistory`, `getEntityBlame`),
[EntityHistoryPanel.vue](../apps/services/frontend/src/components/organisms/EntityHistoryPanel.vue)
(`error`), `apps/services/api-gateway/routes.go`,
[versioning-service](../apps/services/versioning-service).

## KI-062

### Суть проблемы

Выпадающий список ревизий в тулбаре Workspace для веток показывает
«feature/department-head ветка» и «main ветка», а для коммитов — сырые
UUID (`c3135eef-9530-4ed3-9369-6b16829408a0`, `7f787fad-…` и т. д.) с
подписью «коммит», без сообщения, автора и даты. Список имеет высоту
260 px при `scrollHeight` 748. Кнопка-триггер подписана «Ревизия main
ветка» (значение и тип без разделителя).

### Влияние

Выбрать нужный коммит среди десятков UUID невозможно: пользователь не
видит ни сообщения, ни автора, ни даты; подписи «ветка»/«коммит» в
нижнем регистре читаются как часть имени.

### Условия проявления

Кнопка «Ревизия» в тулбаре Workspace, 1365×768, светлая и тёмная темы.

### Связанные артефакты

[RevisionContextSwitcher.vue](../apps/services/frontend/src/components/organisms/RevisionContextSwitcher.vue)
(`revision-context__trigger`, `revision-context__option`),
[useVersionContext.ts](../apps/services/frontend/src/composables/useVersionContext.ts)
(`switcherRefs`, `recentCommits`), локализация `ref_type_*`.

## KI-063

### Суть проблемы

Даты, статусы и типы отображаются в сыром или англоязычном виде и в
разных форматах:

- Issues: `open · alice · 2026-12-25T04:17:56Z`;
- Agent: `branches/ontology-bot/review-assistant · active ·
  2026-12-25T04:17:56Z`;
- Releases: `—25 дек. 2026 г., 07:17` — при отсутствии автора тире
  склеивается с датой без разделителя; формат даты отличается от
  Versioning (`24.12.2026`) и ISO на других страницах;
- Overview: `passed · 25.12.2026`, статус MR `closed`, роль `Owner`;
  на странице Members та же роль выводится как «Владелец»;
- Workspace: тип сущности выводится как `class` (бейдж «class», «Тип
  class», таблица графа «Тип: class»);
- Dashboard: типы карточек внимания выводятся сырыми ключами
  `review_requested`, `mention`, `returned`, `failed_validation`,
  `waiting_for_me`;
- Merge requests: статус в строке списка — `opened`, в проверках MR —
  `passed` и «Validation passed»;
- Commissions: после запроса выплаты строка показывает `pending`, тост —
  «Выплата запрошена (requested).»;
- Профиль автора: после поддержки — «Спонсорство создано (pending).».

Дополнительно в Overview выводится техническая формулировка «Метрики
недоступны на текущем бэкенде.».

### Влияние

Русскоязычный интерфейс содержит английские статусы, ISO-время и
несогласованные форматы дат; строки выглядят как утечка сырых данных и
затрудняют чтение.

### Условия проявления

Страницы Issues, Agent, Releases, Overview, Versioning, Workspace
(`/project/:id/*`), Dashboard, Merge requests, Commissions, профиль
автора, 1365×768.

### Связанные артефакты

[IssuesPage.vue](../apps/services/frontend/src/pages/IssuesPage.vue),
[AgentSandboxPage.vue](../apps/services/frontend/src/pages/AgentSandboxPage.vue),
[ReleaseList.vue](../apps/services/frontend/src/components/organisms/ReleaseList.vue)
(`release-item__meta`, условие разделителя),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue),
[DashboardPage.vue](../apps/services/frontend/src/pages/DashboardPage.vue),
[MergeRequestsPage.vue](../apps/services/frontend/src/pages/MergeRequestsPage.vue),
[MergeRequestDetailPage.vue](../apps/services/frontend/src/pages/MergeRequestDetailPage.vue),
[CommissionsPage.vue](../apps/services/frontend/src/pages/CommissionsPage.vue),
[AuthorProfilePage.vue](../apps/services/frontend/src/pages/AuthorProfilePage.vue),
[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue),
`apps/services/frontend/src/locales/ru.json`.

## KI-064

### Суть проблемы

Сводка Overview противоречит страницам того же проекта (Organization,
2026-12-25):

- Overview: «3 / 4 выполнено», «Создайте первый класс — ожидает», хотя в
  Workspace есть три класса (Employee, Organization, Position);
- Overview: «Запустите валидацию — выполнено» и «Последняя валидация —
  passed · 25.12.2026», а Validation показывает «Последняя валидация:
  Никогда» и «Валидация ещё не запускалась»;
- Overview: «Проверьте запрос на слияние — выполнено» и «Последние запросы
  на слияние: !1 Add DepartmentHead class closed», а Merge requests
  показывает «Открытые 0», «Слитые 0», «Закрытые 0» и «Нет запросов на
  слияние по этому фильтру» во всех секциях;
- счётчики Overview «Классы / Свойства / Индивиды / Аксиомы» равны «—»
  из-за недоступности метрик (см. KI-046).

### Влияние

Пользователь получает взаимоисключающие статусы на соседних экранах;
онбординг не засчитывает уже созданные классы, а сводка обещает
валидацию и MR, которых нет на профильных страницах.

### Условия проявления

`/project/:id/overview`, `/project/:id/validation`,
`/project/:id/merge_requests` для одного проекта.

### Связанные артефакты

[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue)
(`validationHistory`, `mergeRequests`, `metrics`),
[ValidationPage.vue](../apps/services/frontend/src/pages/ValidationPage.vue),
[MergeRequestsPage.vue](../apps/services/frontend/src/pages/MergeRequestsPage.vue),
[api/ontology.ts](../apps/services/frontend/src/api/ontology.ts),
`apps/services/frontend/src/api/validation.ts`,
`apps/services/frontend/src/api/merge-requests.ts`, KI-046.

## KI-065

### Суть проблемы

Боковая навигация теряет читаемость и активное состояние:

- пункт «Запросы на слияние» в глобальной секции переносится на две строки
  («Запросы на / слияние») при ширине сайдбара 240 px;
- проектные пункты (Обзор, Рабочее пространство, Релизы, Запросы,
  Участники, Валидация, Проблемы, Агент, Версионирование, Запросы на
  слияние) не отделены заголовком или разделителем от глобальной
  навигации; название «Запросы на слияние» встречается дважды — глобально
  (с бейджем 2) и в проектной секции;
- на `/project/:id/versioning/commits` и `/project/:id/merge_requests`
  активный проектный пункт («Версионирование», «Запросы на слияние»)
  находится ниже видимой области, сайдбар не прокручивается к нему; в
  видимой части активного пункта нет.

### Влияние

Пользователь не видит, какой раздел активен, и путает глобальные и
проектные пункты с одинаковыми названиями.

### Условия проявления

1365×768, проектные страницы `/project/:id/*`, особенно Versioning и
Merge requests.

### Связанные артефакты

[WorkspaceSidebar.vue](../apps/services/frontend/src/components/layout/WorkspaceSidebar.vue),
[AppShell.vue](../apps/services/frontend/src/layouts/AppShell.vue),
локализация пунктов навигации.

## KI-066

### Суть проблемы

Во вкладке «Иерархия классов» центральная область `.graph-panel` размером
489×570 почти пуста: при выбранном классе Employee единственный элемент
— карточка `.detail-panel` 200×55 в точке [804, 248] (абсолютное
позиционирование `top: 50px; right: 12px`) только с названием класса.
Та же карточка дублирует заголовок правого инспектора. В пустом состоянии
подсказка «Выберите класс, чтобы увидеть его детали.» занимает полосу
488×50 у верхней границы панели, а не центрируется в свободной области.

### Влияние

Самая широкая область экрана не используется; карточка выглядит случайно
прижатой к правому краю и не сообщает пользователю ничего, чего нет в
инспекторе.

### Условия проявления

`/project/:id/workspace`, вкладка «Иерархия классов», 1365×768, класс
выбран и не выбран.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.graph-panel`, `.detail-panel`, `.graph-empty`).

## KI-067

### Суть проблемы

Часть интерактивных элементов меньше минимальной цели 24×24 px:

- чекбокс строки индивида в правой панели — 12×12 px (в точке [1050, 477]);
  строка и подпись рядом с ним не кликабельны;
- ссылки карточек Overview «Открыть валидацию», «Открыть историю коммитов»,
  «Открыть запросы на слияние», «Управлять участниками» — 491×18 px;
- ссылка Releases «Открыть публичный снимок» — 166×18 px;
- чекбоксы «Показать остановленные» на Deployments — 12×12 px в шапке и
  14×14 px в содержимом.

### Влияние

По чекбоксам и ссылкам трудно попасть, особенно на сенсорных устройствах;
нарушается требование к минимальному размеру цели.

### Условия проявления

Workspace → «Индивиды» (выбран класс), Overview, Releases, Deployments,
1365×768.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.indiv-row input`),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue)
(`.overview-card__link`),
[ReleaseList.vue](../apps/services/frontend/src/components/organisms/ReleaseList.vue)
(`.release-item__link`),
[DeploymentsPage.vue](../apps/services/frontend/src/pages/DeploymentsPage.vue)
(чекбоксы «Показать остановленные»).

## KI-068

### Суть проблемы

На странице Validation в пустом состоянии отображаются две одинаковые
основные кнопки «Запустить валидацию»: одна в правом верхнем углу
заголовка, другая — по центру карточки пустого состояния. Подписи и
стиль (primary) совпадают; пояснения, чем они отличаются, нет.

### Влияние

Дублируется главное действие экрана, рассеивается фокус; на узких экранах
обе кнопки конкурируют за место в шапке.

### Условия проявления

`/project/:id/validation` при отсутствии запусков валидации, 1365×768.

### Связанные артефакты

[ValidationPage.vue](../apps/services/frontend/src/pages/ValidationPage.vue)
(действие в `PageHeader` и в пустом состоянии).

### Решение KI-050–KI-068 (2026-12-25)

- KI-050/051: `getOntologyOverview`/`useVersionContext` разворачивают `{data}` и
  отдают имя проекта; breadcrumbs Members/MR включают «Проекты» и контекст
  проекта (`ProjectMetadataEnvelope.spec.ts`).
- KI-052–060, 065–067: контраст и тулбар графа, hover активной вкладки,
  PropertyPanel без вложенного скролла, wrap ABox bulk toolbar, инспектор на
  1024–1280, мобильный drawer, связанные подписи в Create*-диалогах, единый
  заголовок History, секции/скролл сайдбара, центрированная иерархия, цели
  ≥24px; тесты `GraphVisualizationAccessibility`, `CreateDialogLabels`,
  `SidebarNavigation`, `PropertyPanel`, `WorkspaceResponsive`, `EntityHistoryPanel`.
- KI-061: добавлены gateway-маршруты и versioning-service handlers
  `entity history/blame` (`entity_history_handler.rs`, `commit_repo.rs`),
  OpenAPI/INDEX синхронизированы (drift 0), панель показывает локализованную
  ошибку + Retry.
- KI-062–064, 068: `utils/presentation.ts` локализует даты/статусы/типы,
  RevisionContextSwitcher показывает message/author/date, Overview согласован с
  Validation/MR, дублирующий CTA Validation удалён.
- Проверки: `pnpm typecheck` pass, `pnpm design:validate` pass, `vitest run`
  497 passed (67 todo), `cargo test --lib` 92 passed, `go test ./...` gateway
  pass, OpenAPI drift 0 проблем, E2E `ui-known-issues.spec.ts` добавлен.

## KI-069

### Суть проблемы

Диалоги создания сущностей Workspace отправляют не тот JSON, который
ожидает ontology-service, поэтому создание класса, свойства и индивида
через GUI всегда завершается `422`:

- класс: клиент шлёт `{label, parentId, description, annotations}`, сервер
  отвечает `missing field id`; ожидаются `{id, label, comment, parents}`;
- свойство: клиент шлёт `{label, propertyType, domain, range, description}`,
  сервер отвечает `missing field id`; ожидаются
  `{id, label, comment, property_type, domains, ranges, ...}`;
- индивид: клиент шлёт `{label, classId, propertyValues}`, сервер отвечает
  `missing field class_id`; ожидаются `{label, class_id, literal_values,
  reference_values}`.

Диалог остаётся открытым, введённые значения сохраняются, но сообщение
об ошибке не показывается (см. KI-070).

### Влияние

Создание классов, свойств и индивидов из GUI невозможно ни для одного
проекта; US-editor.classes.create-parents, US-editor.properties.create-*,
US-abox.individuals.create и a11y-сценарии создания не выполняются.

### Условия проявления

`/project/:id/workspace` → «Создать» → «Класс» / «Свойство» / «Индивид» →
заполнить поля → «Создать», 1365×768. Подтверждено запросами
`POST /api/v1/ontologies/d48eb845-.../classes` (`missing field id`),
`/properties` (`missing field id`), `/individuals` (`missing field class_id`).

### Связанные артефакты

[api/ontology.ts](../apps/services/frontend/src/api/ontology.ts)
(`createClass`, `createProperty`, `createIndividual`),
[CreateClassDialog.vue](../apps/services/frontend/src/components/ontology/CreateClassDialog.vue),
[CreatePropertyDialog.vue](../apps/services/frontend/src/components/ontology/CreatePropertyDialog.vue),
[CreateIndividualDialog.vue](../apps/services/frontend/src/components/ontology/CreateIndividualDialog.vue),
[classes.rs](../apps/services/ontology-service/src/classes.rs),
[properties.rs](../apps/services/ontology-service/src/properties.rs),
[individuals.rs](../apps/services/ontology-service/src/individuals.rs).

## KI-070

### Суть проблемы

Ошибки, зарегистрированные через `useErrorPresentation().addError`,
никуда не выводятся: стор `errors/isVisible` формируется в composable, но
ни один компонент приложения не читает `activeErrors`, `hasErrors` или
`isVisible` и не рендерит их. `addError` пишет только `console.error`.

### Влияние

Сбои создания сущностей (KI-069), публикации, сохранения черновика,
SPARQL, SHACL и AI-подсказок выглядят как «кнопка ничего не делает»:
пользователь не видит ни кода, ни текста ошибки.

### Условия проявления

Любой путь, вызывающий `addError`: диалоги создания/публикации,
SPARQLPage, ShaclPage, AiSuggestionPanel; 1365×768.

### Связанные артефакты

[useErrorPresentation.ts](../apps/services/frontend/src/composables/useErrorPresentation.ts),
вызовы `addError` в
[CreateClassDialog.vue](../apps/services/frontend/src/components/ontology/CreateClassDialog.vue),
[CreatePropertyDialog.vue](../apps/services/frontend/src/components/ontology/CreatePropertyDialog.vue),
[CreateIndividualDialog.vue](../apps/services/frontend/src/components/ontology/CreateIndividualDialog.vue),
[PublishSnapshotDialog.vue](../apps/services/frontend/src/components/ontology/PublishSnapshotDialog.vue),
[SPARQLPage.vue](../apps/services/frontend/src/pages/SPARQLPage.vue),
[ShaclPage.vue](../apps/services/frontend/src/pages/ShaclPage.vue),
[AiSuggestionPanel.vue](../apps/services/frontend/src/components/ontology/AiSuggestionPanel.vue).

## KI-071

### Суть проблемы

`useDraftState().saveDraft()` вызывает `PUT /api/v1/ontologies/{id}/draft`
с `Idempotency-Key`, но маршрут отсутствует: gateway отвечает `404`
(`GATEWAY-NOT-FOUND`). Функция глотает ошибку и возвращает `false`, кнопка
«Сохранить» визуально перестаёт работать без сообщения.

### Влияние

Черновик изменений Workspace (создание, DnD, AI-подсказки) не сохраняется;
после перезагрузки отслеживаемые изменения теряются, пользователь не
понимает, почему сохранение не произошло.

### Условия проявления

Появление любого `trackChange` в Workspace → «Сохранить» → запрос
`PUT /api/v1/ontologies/d48eb845-.../draft` возвращает `404`.

### Связанные артефакты

[useDraftState.ts](../apps/services/frontend/src/composables/useDraftState.ts)
(`saveDraft`),
[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`handleSave`), `apps/services/api-gateway/routes.go`.

## KI-072

### Суть проблемы

В GUI Workspace отсутствуют действия редактирования и удаления классов и
свойств, а также изменения значений свойств существующего индивида:

- инспектор `PropertyPanel` только отображает вкладки «Общее / Свойства /
  Связи / История» в режиме чтения;
- в `api/ontology.ts` нет методов `updateClass`/`deleteClass`,
  `updateProperty`/`deleteProperty`, `updateIndividual`/`deleteIndividual`;
- у индивида доступны только массовые «Изменить выбранные» (имя/комментарий)
  и «Удалить выбранные»; значения свойств выбранного индивида
  отображаются в `.abox-detail`, но не редактируются.

### Влияние

US-editor.classes.edit, US-editor.classes.delete,
US-editor.properties.edit-delete, US-abox.individuals.edit-property-values
не имеют точки входа в UI; редактор онтологии фактически доступен только
на чтение, кроме массовых операций над индивидами.

### Условия проявления

`/project/:id/workspace`, выбор класса/свойства/индивида, 1365×768.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`abox-detail`, bulk-действия),
[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue),
[api/ontology.ts](../apps/services/frontend/src/api/ontology.ts),
[api/abox.ts](../apps/services/frontend/src/api/abox.ts).

## KI-073

### Суть проблемы

Событие `move-class` из `ClassTree` обрабатывается `onClassTreeMove` только
логированием и локальным `draftState.trackChange('move:class', null,
sourceId)`; комментарий в коде прямо указывает, что полноценный
reparenting через backend «out of scope». Иерархия после перезагрузки
возвращается к прежней.

### Влияние

US-editor.classes.hierarchy-drag-drop не работает: перемещение класса не
меняет онтологию, не проверяет циклы и наследуемые свойства.

### Условия проявления

`/project/:id/workspace`, вкладка «Иерархия классов», перетаскивание класса
(например, в demo-проекте Organization), 1365×768.

### Связанные артефакты

[ClassTree.vue](../apps/services/frontend/src/components/organisms/ClassTree.vue),
[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`onClassTreeMove`).

## KI-074

### Суть проблемы

В `CreateClassDialog` список «Подкласс» жёстко задан двумя опциями:
`— Нет (класс верхнего уровня) —` и `owl:Thing`. Существующие классы
онтологии в списке отсутствуют, выбрать их родителем невозможно.

### Влияние

US-editor.classes.create-parents не выполняется: нельзя создать класс с
родителем из онтологии, иерархия строится только от `owl:Thing`.

### Условия проявления

Workspace → «Создать» → «Класс» → раскрыть select «Подкласс» при любом
проекте, 1365×768.

### Связанные артефакты

[CreateClassDialog.vue](../apps/services/frontend/src/components/ontology/CreateClassDialog.vue)
(`parentClass`, `:options`).

### Решение KI-074 (2026-12-26)

`CreateClassDialog` получает `availableClasses` из `OntologyWorkspace`
(`flatClasses`) и показывает мультивыбор родителей: `owl:Thing` плюс все
классы текущей онтологии. REST-клиент `createClass` приведён к контракту
`POST /ontologies/:id/classes` (`id`, `label`, `comment`, `parents`), а
`ontology-lifecycle.spec.ts` проверяет создание класса `Cat` с родителями
`Animal` и `Pet`; unit-тест `CreateClassDialog.spec.ts` проверяет отправку
массива `parents`.

## KI-075

### Суть проблемы

`POST /api/v1/sparql` не применяет `ontologyId`: для project id
`d48eb845-...`, ontology id `af38fb82-...` и
`e5717df6-...` с запросом `SELECT ?s ?p ?o WHERE { ?s ?p ?o } LIMIT 500`
возвращается один и тот же набор из всех 12 ontology_id (Event, Process,
Product, Organization и т. д.).

### Влияние

Запрос к онтологии одного проекта раскрывает данные всех проектов и
онтологий окружения; нарушение изоляции данных и US-browse.search.execute-
sparql-query.

### Условия проявления

Любой `POST /api/v1/sparql` с `ontologyId`; проверено 2026-12-25 на dev-
стеке для трёх разных идентификаторов.

### Связанные артефакты

[api/sparql.ts](../apps/services/frontend/src/api/sparql.ts),
apps/services/api-gateway/routes.go,
[ontology-service](../apps/services/ontology-service/src/graphql/mod.rs).

## KI-076

### Суть проблемы

Штатные сценарии SPARQL-страницы возвращают ошибки без полезного
сообщения:

- сохранённый запрос «Class hierarchy» начинается с `PREFIX rdfs: ...`;
  `POST /api/v1/sparql` отвечает `400 GATEWAY-QUERY-READONLY` («Only
  SELECT, ASK, CONSTRUCT, and DESCRIBE...»), хотя запрос — `SELECT`;
- визуальный построитель после выбора класса и свойства генерирует
  `?subject a <Comment> . ?subject <visibility> ?object .` (bare id вместо
  IRI, несколько triple patterns); `POST /api/v1/sparql` отвечает
  `501 ONT-SPARQL-UNSUPPORTED` («supports a single triple pattern per
  WHERE block»);
- UI показывает общее «Проверьте введённые данные.» дважды.

### Влияние

Сохранённые запросы и конструктор не позволяют получить результат;
пользователь не понимает, что именно не так с запросом.

### Условия проявления

`/project/:id/query`: клик по «Class hierarchy» → «Запустить»; выбор
«Класс субъекта» + чип свойства → «Запустить», 1365×768.

### Связанные артефакты

[SPARQLPage.vue](../apps/services/frontend/src/pages/SPARQLPage.vue),
[SparqlBuilder.vue](../apps/services/frontend/src/components/organisms/SparqlBuilder.vue),
[api/sparql.ts](../apps/services/frontend/src/api/sparql.ts),
обработчик `/sparql` в apps/services/api-gateway.

### Актуализация (2026-12-29)

- Сохранённый запрос «Organizations with departments» — это Cypher
  (`MATCH (o:Organization)-[:hasDepartment]->(d:Department) ...`), отправляется
  в `POST /api/v1/sparql` и получает `400 GATEWAY-QUERY-READONLY` с сообщением
  «Разрешены только SPARQL-запросы на чтение».
- Визуальный построитель (класс `Employee` + свойство `employee name`)
  генерирует `SELECT ?subject ?object WHERE { ?subject a <Employee> .
  ?subject <employeeName> ?object . }` (bare id и два паттерна) →
  `501 ONT-SPARQL-UNSUPPORTED`, UI показывает «Функция пока недоступна.».
- Обычный `SELECT` возвращает `200`, но результаты не отображаются
  (см. KI-106).

### Статус: fixed (2026-12-30)

Прокси-валидация шлюза учитывает PREFIX/prologue и несколько triple patterns;
SPARQL-транслятор ontology-service поддерживает BGP, `rdf:type`,
`rdfs:subClassOf`, свойства-значения и FILTER. Нормализованный ответ
`{results, triple_count, execution_time_ms}` отображается в `QueryResultView`.
Evidence: `services/query_service_test.go`, `handlers/query_handler_test.go`,
`ontology-service` query handler tests, `query-result.spec.ts`,
`SPARQLPage.spec.ts`, `sparql-builder-results.spec.ts`.

## KI-077

### Суть проблемы

Форк демо-проекта недоступен по нескольким точкам входа:

- `GET /api/v1/dashboard` отдаёт `demoProjects: []`, поэтому блок
  «Быстрый старт: форкните демо-проект» показывает текст «Выберите одну из
  5 стартовых онтологий», но список карточек пуст;
- даже при наличии данных `ForkQuickStart` рендерит карточки как
  `<article>` без ссылки/кнопки;
- диалог «Форкнуть демо-проект» на `/dashboard/projects` запрашивает
  `GET /api/v1/groups/vedo-demos/projects` и получает `404`, показывая
  «Не удалось загрузить демо-проекты»; маршрут по id группы также 404.

### Влияние

US-projects.lifecycle.fork и стартовый сценарий лендинга не выполнить:
пользователь не может форкнуть ни один демо-проект из UI.

### Условия проявления

`/dashboard/home` (блок быстрого старта) и
`/dashboard/projects` → «Форкнуть демо-проект», 1365×768.

### Связанные артефакты

[api/fork.ts](../apps/services/frontend/src/api/fork.ts),
[ForkQuickStart.vue](../apps/services/frontend/src/components/dashboard/ForkQuickStart.vue),
[DashboardPage.vue](../apps/services/frontend/src/pages/DashboardPage.vue),
`apps/services/api-gateway/handlers/org_handler.go`.

## KI-078

### Суть проблемы

Палитра команд не фильтрует результаты по введённому запросу. При вводе
`zzzz`, `event` и `валидация` отображается один и тот же список из 9
элементов (6 проектов и 3 группы); при пустом запросе показываются
команды. Страница `/search?q=event` автоматически открывает ту же палитру,
а подложка предлагает «Нажмите Ctrl+K или /, чтобы открыть палитру
команд».

### Влияние

Полнотекстовый поиск и клавиатурный поиск (US-browse.search.fulltext,
US-a11y.search.fulltext-keyboard) не работают; найти сущность по имени
невозможно.

### Условия проявления

`Ctrl+K` на любой странице или `/search?q=event`; ввод запроса в
`.command-palette__input`, 1365×768.

### Связанные артефакты

[CommandPalette.vue](../apps/services/frontend/src/components/organisms/CommandPalette.vue),
[useCommandPalette.ts](../apps/services/frontend/src/composables/useCommandPalette.ts),
[SearchPage.vue](../apps/services/frontend/src/pages/SearchPage.vue).

### Статус: fixed (2026-12-30)

Палитра фильтрует команды и результаты по введённому запросу; `/search`
всегда рендерит inline-форму и результаты без автооткрытия палитры.
Evidence: `CommandPalette.spec.ts`, `SearchFlow.spec.ts`,
`useCommandPalette.ts`, `SearchPage.vue`.

## KI-079

### Суть проблемы

В глобальной палитре команд на страницах без проекта отображаются
проектные команды с подписью «в текущем проекте»: «Новый класс»,
«Запустить валидацию», «Открыть запрос на слияние», «Переключить ветку».
Клик по «Новый класс» на `/dashboard/home` молча переводит на
`/dashboard/projects`; создания класса или объяснения не происходит.

### Влияние

Команды выглядят доступными, но не выполняют заявленное действие и
уводят пользователя на несвязанный раздел.

### Условия проявления

`Ctrl+K` на `/dashboard/home`, выбор «Новый класс», 1365×768.

### Связанные артефакты

[CommandPalette.vue](../apps/services/frontend/src/components/organisms/CommandPalette.vue),
[useCommandPalette.ts](../apps/services/frontend/src/composables/useCommandPalette.ts).

### Статус: fixed (2026-12-30)

Проектные команды доступны только в контексте проекта (`isProjectContext`);
вне проекта палитра показывает объяснение и не предлагает проектные действия.
Evidence: `CommandPalette.spec.ts`, `useCommandPalette.ts`.

## KI-080

### Суть проблемы

Пункты «Входящих» содержат общие deep link вместо целевых объектов:
`review_requested`/`returned` → `/dashboard/merge_requests` (список, не
конкретный MR), `mention` → `/comments` (недоступная без контекста
страница), `failed_validation` → `/dashboard/projects`,
`waiting_for_me` → `/dashboard/deployments`; в API отсутствуют
`projectId`/`mergeRequestIid`. Клик по «Review requested: Add review note
class» открывает `/dashboard/merge_requests`, а не MR !1.

### Влияние

Пользователь не попадает в контекст уведомления, вынужден искать объект
вручную; упоминание ведёт в тупик.

### Условия проявления

`/dashboard/inbox`, клик по любому элементу списка, 1365×768.

### Связанные артефакты

[InboxPage.vue](../apps/services/frontend/src/pages/InboxPage.vue)
(`deepLink`), apps/services/api-gateway/handlers/dev_seed.go,
apps/services/api-gateway/handlers/inbox_handler.go.

### Актуализация (2026-12-29)

В списке «Входящих» появился контекст («VEDO Hub Domain · merge request !11»,
«VEDO Hub Domain · ontology discussion»), но клик по «Review requested: Add
review note class» по-прежнему ведёт на `/dashboard/merge_requests` (общий
список), а не к конкретному MR; MR с `!11` в списке нет (показаны `!1`–`!3`).

## KI-081

### Суть проблемы

Маршрут `/comments` не содержит `:id`, а `CommentsPage` требует
`route.params.id` или `route.query.projectId/ontologyId`. Без параметра
страница показывает «Выберите проект, чтобы просматривать и добавлять
комментарии», но не содержит ни селектора проекта, ни ссылок на проекты;
поле ввода и список скрыты. Ссылка «Комментарии» в сайдбаре всегда ведёт
на эту тупиковую страницу.

### Влияние

US-team.comments.feed/mention/visibility недоступны из навигации;
пользователь не может выбрать проект и увидеть комментарии; deep-link
mention из «Входящих» также ведёт сюда.

### Условия проявления

Клик «Комментарии» в сайдбаре (`/comments`), 1365×768; рабочий только
ручной `/comments?projectId=<id>`.

### Связанные артефакты

[CommentsPage.vue](../apps/services/frontend/src/pages/CommentsPage.vue),
[router/index.ts](../apps/services/frontend/src/router/index.ts),
[WorkspaceSidebar.vue](../apps/services/frontend/src/components/layout/WorkspaceSidebar.vue).

## KI-082

### Суть проблемы

Навигация группы работает с идентификатором группы как с проектом:

- строки групп на `/dashboard/groups` — `div.gp-row` без ссылки/кнопки,
  клик не открывает `/dashboard/groups/:id`;
- на `/dashboard/groups/5c116351-...` сайдбар показывает проектные пункты
  «Обзор», «Рабочее пространство» и т. д. с href
  `/project/5c116351-.../overview`, `/project/5c116351-.../workspace`;
- карточки «Проекты: 5» и «Участники: 1» на детальной странице содержат
  только счётчики без списков и ссылок.

### Влияние

Страница группы недостижима из списка; при прямом открытии любой пункт
проектной навигации ведёт на несуществующий проект и ломает навигацию.

### Условия проявления

`/dashboard/groups` и `/dashboard/groups/:id`, 1365×768.

### Связанные артефакты

[GroupsPage.vue](../apps/services/frontend/src/pages/GroupsPage.vue),
[GroupDetailPage.vue](../apps/services/frontend/src/pages/GroupDetailPage.vue),
[WorkspaceSidebar.vue](../apps/services/frontend/src/components/layout/WorkspaceSidebar.vue),
[AppShell.vue](../apps/services/frontend/src/layouts/AppShell.vue).

## KI-083

### Суть проблемы

Управление участниками не соответствует модели и US-admin.access.assign-role:

- на странице «Участники» нет кнопки/формы добавления участника, хотя
  API `POST /api/v1/projects/:id/members` существует;
- `roleLabel` знает только `Owner` и `Editor`, все остальные роли
  отображаются как «Наблюдатель»: `alice` (`Maintainer`) и `bob`
  (`Developer`) показаны «Наблюдатель»;
- select редактирования роли содержит только Owner/Editor/Viewer и не
  может представить Maintainer/Developer;
- на Overview те же участники показаны как `alice Maintainer` и
  `bob Developer` (сырые английские роли).

### Влияние

Нельзя добавить пользователя и назначить ему роль по US; отображаемые роли
противоречат друг другу на соседних страницах, а изменение роли может
понизить Maintainer/Developer до Viewer.

### Условия проявления

`/project/:id/members` и `/project/:id/overview`, 1365×768.

### Связанные артефакты

[MembersPage.vue](../apps/services/frontend/src/pages/MembersPage.vue)
(`roleLabel`, `:options`),
[api/org.ts](../apps/services/frontend/src/api/org.ts),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue),
`apps/services/api-gateway/routes.go` (`POST /projects/:id/members`).

## KI-084

### Суть проблемы

Страница Versioning → «Ветки» только отображает список:

- строки веток не интерактивны, нет кнопок создания ветки, переключения
  и merge;
- `VersioningPage` вычисляет статус как `isProtected ? 'active' :
  'default'`, а API отдаёт `is_protected=false` для всех веток, включая
  `main`; в результате каждая ветка помечена бейджем `default`, а вкладка
  «Активные» всегда пуста;
- `currentBranch` при отсутствии protected-ветки падает в `'main'`.

### Влияние

US-git.branches.create-switch и US-git.branches.create-merge не
выполняются; список не даёт понять, какая ветка основная и активная.

### Условия проявления

`/project/:id/versioning/branches`, 1365×768; API
`GET /api/v1/projects/:id/repository/branches` показывает `is_protected:
false` у всех пяти веток.

### Связанные артефакты

[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue)
(`branches`, `currentBranch`),
[BranchList.vue](../apps/services/frontend/src/components/organisms/BranchList.vue),
`apps/services/versioning-service`.

### Актуализация (2026-12-29)

Без изменений: у всех веток бейдж `default`, вкладка «Активные» пуста (без
пустого состояния), кнопок создания/переключения/merge нет; у строк есть
только «Удалить».

## KI-085

### Суть проблемы

На странице «Сравнение ревизий» нельзя выбрать базу и цель:
`compareBase`/`compareTarget` читаются только из `route.query.from/to`,
 элементов выбора на странице нет. Поля показывают `База: —`, `Цель: —`,
`Нет изменений для отображения`; кнопка «Поменять» с пустыми значениями
ничего не меняет; список веток не даёт перейти к сравнению.

### Влияние

US-git.commits.compare недоступен из UI; страница пуста для любого проекта,
если не передать query-параметры вручную.

### Условия проявления

`/project/:id/versioning/compare`, 1365×768.

### Связанные артефакты

[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue)
(`compareBase`, `compareTarget`),
[SemanticDiffView.vue](../apps/services/frontend/src/components/organisms/SemanticDiffView.vue).

## KI-086

### Суть проблемы

`GET /api/v1/projects/d48eb845-.../repository/graph` возвращает `404`
с телом `{"error":{"code":"GATEWAY-NOT-FOUND","message":"The requested API
endpoint does not exist."}}`. Страница Versioning → «Граф» показывает
«Не удалось загрузить данные версионирования: Не удалось выполнить
операцию. Повторите попытку.» и кнопку «Повторить».

### Влияние

Граф репозитория недоступен; повтор ничего не меняет, пользователь не
видит деталей ошибки.

### Условия проявления

`/project/:id/versioning/graph`, 1365×768.

### Связанные артефакты

[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue),
[RepositoryGraph.vue](../apps/services/frontend/src/components/organisms/RepositoryGraph.vue),
`apps/services/api-gateway/routes.go`.

## KI-087

### Суть проблемы

В таблице коммитов Versioning в колонке «Автор» виден только круглый
аватар с инициалами (`U`, `BA`, `AR`) без имени; текст имени отсутствует
в ячейке (полное имя есть только в `aria-label` «Аватар user-123»). Кроме
того, у многих строк в колонке «Ветка» стоит `—`.

### Влияние

Пользователю трудно определить автора коммита, особенно при совпадающих
инициалах; колонка визуально пустая и не несёт информации.

### Условия проявления

`/project/:id/versioning/commits`, 1365×768.

### Связанные артефакты

[CommitHistory.vue](../apps/services/frontend/src/components/organisms/CommitHistory.vue),
[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue).

### Актуализация (2026-12-29)

Без изменений: в колонке «Автор» только инициалы (`S`, `U`, `AR`), у
большинства строк в колонке «Ветка» стоит `—` (при том что `branch_id` у
коммитов есть). Дополнительно список коммитов проекта содержит коммиты
других онтологий (см. KI-105).

## KI-088

### Суть проблемы

Необратимые действия выполняются одним кликом без подтверждения:

- кнопка «Слить» на странице MR !1 сразу перевела запрос в статус «Слит»;
- кнопка-корзина «Удалить развёртывание» на Deployments сразу удалила
  запись без диалога.

### Влияние

Случайный клик приводит к необратимым изменениям ветки/окружения;
пользователь не может отменить действие.

### Условия проявления

`/project/:id/merge_requests/1` → «Слить»;
`/dashboard/deployments` → иконка «Удалить развёртывание», 1365×768.

### Связанные артефакты

[MergeRequestDetailPage.vue](../apps/services/frontend/src/pages/MergeRequestDetailPage.vue),
[DeploymentsPage.vue](../apps/services/frontend/src/pages/DeploymentsPage.vue).

## KI-089

### Суть проблемы

На странице Deployments:

- фильтр «Показать остановленные» продублирован: чекбокс в шапке 12×12 и
  чекбокс в содержимом 14×14 связаны с одним состоянием;
- в строке вместо имени онтологии показан её UUID
  (`051473c6-3218-...`), автор — `user-123`, статус «Активен» повторяется
  в заголовке и в мета-строке.

### Влияние

Экран содержит дублированный элемент управления и технические
идентификаторы вместо понятных имён; строки трудно читать.

### Условия проявления

`/dashboard/deployments`, 1365×768 (размер чекбоксов также в KI-067).

### Связанные артефакты

[DeploymentsPage.vue](../apps/services/frontend/src/pages/DeploymentsPage.vue).

### Актуализация (2026-12-29)

Дублированный фильтр удалён (остался один чекбокс). Однако у нового
развёртывания `ontology_name` равен UUID проекта — UI показывает обезличенное
«Онтология», см. KI-109.

## KI-090

### Суть проблемы

Список запросов на слияние не соответствует подписям фильтров:

- третья вкладка `activeTab = 'all'` подписана «Поиск» (ru/en), но не
  содержит поля поиска и показывает все MR;
- `MergeRequests` всегда рендерит три секции «Открытые / Слитые / Закрытые»
  независимо от активной вкладки, поэтому на «Активные» видны пустые
  «Слитые 0» и «Закрытые 0» с сообщением «Нет запросов на слияние по этому
  фильтру»;
- строки показывают статус `opened`, а ветки/автор идут вплотную
  (`feature/mr-workflow-notes → main Bob Analyst`).

### Влияние

Пользователь ожидает поиск, но получает другой фильтр; содержимое
вкладок и секций противоречит выбранному фильтру, строки читаются слитно.

### Условия проявления

`/project/:id/merge_requests` и `/dashboard/merge_requests`, 1365×768.

### Связанные артефакты

[MergeRequestsPage.vue](../apps/services/frontend/src/pages/MergeRequestsPage.vue)
(`tabs`, `filteredMRs`),
[MergeRequests.vue](../apps/services/frontend/src/components/organisms/MergeRequests.vue),
[locales/ru.json](../apps/services/frontend/src/locales/ru.json)
(`merge_requests.tab_all`).

### Актуализация (2026-12-29)

Третья вкладка переименована в «Все», статусы локализованы («Открыт»,
«Слит», «Закрыт»), ветки отделены стрелкой. Но «MergeRequests» по-прежнему
рендерит все три секции на каждой вкладке: на «Активные» видны пустые
«Слитые 0» и «Закрытые 0» с сообщением «Нет запросов на слияние по этому
фильтру.».

## KI-091

### Суть проблемы

Страница `/commits` построена на статическом массиве-заглушке в
`RecentCommits`: данные не приходят из API, вкладки «Все / Мои проекты /
Избранные проекты» не фильтруют (`filteredCommits` всегда возвращает
`commits`), а «Сравнить 9af554d7...b178461f» — обычный текст `<p>` без
ссылки/кнопки; SHA не кликабельны. SHA и сообщения не совпадают с
реальными коммитами Versioning.

### Влияние

US-git.commits.compare недоступен из ленты; фильтры не работают, лента
показывает выдуманные данные.

### Условия проявления

`/commits` (и `/recent-commits`), 1365×768.

### Связанные артефакты

[RecentCommits.vue](../apps/services/frontend/src/components/organisms/RecentCommits.vue)
(`commits`, `filteredCommits`),
[RecentCommitsPage.vue](../apps/services/frontend/src/pages/RecentCommitsPage.vue),
[CommitItem.vue](../apps/services/frontend/src/components/organisms/CommitItem.vue).

### Актуализация (2026-12-29)

Лента `/commits` переведена на реальный API и вкладки фильтруют, но строки
показывают сырой UUID ветки и не кликабельны, а «Мои проекты» пуст — см.
KI-110.

## KI-092

### Суть проблемы

На странице «Конструктор SHACL-правил» пустое состояние сообщает
«Правила не заданы. Создайте первое правило», но не содержит кнопки или
формы создания правила; компонент `SHACLRuleBuilder` не отображается.
Ссылки на `/project/:id/shacl` нет ни в проектной навигации, ни на других
страницах — страница доступна только по прямому URL.

### Влияние

US-editor.rules.create-visual и US-editor.rules.deduplicate не имеют
рабочего сценария; пользователь не может создать правило.

### Условия проявления

`/project/:id/shacl`, 1365×768.

### Связанные артефакты

[ShaclPage.vue](../apps/services/frontend/src/pages/ShaclPage.vue),
[SHACLRuleBuilder.vue](../apps/services/frontend/src/components/organisms/SHACLRuleBuilder.vue),
[WorkspaceSidebar.vue](../apps/services/frontend/src/components/layout/WorkspaceSidebar.vue).

## KI-093

### Суть проблемы

Чек-лист «Начало работы» на Overview показывает «3 / 4 выполнено» и пункт
«Создайте первый класс — ожидает», хотя в проекте уже 15 классов (и
созданные ProbeClass/ProbeParent).

### Влияние

Онбординг вводит в заблуждение и предлагает выполнить уже выполненное
действие.

### Условия проявления

`/project/d48eb845-.../overview`, 1365×768.

### Связанные артефакты

[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue)
(чек-лист «Начало работы»).

## KI-094

### Суть проблемы

Локализация оболочки неполная в обе стороны:

- в русском UI на Dashboard заголовки/подписи KPI-карточек приходят
  английскими с `/api/v1/dashboard`: `Review requested`, `Mentions`,
  `Waiting for me`, `Projects`, `Merge requests awaiting your review`;
- после переключения языка на English кнопка фильтра внимания остаётся
  «Всё»;
- в Issues русский UI показывает шаблоны `Bug report`, `Feature request`,
  `Question`;
- в списке проектов сортировка подписана `Name`, а в группах — «Имя».

### Влияние

Русскоязычный интерфейс выглядит смешанным; переключение языка не даёт
полностью английского или русского экрана.

### Условия проявления

`/dashboard/home` (ru/en), `/project/:id/issues`, `/dashboard/projects`,
1365×768.

### Связанные артефакты

[DashboardPage.vue](../apps/services/frontend/src/pages/DashboardPage.vue),
[IssuesPage.vue](../apps/services/frontend/src/pages/IssuesPage.vue),
[ProjectsPage.vue](../apps/services/frontend/src/pages/ProjectsPage.vue),
`apps/services/frontend/src/locales/ru.json`,
`apps/services/frontend/src/locales/en.json`.

## KI-095

### Суть проблемы

Счётчик результатов во «Входящих» использует строку
`inbox.result_count: "{count} элемент(ов)"` и выводит
«5 элемент(ов)» вместо «5 элементов».

### Влияние

Текст выглядит как незавершённая заготовка локализации.

### Условия проявления

`/dashboard/inbox` при любом количестве элементов, 1365×768.

### Связанные артефакты

[locales/ru.json](../apps/services/frontend/src/locales/ru.json)
(`inbox.result_count`),
[InboxPage.vue](../apps/services/frontend/src/pages/InboxPage.vue).

## KI-096

### Суть проблемы

Публичный просмотр демо-онтологии в `publish-browse-ui`
(`http://localhost:3002/#/demo/demo-organization`) показывает описание и
статический ряд `<span>`-классов под `owl:Thing`: нет рёбер/графа, нет
выбора класса и подсветки связей (US-platform.landing.first-visit, US-
browse.public.view/tree/graph); единственный интерактивный элемент —
кнопка «← All demos» на английском.

### Влияние

Посетитель лендинга не может изучить иерархию и граф демо-онтологии, как
описано в US; кнопка возврата не локализована.

### Условия проявления

Лендинг `http://localhost:3002/` → карточка «Организация», 1365×768.

### Связанные артефакты

[publish-browse-ui/src/pages/DemoOntologyView.vue](../apps/services/publish-browse-ui/src/pages/DemoOntologyView.vue),
`apps/services/publish-browse-ui/src/data/demos`.

## KI-097

### Суть проблемы

В профиле автора `/authors/alice` раздел «Опубликованные онтологии»
выводит `Product OntologyProducts and categories` без промежутка между
названием и описанием; элементы списка не являются ссылками/кнопками, по
ним нельзя перейти в онтологию. После поддержки показывается
«Спонсорство создано (pending).» (сырой статус также в KI-063).

### Влияние

Нельзя открыть опубликованную онтологию из профиля; текст читается как
склеенная строка.

### Условия проявления

`/authors/alice`, 1365×768.

### Связанные артефакты

[AuthorProfilePage.vue](../apps/services/frontend/src/pages/AuthorProfilePage.vue).

## KI-098

### Суть проблемы

Для ряда GUI/Mixed US в текущем фронтенде отсутствуют страницы, маршруты
и точки входа:

- US-support.community.forum, US-support.feedback.in-app-nps,
  US-support.knowledge.search, US-support.roadmap.vote-comment,
  US-support.status.incident, US-support.telemetry.opt-in,
  US-support.tickets.create-track (в `router/index.ts` нет маршрутов
  support/tickets; компоненты `components/ticket/*` не используются в
  страницах);
- US-admin.airgap.prepare, US-admin.backup.daily,
  US-admin.endpoints.create-bind, US-admin.migration.diff,
  US-admin.migration.schema-rollback, US-admin.migration.transfer-staging;
- US-a11y.account.close-confirm — нет страницы настроек/закрытия аккаунта;
- US-editor.annotations.add-label — `AnnotationDialog.vue` импортируется
  только в unit-тесте и не подключён ни к одной странице.

### Влияние

Перечисленные US невозможно выполнить через интерфейс; пользователь не
находит соответствующих разделов в навигации и Help.

### Условия проявления

Обход всех пунктов сайдбара/меню и маршрутизатора
`apps/services/frontend/src/router/index.ts`, 1365×768.

### Связанные артефакты

[router/index.ts](../apps/services/frontend/src/router/index.ts),
[HelpPage.vue](../apps/services/frontend/src/pages/HelpPage.vue),
[AnnotationDialog.vue](../apps/services/frontend/src/components/ontology/AnnotationDialog.vue),
`apps/services/frontend/src/components/ticket`.

### Решение KI-069–KI-073, KI-075, KI-077, KI-082, KI-083, KI-088, KI-089, KI-093–KI-095 (2026-12-26)

- KI-069/072: REST-контракты создания и редактирования классов, свойств и
  индивидов выровнены в `api/ontology.ts`/`api/abox.ts`; Workspace и
  `PropertyPanel` выполняют edit/delete с ConfirmDialog и обновляют значения
  индивидов; покрытие: `OntologyApiContract.spec.ts`, `PropertyPanel.spec.ts`,
  `CreatePropertyDialog.spec.ts`.
- KI-071: `PUT /ontologies/:id/draft` реализован в API Gateway с таблицей
  `ontology_drafts`, Idempotency-Key и Sunset; `useDraftState` сохраняет
  dirty-state и регистрирует ошибку; покрытие: `draft_handler_test.go`,
  `persistence_integration_test.go`, `useDraftState.spec.ts`.
- KI-073: `PUT /classes/:id` поддерживает `?precheck=true`, `confirm=true`,
  проверку циклов и потерю наследуемых свойств (`ONT-CLASS-CYCLE`,
  `ONT-CLASS-INHERITED-PROPERTIES-LOST`); UI показывает статус перемещения и
  подтверждение; покрытие: `classes.rs` unit tests, `ClassTreeMove.spec.ts`,
  `class-hierarchy-move.spec.ts`.
- KI-075: `/sparql` и `/cypher` требуют `ontologyId`, gateway проверяет доступ
  к проекту/онтологии, ontology-service ограничивает SPARQL/Cypher и пишет
  `ontology_id` в аудит; покрытие: `query_handler_test.go`, `query_handler.rs`,
  `query_integration_test.rs`.
- KI-077: `/dashboard` возвращает типизированные `demoProjects` с id,
  `ForkQuickStart` форкает и переходит в проект, `/groups/:id/projects`
  отдаёт проекты; покрытие: `dashboard_handler_test.go`, `org_handler_test.go`,
  `ForkQuickStart.spec.ts`, `GroupDetailPage.spec.ts`.
- KI-082: строки групп ведут на `/dashboard/groups/:id`, GroupDetailPage
  загружает проекты и участников, AppShell различает групповую и проектную
  навигацию; покрытие: `GroupsPage.spec.ts`, `GroupDetailPage.spec.ts`.
- KI-083: добавлен `addMember`, форма добавления и полный набор ролей
  Owner/Maintainer/Developer/Reporter/Guest с legacy-алиасами; покрытие:
  `MembersPageContext.spec.ts`.
- KI-088/089: подтверждения MR merge и deployment delete покрыты
  `MergeRequestDetailPage.spec.ts` и `DeploymentsPage.spec.ts`; Deployments
  имеет один фильтр `page-deployments-show-stopped`, читаемые имя/автор и
  статус один раз; publisher сохраняет `ontology_name`, gateway передаёт
  `X-User-Name`; покрытие: `storage.rs`, `auth`/`proxy` tests,
  `DeploymentsPage.spec.ts`.
- KI-093: Overview берёт количество классов из метрик или fallback-списка
  классов; покрытие: `OntologyOverviewPage.spec.ts`.
- KI-094/095: Dashboard KPI локализуются по `DashboardWidget.id`, шаблоны
  Issues и сортировка Projects по стабильным ключам, добавлен `tp` с
  русскими формами 1/2/5 и en-формами; покрытие:
  `LocalizationPlural.spec.ts`, `DashboardPage.spec.ts`, `InboxPage.spec.ts`.

### Частичное решение KI-098 (annotation part, 2026-12-26)

`AnnotationDialog` подключён к Workspace/`PropertyPanel` и вызывает реальный
`POST /ontologies/:id/annotations` (`target_id`, `property_iri`, `value`);
покрытие: `AnnotationDialog.spec.ts`, `OntologyApiContract.spec.ts`.
Запись остаётся `open` для support/admin/account частей, запланированных на
M13/M14.

## KI-099
Note: operation 1 replaced only part of line 1962; the rest of that line is unchanged.
Show/hide truncated section [ 42 lines of 105 lines elided; read the next line of output if not confident?]

### Суть проблемы

На `/project/:id/releases` один и тот же релиз `v1.0.0` показан двумя
разными карточками: верхняя сводка с «Публичная ссылка не возвращена» и
нижняя карточка «Initial release v1.0.0» с DOI и метаданными; связь между
ними не подписана, техническое «Публичная ссылка не возвращена» выведено
как пользовательский статус.

### Влияние

Экран выглядит как два разных релиза; внутреннее сообщение бэкенда
воспринимается как ошибка публикации.

### Условия проявления

`/project/d48eb845-.../releases`, 1365×768.

### Связанные артефакты

[ReleasesPage.vue](../apps/services/frontend/src/pages/ReleasesPage.vue),
[ReleaseList.vue](../apps/services/frontend/src/components/organisms/ReleaseList.vue).

### Актуализация (2026-12-29)

Без изменений: на `/project/:id/releases` релиз `v1.0.0` по-прежнему показан
двумя карточками (сводка «Открыть публичный снимок» и «Initial release
v1.0.0» с DOI-блоком).

## KI-100

### Суть проблемы

`OntologyOverviewPage.fetchAll` вызывает
`listOntologyClasses(resolvedProjectId, { page: 0, perPage: 1 })`: в качестве
`ontologyId` передаётся id проекта, а `page=0` нарушает пагинацию шлюза.
`GET /api/v1/ontologies/:id/classes?page=0&per_page=1` отвечает
`400 GATEWAY-INVALID-PAGINATION` («Page must be >= 1, per_page must be 1-100»).

### Влияние

Резервный подсчёт классов на Overview всегда падает; при недоступности
метрик счётчик «Классы» останется «—». Каждое открытие Overview пишет ошибку
`api.ontology.listClasses ... 400` в консоль и структурный лог.

### Условия проявления

Открытие `/project/:id/overview` (Organization, VEDO Hub Domain), 1365×768.

### Связанные артефакты

[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue)
(`listOntologyClasses(resolvedProjectId, { page: 0, perPage: 1 })`),
[api/ontology.ts](../apps/services/frontend/src/api/ontology.ts)
(`listOntologyClasses`), `apps/services/api-gateway` (валидация пагинации).

## KI-101

### Суть проблемы

В таблице индивидов Workspace (вкладка «Индивиды») имя каждого индивида
выводится дважды подряд в колонке «Имя»: как подпись чекбокса
(`label.checkbox > span.checkbox__label`) и как кнопка открытия деталей
(`button.indiv-row__open` внутри `span.i-name`). Строки выглядят как
«Acme Knowledge Systems / Acme Knowledge Systems», «Alice Researcher /
Alice Researcher», «VEDO Hub Domain Ontology / VEDO Hub Domain Ontology».

### Влияние

Колонка «Имя» визуально зашумлена, длинные имена занимают две строки, строки
таблицы выглядят сломанными; screen reader озвучивает имя дважды.

### Условия проявления

`/project/:id/workspace`, вкладка «Индивиды», любой проект (Organization,
VEDO Hub Domain), 1365×768.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.indiv-row`, `.checkbox__label`, `.indiv-row__open`).

## KI-102

### Суть проблемы

В режиме графа «Окрестность класса» переключение TBox ↔ ABox не
пересчитывает масштаб (`fitView`): узлы рисуются в увеличенном виде
(407×124 … 610×124 px вместо ~153×47 … 230×47) и выходят за пределы
канваса 488×390 — на экране виден один обрезанный узел `Employee`, остальные
узлы (Alice Researcher, Research Lead, Research Department) находятся за
границами панели. Переключение на «Полный граф» возвращает нормальный
масштаб.

### Влияние

ABox-граф (и TBox после обратного переключения) выглядит пустым/сломанным;
пользователь не видит связи и узлы, пока вручную не сменит режим.

### Условия проявления

`/project/:id/workspace` → «Граф» → «Окрестность класса» → переключение
`TBox`/`ABox` (Organization, 1365×768).

### Связанные артефакты

[GraphVisualization.vue](../apps/services/frontend/src/components/organisms/GraphVisualization.vue)
(`fitView`, переключение `graphType`),
[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue).

## KI-103

### Суть проблемы

Во вкладках «История» и «Авторство» инспектора сущности записи дублируются:

- `GET /projects/:id/repository/entities/:entityId/blame` возвращает по
  записи на аксиому (для `acme` — 7 записей с одним и тем же `commitId`,
  автором и сообщением); панель «Авторство» рисует 7 одинаковых карточек
  «Bob Analyst · 24.12.2026 Add sample individuals: organization e141303»;
- семантический diff в «Истории» выводит 7 одинаковых строк «Acme Knowledge
  Systems добавлено» без поля и значения (rdf:type, rdfs:label, rdfs:comment,
  founded year, has department, employs, …);
- поле «База» показывает полный UUID коммита
  (`e141303d-fc0f-43e2-aeaf-2f73baaf8cab`), а не короткий SHA/сообщение.

### Влияние

История и авторство сущности нечитаемы: одна и та же запись повторяется
много раз, непонятно, какая аксиома изменилась; технический UUID занимает
место человекочитаемой ревизии.

### Условия проявления

Workspace → выбрать класс/индивида → инспектор → «История» / «Авторство»,
1365×768.

### Связанные артефакты

[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue),
[EntityHistoryPanel.vue](../apps/services/frontend/src/components/organisms/EntityHistoryPanel.vue),
[SemanticDiffView.vue](../apps/services/frontend/src/components/organisms/SemanticDiffView.vue),
`apps/services/versioning-service` (entity history/blame handlers).

## KI-104

### Суть проблемы

У индивида `Acme Knowledge Systems` во вкладке «Свойства» есть ссылочные
значения `has department → Research Department` и `employs → Alice
Researcher`, карточка деталей показывает кнопки «Открыть связанного
индивида …», но вкладка «Связи» выводит «Связей нет».

### Влияние

Пользователь не может увидеть связи индивида в предназначенной для этого
вкладке; данные выглядят противоречивыми.

### Условия проявления

Workspace → «Индивиды» → открыть `Acme Knowledge Systems` → вкладка «Связи»,
Organization, 1365×768.

### Связанные артефакты

[PropertyPanel.vue](../apps/services/frontend/src/components/organisms/PropertyPanel.vue)
(вкладка `relations`/«Связи»), [api/abox.ts](../apps/services/frontend/src/api/abox.ts).

## KI-105

### Суть проблемы

Коммиты не изолированы по проекту/онтологии:

- `GET /projects/:id/repository/commits` и `GET /versioning/commits`
  возвращают все 56 коммитов хранилища; обработчик
  `list_project_commits_handler` игнорирует `project_id`, а
  `ListCommitsParams` не содержит фильтра по онтологии/ветке проекта;
- в Organization (ветки `main`, `feature/department-head`,
  `branches/ontology-bot/review-assistant`) в «Ревизии» и «Истории коммитов»
  видны коммиты других онтологий: «Add classes: ENVO», «Add properties:
  ENVO», «Add sample individuals: VEDO Core Dev», `ReviewNote` и т. д.;
- те же чужие коммиты попадают в «Последние коммиты» Overview.

### Влияние

Нарушена изоляция данных между проектами: пользователь видит историю чужих
онтологий, может выбрать чужой коммит в «Ревизии» и сравнивать его с текущей;
аудит и навигация по ревизиям недостоверны.

### Условия проявления

`/project/:id/versioning/commits`, кнопка «Ревизия» в Workspace, Overview →
«Последние коммиты» для Organization; API
`GET /api/v1/projects/e5717df6-.../repository/commits?per_page=30`
(`total: 56`).

### Связанные артефакты

`apps/services/api-gateway/routes.go` (проксирование repository/versioning
commits), `apps/services/versioning-service/src/handlers/project_scoped_handler.rs`
(`list_project_commits_handler`), `src/models/commit.rs`
(`ListCommitsParams`), [useVersionContext.ts](../apps/services/frontend/src/composables/useVersionContext.ts),
[RevisionContextSwitcher.vue](../apps/services/frontend/src/components/organisms/RevisionContextSwitcher.vue),
[VersioningPage.vue](../apps/services/frontend/src/pages/VersioningPage.vue).

## KI-106

### Суть проблемы

При выполнении корректного `SELECT ?s ?p ?o WHERE { ?s ?p ?o } LIMIT 5`
через страницу SPARQL `POST /api/v1/sparql` отвечает `200` и возвращает
`{"results":[{"s":{...},"p":{},"o":{...}}, ...]}`, но таблица результатов
показывает «Нет результатов для отображения.». Клиент
`executeSparql()` ожидает `{columns, rows, total, executionTimeMs}` и не
разворачивает фактический ответ `{results}`.

### Влияние

Пользователь не видит результатов ни одного успешного SPARQL-запроса, хотя
данные возвращаются; страница выглядит нерабочей.

### Условия проявления

`/project/:id/query` → ввести SELECT в редактор → «Запустить», 1365×768.

### Связанные артефакты

[api/sparql.ts](../apps/services/frontend/src/api/sparql.ts)
(`SparqlResult`, `executeSparql`),
[SPARQLPage.vue](../apps/services/frontend/src/pages/SPARQLPage.vue),
обработчик `/sparql` в `apps/services/api-gateway`.

### Статус: fixed (2026-12-30)

`executeSparql()` нормализует ответы `{results, triple_count,
execution_time_ms}`, legacy `{results}` и SPARQL JSON; `QueryResultView`
показывает строки, экспорт и графическое представление.
Evidence: `query-result.spec.ts`, `sparql-builder-results.spec.ts`,
`SPARQLPage.spec.ts`.

## KI-107

### Суть проблемы

Страница «Комментарии» с валидным контекстом проекта/онтологии
(`/comments?projectId=<id>`, `/comments?ontologyId=<id>`) всегда показывает
«Комментариев пока нет», хотя счётчик в сайдбаре и `GET /api/v1/comments/count`
возвращают 11, а в БД `vedo_comments` есть 11 комментариев у сущностей
(`Commit`, `hasBranch`, `vedoHub`, `Organization`, `Product`). Страница
запрашивает `GET /api/v1/projects/:id/comments?entity_id=<id проекта/онтологии>`,
то есть комментарии конкретной сущности, а не ленту онтологии;
`/comment-feed` в шлюзе не маршрутизирован.

### Влияние

Лента комментариев проекта пуста при наличии обсуждений; пользователь не
видит комментарии, счётчик в сайдбаре противоречит странице.

### Условия проявления

`/comments?projectId=e5717df6-...` или
`/comments?ontologyId=1a9c540c-...`, 1365×768.

### Связанные артефакты

[CommentsPage.vue](../apps/services/frontend/src/pages/CommentsPage.vue),
`apps/services/api-gateway/handlers/comment_handler.go`,
`apps/services/commenting-service/handlers.go` (`listCommentFeed`),
`deploy/seeds/dev/seed.mjs`.

## KI-108

### Суть проблемы

На странице Validation одновременно выводится «Последняя валидация:
26.12.2026, 20:10» (из `repository/validation/history`) и пустое состояние
«Валидация ещё не запускалась / Запустите проверку, чтобы увидеть нарушения
правил.». После нажатия «Запустить валидацию» (`POST /ontologies/:id/validate`
→ `200`) результат показывается («Последняя валидация: 29.12.2026, 06:45,
Пройдено: 1»), но в `repository/validation/history` новая запись не появляется
— после перехода на другую страницу и возврата снова выводится дата
26.12.2026 и пустое состояние.

### Влияние

Противоречивый экран: пользователь не понимает, запускалась ли валидация и
есть ли у неё результат; результат последнего запуска не сохраняется в
истории и в UI между навигациями.

### Условия проявления

`/project/:id/validation` для Organization, 1365×768; повторное открытие
после запуска.

### Связанные артефакты

[ValidationPage.vue](../apps/services/frontend/src/pages/ValidationPage.vue)
(`lastValidatedAt`, `validationResult`, `validation-empty`),
[api/validation.ts](../apps/services/frontend/src/api/validation.ts).

## KI-109

### Суть проблемы

На странице Deployments:

- у нового развёртывания (создаётся после коммита в Organization)
  `ontology_name` в API равен UUID проекта (`e5717df6-...`), поэтому строка
  показывает обезличенное «Онтология» вместо «Organization», а в URL —
  UUID;
- в мета-строке версия и SHA дублируются: `v05ff8c0 · 05ff8c0 · system ·
  сегодня`;
- «Предыдущая версия» смешивает тег и SHA (`v1.0.0` vs `5021382`).

### Влияние

Строки развёртываний не позволяют понять, какая онтология развёрнута;
метаданные выглядят задублированными и несогласованными.

### Условия проявления

`/dashboard/deployments`, 1365×768; API `GET /api/v1/deployments`
(`ontology_name: "e5717df6-..."`).

### Связанные артефакты

[DeploymentsPage.vue](../apps/services/frontend/src/pages/DeploymentsPage.vue),
`apps/services/publisher-service` (запись развёртывания),
`apps/services/api-gateway` (проксирование `/deployments`).

## KI-110

### Суть проблемы

На странице `/commits`:

- каждая строка содержит сырой UUID ветки: «зафиксировал изменения в
  b8633ad0-6f68-4a5d-9c6c-424dd0e1be49»;
- строки, SHA и сообщения не являются ссылками/кнопками — нет перехода к
  проекту, коммиту или сравнению;
- вкладка «Мои проекты» показывает «Нет ваших коммитов по этому фильтру»,
  хотя у `user-123` есть коммиты; «Избранные проекты» пуста.

### Влияние

Лента коммитов не даёт перейти к источнику изменений и содержит технические
идентификаторы вместо имён веток/проектов; фильтр «Мои проекты» скрывает
коммиты пользователя.

### Условия проявления

`/commits` (и `/recent-commits`), 1365×768.

### Связанные артефакты

[RecentCommits.vue](../apps/services/frontend/src/components/organisms/RecentCommits.vue),
[RecentCommitsPage.vue](../apps/services/frontend/src/pages/RecentCommitsPage.vue),
[CommitItem.vue](../apps/services/frontend/src/components/organisms/CommitItem.vue).

## KI-111

### Суть проблемы

На странице MR !2 (VEDO Hub Domain):

- дата комментария в обсуждении выводится в формате en-US 12-часового
  времени: `12/24/2026, 9:58:04 PM`, тогда как остальные даты страницы —
  `24.12.2026, 21:58`;
- во вкладке «Проверки» статус проверки показан как «Validation passed» на
  английском в русскоязычном интерфейсе.

### Влияние

Нарушена единая локализация дат и статусов; даты читаются вперемешку в двух
форматах.

### Условия проявления

`/project/d48eb845-.../merge_requests/2`, вкладки «Обсуждение» и «Проверки»,
1365×768.

### Связанные артефакты

[MergeRequestDetailPage.vue](../apps/services/frontend/src/pages/MergeRequestDetailPage.vue),
`apps/services/frontend/src/utils/presentation.ts`,
`apps/services/frontend/src/locales/ru.json`.

## KI-112

### Суть проблемы

В тулбаре индивидов Workspace:

- поповеры «Столбцы» и «Фильтр» открываются одновременно и перекрывают друг
  друга и таблицу; открытие «Сортировка» поверх открытых поповеров не
  закрывает предыдущие;
- клавиша Escape не закрывает поповеры (они остаются открытыми);
- поповер «Фильтр» обрезается по правому краю панели: кнопка «Очистить
  фильтр» видна как «Очи…».

### Влияние

Пользователь не может нормально выбрать столбцы/фильтр: элементы управления
накладываются и обрезаются; Escape не работает как ожидаемое закрытие.

### Условия проявления

Workspace → «Индивиды» → последовательно нажать «Столбцы» и «Фильтр»,
1365×768.

### Связанные артефакты

[AboxObjectsToolbar.vue](../apps/services/frontend/src/components/organisms/AboxObjectsToolbar.vue)
(`.abox-objects-toolbar__popover`),
[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue).

## KI-113

### Суть проблемы

Кнопка «Новая песочница» на странице «Агент» создаёт песочницу сразу по
клику — без диалога, поля имени и подтверждения. Имя генерируется
автоматически (`sandbox-2`, `sandbox-3`, …), ветка —
`branches/user-123/sandbox-N`; два клика подряд создали две песочницы
(`sandbox-2` и `sandbox-3`).

### Влияние

Имя и ветка песочницы не задаются пользователем; случайный клик создаёт
лишнюю песочницу без возможности отменить действие до его выполнения.

### Условия проявления

`/project/:id/agent` → «Новая песочница», 1365×768.

### Связанные артефакты

[AgentSandboxPage.vue](../apps/services/frontend/src/pages/AgentSandboxPage.vue),
`apps/services/api-gateway` (обработчик песочниц).

