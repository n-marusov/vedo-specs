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
| [`KI-050`](#ki-050) | Workspace и Overview показывают UUID проекта вместо имени | Major | OntologyWorkspace, OntologyOverviewPage, project context | `open` | ux-owner |
| [`KI-051`](#ki-051) | Хлебные крошки Members и Merge requests без уровня проекта | Minor | MembersPage, MergeRequestsPage, Breadcrumbs | `open` | ux-owner |
| [`KI-052`](#ki-052) | Синие поверхности графа с низкоконтрастным текстом | Major | GraphVisualization, tokens, светлая/тёмная тема | `open` | ux-owner |
| [`KI-053`](#ki-053) | Hover активной вкладки вида снижает контраст текста до 2.77:1 | Minor | OntologyWorkspace, светлая тема | `open` | ux-owner |
| [`KI-054`](#ki-054) | Тулбар и контролы графа: «Таблица», дублированный зум, доступность | Major | GraphVisualization, Vue Flow Controls | `open` | ux-owner |
| [`KI-055`](#ki-055) | Правая панель свойств: вложенная прокрутка и обрезание контента | Major | OntologyWorkspace, PropertyPanel | `open` | ux-owner |
| [`KI-056`](#ki-056) | ABox bulk toolbar обрезает кнопки массовых действий | Major | AboxBulkToolbar, OntologyWorkspace | `open` | ux-owner |
| [`KI-057`](#ki-057) | Инспектор свойств недоступен на ширине 1024–1280px | Major | OntologyWorkspace, адаптивная вёрстка | `open` | ux-owner |
| [`KI-058`](#ki-058) | Workspace на 375px: дубль «Иерархия классов», тесный тулбар графа | Major | OntologyWorkspace, GraphVisualization, адаптивная вёрстка | `open` | ux-owner |
| [`KI-059`](#ki-059) | Диалоги создания сущностей: подписи не связаны с текстовыми полями | Major | CreateClassDialog, CreatePropertyDialog, CreateIndividualDialog | `open` | ux-owner |
| [`KI-060`](#ki-060) | Вкладка «История» дублирует заголовок и вкладки сущности | Minor | PropertyPanel, EntityHistoryPanel | `open` | ux-owner |
| [`KI-061`](#ki-061) | Endpoint истории сущности 404, панель показывает сырую ошибку | Major | EntityHistoryPanel, api/versioning, api-gateway | `open` | platform-owner |
| [`KI-062`](#ki-062) | Список ревизий показывает сырые UUID коммитов | Major | RevisionContextSwitcher, useVersionContext | `open` | ux-owner |
| [`KI-063`](#ki-063) | Даты, статусы и типы в сыром/английском формате | Minor | IssuesPage, AgentSandboxPage, ReleaseList, Overview, PropertyPanel | `open` | ux-owner |
| [`KI-064`](#ki-064) | Overview противоречит страницам Validation и Merge requests | Major | OntologyOverviewPage, ValidationPage, MergeRequestsPage | `open` | platform-owner |
| [`KI-065`](#ki-065) | Боковая навигация: переносы, дубли и активный пункт вне экрана | Minor | WorkspaceSidebar, AppShell | `open` | ux-owner |
| [`KI-066`](#ki-066) | Центральная панель иерархии пуста, карточка класса прижата к краю | Minor | OntologyWorkspace, detail-panel | `open` | ux-owner |
| [`KI-067`](#ki-067) | Мелкие цели: чекбокс индивида 12×12 и ссылки высотой 18px | Minor | OntologyWorkspace, Overview, Releases | `open` | ux-owner |
| [`KI-068`](#ki-068) | Validation: дублируется CTA «Запустить валидацию» | Minor | ValidationPage | `open` | ux-owner |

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
  class», таблица графа «Тип: class»).

Дополнительно в Overview выводится техническая формулировка «Метрики
недоступны на текущем бэкенде.».

### Влияние

Русскоязычный интерфейс содержит английские статусы, ISO-время и
несогласованные форматы дат; строки выглядят как утечка сырых данных и
затрудняют чтение.

### Условия проявления

Страницы Issues, Agent, Releases, Overview, Versioning, Workspace
(`/project/:id/*`), 1365×768.

### Связанные артефакты

[IssuesPage.vue](../apps/services/frontend/src/pages/IssuesPage.vue),
[AgentSandboxPage.vue](../apps/services/frontend/src/pages/AgentSandboxPage.vue),
[ReleaseList.vue](../apps/services/frontend/src/components/organisms/ReleaseList.vue)
(`release-item__meta`, условие разделителя),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue),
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
- ссылка Releases «Открыть публичный снимок» — 166×18 px.

### Влияние

По чекбоксам и ссылкам трудно попасть, особенно на сенсорных устройствах;
нарушается требование к минимальному размеру цели.

### Условия проявления

Workspace → «Индивиды» (выбран класс), Overview, Releases, 1365×768.

### Связанные артефакты

[OntologyWorkspace.vue](../apps/services/frontend/src/pages/OntologyWorkspace.vue)
(`.indiv-row input`),
[OntologyOverviewPage.vue](../apps/services/frontend/src/pages/OntologyOverviewPage.vue)
(`.overview-card__link`),
[ReleaseList.vue](../apps/services/frontend/src/components/organisms/ReleaseList.vue)
(`.release-item__link`).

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

