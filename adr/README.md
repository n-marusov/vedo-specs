# Архитектурные решения (ADR) — <Название проекта>

## Контракты каталога

- Машинный контракт: [`_contract.yaml`](_contract.yaml) — ID, обязательные поля (`Домен`, `Поддомен`, `Требования-источники`), фрагменты.
- Протокол выборки: [`../AGENTS.md`](../AGENTS.md); машинный индекс: [`../index/README.md`](../index/README.md).
- Шаблон: [`_template.md`](_template.md); перед созданием артефакта прочитайте контракт, README и шаблон.

В этой директории хранятся записи архитектурных решений (Architecture Decision
Records) проекта **<Название проекта>**.

Каталог — **компонентный**: ADR смежных проектов и вышележащих реестров здесь
**не дублируются** — действующие внешние решения подключаются по ID
(см. [«Применяемые внешние решения»](#применяемые-внешние-решения-внешний-реестр)).
В этой директории фиксируются решения, принимаемые в границах проекта:
устройство исполняемых блоков, выбор технологий и библиотек, режимы
соединения, безопасность, конфигурация, интеграции, границы готовых решений.

## Для человека

Читайте реестр ADR и применяемые внешние решения; новое решение оформляйте
файлом `ADR-<LEVEL>.<AREA>.<semantic-tag>.md` по [`_template.md`](_template.md).

## Для AI-агента

- **Читать до записи:** этот README, [`_template.md`](_template.md), внешний
  реестр ADR, связанные требования (`vision.md`, `BR-*`, `UC-*`, `REQ-*`),
  [`known-issues.md`](../known-issues.md) и [C4-модель](../c4/README.md).
- **Куда писать:** `ADR-<LEVEL>.<AREA>.<semantic-tag>.md`; `LEVEL` — `BIZ`,
  `DES` или `IMPL`; `AREA` — из перечня README; тег — kebab-case, 2–5 слов.
- **Инварианты:** статус, дата, контекст, требование-источник, решение,
  альтернативы и последствия заполнены; ID уникален и не пересекается с
  внешним реестром.
- **Не дублировать** требования и внешние ADR текстом — только ссылки по ID.
  Изменение принятого решения — новый ADR, старый получает статус
  `УСТАРЕЛО`/`ЗАМЕНЕНО`.
- **После изменения** обновите «Реестр ADR проекта» и обратные ссылки из
  C4/контрактов.

## Применяемые внешние решения (внешний реестр)

Решения, принятые в реестре родительского проекта / организации и действующие
на проект как внешние ограничения. Файлы записей хранятся во внешнем реестре;
здесь они приводятся по ID и применяются без дублирования текста решения.

| ID (внешний реестр) | Решение | Применение к проекту |
|---|---|---|
| — | Внешний реестр ADR не используется | Проектные решения принимаются в этом каталоге |

## Реестр ADR проекта

Решения оформляются отдельными файлами `<ADR-ID>.md` в этой директории и
заносятся в таблицу.

| ID | Решение | Статус | Дата | Область |
|---|---|---|---|---|
| `ADR-BIZ.INFRA.saas-deployment-strategy` | Принять поэтапную стратегию развёртывания: MVP — SaaS мультитенант в облаке (Yandex Cloud / AWS), Enterprise P2 — on-premise через Helm-чарты для Kubernetes, Scale P3 — приватное облако и гибридная модель. | ПРИНЯТО | 2025-03-15 | INFRA |
| `ADR-BIZ.PROCESS.decommission-notification-mandate` | Принять обязательную политику уведомлений с минимальными сроками (180/90/30 дней по сценарию), мультиканальной доставкой и контролем подтверждения получения <= 7 дней. | ПРИНЯТО | 2026-05-17 | PROCESS |
| `ADR-BIZ.PROCESS.vendor-retirement-notice-mandate` | Для managed/SaaS прекращения сервиса VEDO фиксирует срок уведомления 180 дней от даты персонального уведомления конкретного заказчика, а не от публичного объявления. | ПРИНЯТО | 2026-05-13 | PROCESS |
| `ADR-BIZ.SUP.credit-billing-model` | Внедрить AI Credits Billing System — компонент для управления биллингом AI Assistant, состоящий из следующих элементов: | ПРЕДЛОЖЕНО | 2026-07-15 | SUP |
| `ADR-DES.API.backward-compatibility-strategy` | Принять расширенную обратную совместимость API между мажорными версиями с периодом устаревания, а внутри одной мажорной версии — со строгой совместимостью. | ПРИНЯТО | 2026-05-10 | API |
| `ADR-DES.API.cypher-query-language-adoption` | Добавить CYPHER как второй язык запросов к графу знаний VEDO Core, наравне с SPARQL 1.1. | ПРИНЯТО | 2026-05-24 | API |
| `ADR-DES.API.deprecation-policy-strategy` | Внедрить единую политику deprecation API, основанную на RFC 8594 (Sunset header) и согласованную с существующими процессами VEDO. | ПРЕДЛОЖЕНО | 2026-07-16 | API |
| `ADR-DES.API.graphql-sparql-split-strategy` | Использовать GraphQL как основной API для навигации по графу онтологии, а SPARQL точка доступа — для аналитических запросов. | ПРИНЯТО | 2026-05-12 | API |
| `ADR-DES.API.llm-policy-router-strategy` | Внедрить LLM Policy Router — централизованный компонент на уровне API Gateway, реализующий всю логику принятия решений о маршрутизации LLM-запросов. | ПРЕДЛОЖЕНО | 2026-07-15 | API |
| `ADR-DES.API.organization-rest-endpoints` | Установить единый канонический REST-контракт для organization model, выровненный по GitLab /groups/:id/... и /projects/:id/.... Все write-операции идут через REST (см. ADR-DES.API.rest-graphql-mutation-boundary.md); GraphQL используется… | ПРИНЯТО | 2026-07-21 | API |
| `ADR-DES.API.protocol-stack-strategy` | Принять многоуровневый протокольный стек: gRPC для внутренних вызовов между сервисами, REST (JSON) для внешнего API, WebSocket для коллаборации в реальном времени, GraphQL для API навигации по графу клиентской части. | ПРИНЯТО | 2026-05-09 | API |
| `ADR-DES.API.rest-gitlab-alignment` | Принять GitLab-совместимую структуру REST API: все операции вложены под /projects/{pid}/. | ПРИНЯТО | 2026-08-01 | API |
| `ADR-DES.API.rest-graphql-mutation-boundary` | Установить жёсткую, обязательную границу протоколов: | ПРИНЯТО | 2026-07-21 | API |
| `ADR-DES.API.sparql-dos-protection` | Внедрить многоуровневую защиту SPARQL endpoint: | ПРЕДЛОЖЕНО | 2026-07-15 | API |
| `ADR-DES.API.sparql-query-language-strategy` | Использовать SPARQL 1.1 как язык аналитических семантических запросов к онтологии. Навигационные сценарии фронтенда выполняются через GraphQL. | ПРИНЯТО | 2026-05-12 | API |
| `ADR-DES.API.swagger-ui-dev-only-strategy` | Swagger UI встраивается в бинарник API Gateway как статические файлы (HTML/JS/CSS) через //go:embed и активируется исключительно в dev-окружении через переменную окружения ENABLESWAGGERUI=true. В staging и production окружениях переменна… | ПРИНЯТО | 2026-07-18 | API |
| `ADR-DES.API.unified-root-endpoint-adoption` | Все микросервисы VEDO Core должны иметь единый корневой эндпоинт /, возвращающий JSON с метаданными по унифицированной схеме: service, version, status, uptimeseconds, description и links. | ПРИНЯТО | 2026-05-13 | API |
| `ADR-DES.API.write-idempotency-strategy` | Сделать идемпотентность обязательной для критичных write операций (100%) и установить минимальное покрытие для всех production write endpoints (>= 99%) с блокировкой MR при нарушении порогов. | ПРИНЯТО | 2026-05-17 | API |
| `ADR-DES.API.write-path-invariant` | Принять write-path invariant как первоклассное архитектурное ограничение: НЕ существует пути мутации состояния онтологии вне конвейера версионирования. | ПРИНЯТО | 2026-08-01 | API |
| `ADR-DES.DATA.account-closure-retention-strategy` | Принять раздельную стратегию хранения данных после закрытия аккаунта в зависимости от юрисдикции клиента: GDPR (полное удаление по праву на забвение) и 152-ФЗ (обезличивание с более длительным хранением). | ПРИНЯТО | 2026-05-10 | DATA |
| `ADR-DES.DATA.config-overrides-retention-strategy` | ### A-01: Retention period - 90 дней - Базовый срок хранения overrides: 90 дней от harddeletedat. - Цель: дать окно восстановления для Enterprise (1-3 месяца) без избыточного долгосрочного хранения. | ПРЕДЛОЖЕНО | 2026-05-23 | DATA |
| `ADR-DES.DATA.decommission-archive-retention-strategy` | Установить обязательный состав decommission archive, сроки retention по категориям артефактов, SLA отзыва доступов и критерий завершения archivecomplete=true. | ПРИНЯТО | 2026-05-17 | DATA |
| `ADR-DES.DATA.decommission-export-format-strategy` | Принять стратегию экспорта в открытых форматах (Turtle, JSON-LD, JSON Lines, YAML) при выводе системы из эксплуатации без привязки к поставщику. | ПРИНЯТО | 2026-05-10 | DATA |
| `ADR-DES.DATA.mcp-audit-strategy` | Интегрировать аудит MCP в существующую инфраструктуру VEDO Core без создания новых компонентов: | ПРЕДЛОЖЕНО | 2026-07-15 | DATA |
| `ADR-DES.DATA.owl-validation-strategy` | Внедрить OWL Validation Pipeline — компонент для валидации OWL-онтологий. | ПРЕДЛОЖЕНО | 2026-07-15 | DATA |
| `ADR-DES.DATA.formal-rules-versioning` | Формальные правила Онтологии — версионируемая часть Онтологии (Коммит, дифф, откат), автор — онтолог-инженер, проверка детерминированная и только валидационная, без reasoner и вывода новых фактов. | ПРИНЯТО | 2026-12-19 | DATA |
| `ADR-DES.DATA.query-export-strategy` | Внедрить Query Export Service — лёгкий компонент в составе API Gateway для экспорта сохранённых запросов. | ПРЕДЛОЖЕНО | 2026-07-16 | DATA |
| `ADR-DES.DATA.secure-erase-responsibility-strategy` | Принять модель разделения ответственности за secure erase в зависимости от модели развёртывания: облачный провайдер для SaaS, VEDO по контракту для private cloud, заказчик для on-premise. | ПРИНЯТО | 2026-05-10 | DATA |
| `ADR-DES.DATA.storage-stack-strategy` | Принять стек хранения: Neo4j для графового хранилища (Triple Store), PostgreSQL + JSONB для Version Store, Redis Cluster для кэша и блокировок, RabbitMQ для очередей сообщений. | ПРИНЯТО | 2026-05-09 | DATA |
| `ADR-DES.DATA.uuid-identifiers-for-groups-projects-mandate` | Идентификаторы групп (groupid) и проектов (projectid) обязаны быть UUID v4 (RFC 4122). | ПРИНЯТО | 2026-07-23 | DATA |
| `ADR-DES.DOC.localization-language-policy` | Принять языковую политику: human-артефакты, документация, runbooks и материалы для заказчиков — на русском; UI — с i18n для многоязычных поставок; технические идентификаторы, API, error codes — на английском для точности и совместимости. | ПРИНЯТО | 2026-05-12 | DOC |
| `ADR-DES.INFRA.ai-orchestration-service-strategy` | Выделить AI-оркестрацию из API Gateway в отдельный микросервис ai-orchestration-service (Go) с gRPC-контрактом. | ПРЕДЛОЖЕНО | 2026-07-16 | INFRA |
| `ADR-DES.INFRA.airgap-offline-deployment-strategy` | Принять поддержку air-gapped развёртывания для on-premise установок — runtime services VEDO Core не должны требовать internet access. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.backup-policy-strategy` | Принять многоуровневую backup policy с раздельным retention, форматами и storage topology (3-2-1 стратегия) по типам данных. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.control-plane-isolation-strategy` | Разделить control plane и data plane на уровне deployment, сетевых политик и секретов; ввести out-of-band break-glass контур и межрегиональный failover control plane с RTO <= 15 минут. | ПРИНЯТО | 2026-05-17 | INFRA |
| `ADR-DES.INFRA.critical-alerts-strategy` | Принять четырёхуровневую модель алертов (P0 Critical, P1 High, P2 Warning, P3 Info) с заранее определёнными порогами, каналами оповещения и лимитами усталости. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.data-residency-region-strategy` | Принять стратегию «один код, разные регионы» — выбор региона является конфигурацией развёртывания, а не fork продукта. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.doc-extractor-service-strategy` | Внедрить document-extractor service — новый Python-микросервис для извлечения OWL-онтологии из документов, общающийся с ontology-service через gRPC. | ПРЕДЛОЖЕНО | 2026-07-16 | INFRA |
| `ADR-DES.INFRA.edge-region-failover-strategy` | Принять многоуровневую стратегию отказоустойчивости edge-компонентов и регионов: автоматический bypass для CDN/WAF/Edge, ручной failover между регионами по схеме active-warm standby, и обязательные chaos engineering тесты. | ПРИНЯТО | 2026-05-16 | INFRA |
| `ADR-DES.INFRA.emergency-kill-switch-strategy` | Основной аварийный выключатель — логический read-only mode L1: vedo-cli emergency readonly, API Gateway отклоняет mutating requests при сохранении read-доступа, целевое время активации ≤ 60 секунд через независимую management точку доступа. | ПРИНЯТО | 2026-05-13 | INFRA |
| `ADR-DES.INFRA.fault-tolerance-strategy` | Принять матрицу отказов сервисов с режимами деградации (read-only для Ontology Service, no commits для Versioning Service) и политику Circuit Breaker с фиксированными порогами failurethreshold и timeout. | ПРИНЯТО | 2025-03-15 | INFRA |
| `ADR-DES.INFRA.immutable-backup-strategy` | Минимальное требование: хотя бы одна backup-копия хранится в отдельном S3/MinIO-compatible bucket в другом регионе с изолированными credentials и WORM/Object Lock защитой. | ПРИНЯТО | 2026-05-13 | INFRA |
| `ADR-DES.INFRA.monolith-vs-microservices` | Декомпозировать VEDO Core на пять микросервисов по доменному принципу: Ontology Service (Rust), Versioning Service (Rust), Auth Service (Go), Metrics Service (Python) и API Gateway. | ПРИНЯТО | 2026-05-08 | INFRA |
| `ADR-DES.INFRA.ontology-publishing` | Ввести VEDO Publisher Service и отдельный read-only инстанс Neo4j для публичных снэпшотов онтологий. | ПРИНЯТО | 2026-05-13 | INFRA |
| `ADR-DES.INFRA.otel-observability-strategy` | Принять OpenTelemetry (сбор трейсов, метрик, логов) с Grafana Stack (Prometheus для метрик, Loki для логов, Tempo для трейсов, Grafana для дашбордов) как обязательный observability-стек базовой поставки VEDO Core. | ПРИНЯТО | 2026-05-09 | INFRA |
| `ADR-DES.INFRA.publishing-extension` | Расширить модель публикации: CQRS, бинарный access model, maintainer gate. | ПРИНЯТО | 2026-08-01 | INFRA |
| `ADR-DES.INFRA.recovery-objectives-mandate` | Принять целевые и предельные RTO по уровням критичности и RPO по типам данных: TBox 5 минут, ABox 15 минут, Version Store 1 час, LFS-объекты 24 часа. | ПРИНЯТО | 2025-03-15 | INFRA |
| `ADR-DES.INFRA.restore-drill-strategy` | Restore drill обязателен по двум триггерам: календарно — не реже одного раза в 30 дней, событийно — перед каждым production-релизом и после изменения backup policy, storage target или скриптов vedo-cli backup. | ПРИНЯТО | 2026-05-13 | INFRA |
| `ADR-DES.INFRA.support-metadata-isolation-strategy` | Принять принцип изоляции support metadata от tenant storage — четыре типа хранилищ (Support DB, WORM S3, Vault/KMS, опционально ITSM) с раздельными retention, RTO и access control, не зависящих от работоспособности tenant DB. | ПРИНЯТО | 2026-05-16 | INFRA |
| `ADR-DES.INFRA.sustainability-energy-efficiency-strategy` | Принять non-blocking sustainability strategy для VEDO Core с целевыми метриками энергоэффективности и архитектурными мерами по их достижению. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.telemetry-retention-strategy` | Принять многоуровневую retention policy для observability data с раздельным сроком хранения для audit logs, application logs, access logs, traces и metrics. | ПРИНЯТО | 2026-05-10 | INFRA |
| `ADR-DES.INFRA.vedo-cli-admin-boundary` | Зафиксировать vedo-cli как единую административную утилиту командной строки для экосистемы VEDO Core, ответственную за backup/restore, миграции, air-gap подготовку, операции с онтологиями, диагностику и управление тикетами поддержки. | ПРИНЯТО | 2026-05-12 | INFRA |
| `ADR-DES.INFRA.vedo-cli-diagnostics-entrypoint` | Решение не выделено в исходном ADR. | ПРИНЯТО | 2026-05-12 | INFRA |
| `ADR-DES.INTEGRATION.agent-model-access` | Внешний AI-агент получает read-only модель Онтологии (каркас, поиск, окрестность, фрагмент, версия/дифф) в пределах capability scope `read`; каждый ответ привязан к ветке/Коммиту и аудируется. | ПРИНЯТО | 2026-12-19 | INTEGRATION |
| `ADR-DES.INTEGRATION.mcp-server-query-adoption` | VEDO предоставляет MCP-сервер, реализующий Model Context Protocol, с инструментами для запросов к графу знаний. | ПРИНЯТО | 2026-05-24 | INTEGRATION |
| `ADR-DES.INTEGRATION.saga-pattern-strategy` | Использовать оркестрируемую Saga для двух операций, где распределённая консистентность действительно необходима: Rollback (откат коммита) и Import + Auto-Commit. API Gateway выступает оркестратором через CommandDispatcher с последователь… | ПРИНЯТО | 2026-05-13 | INTEGRATION |
| `ADR-DES.OPS.support-sla-and-escalation-strategy` | Принять многоуровневый support SLA с формальной матрицей эскалации и требованиями к P0 runbook, ориентированному на оператора без глубоких знаний системы. | ПРИНЯТО | 2026-05-12 | OPS |
| `ADR-DES.PROCESS.decommission-drill-strategy` | Ввести обязательные сценарии учений по выводу из эксплуатации с разделением ответственности: CI/CD Smoke-учения (DevOps VEDO, пустой tenant, ≤ 30 мин), внутренние P0/P1-учения (канонический профиль, ≤ 4 ч), приёмочные учения (администрат… | ПРИНЯТО | 2026-05-13 | PROCESS |
| `ADR-DES.PROCESS.deployment-integrity-strategy` | Каждый production deployment должен проходить автоматическую проверку целостности: CI/CD фиксирует expected artifact digest, 100% узлов возвращают фактический digest до переключения трафика, smoke test проходит на каждом узле, любое расх… | ПРИНЯТО | 2026-05-13 | PROCESS |
| `ADR-DES.PROCESS.deployment-strategy-policy` | Принять дифференцированную политику стратегий развёртывания: rolling update для dev, staging и production minor/patch; blue-green для production major updates (обязателен при достаточных ресурсах); canary — опционально для крупных инстал… | ПРИНЯТО | 2026-05-11 | PROCESS |
| `ADR-DES.PROCESS.gitlab-ci-cd-strategy` | Использовать GitLab CI как CI/CD платформу по умолчанию, поставляя .gitlab-ci.yml с обязательными стадиями: lint, test, build, docs, deploy-dev (автоматический), deploy-staging (ручной) и deploy-prod (ручной). | ПРИНЯТО | 2026-05-11 | PROCESS |
| `ADR-DES.PROCESS.gitops-helm-config-strategy` | Использовать GitOps с единым Helm chart и файлами values для каждого окружения: helm-chart/values.yaml (умолчания), k8s/dev/values.yaml, k8s/staging/values.yaml, k8s/prod/values.yaml; секреты передавать через masked-переменные GitLab CI/… | ПРИНЯТО | 2026-05-11 | PROCESS |
| `ADR-DES.PROCESS.incident-response-slo-strategy` | Установить обязательные пороги MTTA/MTTR/false-positive для P0/P1, ввести rolling 30d контроль и release/operational gates при систематическом нарушении порогов. | ПРИНЯТО | 2026-05-17 | PROCESS |
| `ADR-DES.PROCESS.major-version-migration-strategy` | Принять формальную процедуру миграции мажорной версии с обязательными фазами: карта миграции, резервное копирование перед миграцией, тестовая миграция, проверка целостности, согласование окна, проверка совместимости API, производственная… | ПРИНЯТО | 2026-05-10 | PROCESS |
| `ADR-DES.PROCESS.merge-request-strategy` | Ввести процесс Merge Request как обязательный механизм внесения изменений в защищённые ветки (main, release/). | ПРИНЯТО | 2026-05-16 | PROCESS |
| `ADR-DES.PROCESS.preprod-release-gates-strategy` | Ввести обязательные pre-prod категории проверок (smoke, security, performance, data integrity, compatibility) с hard-block порогами и запретом 100% rollout без PASS. | ПРИНЯТО | 2026-05-17 | PROCESS |
| `ADR-DES.PROCESS.rollback-data-strategy` | Принять двухуровневую стратегию rollback пользовательских данных: rollback кода без изменения данных при неизменной схеме БД и восстановление из pre-migration backup при изменении схемы в major версии. | ПРИНЯТО | 2026-05-10 | PROCESS |
| `ADR-DES.PROCESS.staged-rollout-auto-rollback-strategy` | Принять обязательную staged rollout policy для production: 0% -> 5% -> 25% -> 50% -> 100% с hard-threshold блокировкой перехода и автоматическим rollback при нарушении порогов качества. | ПРИНЯТО | 2026-05-17 | PROCESS |
| `ADR-DES.PROCESS.templates-via-forks` | Заменить концепцию Templates BC на Demos + Forks: | ПРИНЯТО | 2026-07-22 | PROCESS |
| `ADR-DES.SECURITY.agent-autonomy-boundary` | Автономия агента ограничена радиусом поражения: без человека только создание и наполнение в собственной песочнице; merge в песочнице выполняет `deterministic-gate` по структурной проверке; вне песочницы, принятие черновика, destructive-операции и публикация требуют человека. | ПРИНЯТО | 2026-12-19 | SECURITY |
| `ADR-DES.SECURITY.authorization-policy-gates-strategy` | Сделать authorization regression gates обязательными и блокирующими для production release: 0 критических дефектов, 100% покрытие обязательных негативных тестов, подпись policy bundles. | ПРИНЯТО | 2026-05-17 | SECURITY |
| `ADR-DES.SECURITY.break-glass-access-strategy` | Ввести три уровня break-glass доступа: L1 — Emergency Admin вне Keycloak с паролем, разделённым через Shamir Secret Sharing; L2 — offline recovery key для временного JWT; L3 — physical console или kubectl exec. | ПРИНЯТО | 2026-05-13 | SECURITY |
| `ADR-DES.SECURITY.cli-mfa-strategy` | Использовать Keycloak как единый IdP для MFA в vedo-cli, реализовав два режима аутентификации: | ПРИНЯТО | 2026-05-19 | SECURITY |
| `ADR-DES.SECURITY.data-transparency-strategy` | Дополнить существующую стратегию (llm-policy-router-strategy) четырьмя новыми элементами: | ПРЕДЛОЖЕНО | 2026-07-16 | SECURITY |
| `ADR-DES.SECURITY.destructive-command-guardrails` | Ввести закрытый перечень destructive-команд D1–D10 с четырьмя уровнями guardrails G1–G4: G1 — typed confirmation, G2 — environment guard + typed confirmation, G3 — MFA или second admin confirmation, G4 — cool-down + verification. | ПРИНЯТО | 2026-05-13 | SECURITY |
| `ADR-DES.SECURITY.emergency-policy-disable-strategy` | Утвердить global emergency disable policy с SLA активации <= 120 секунд, двойным подтверждением (Incident Commander + Security Lead), TTL <= 60 минут и обязательной post-disable валидацией. | ПРИНЯТО | 2026-05-17 | SECURITY |
| `ADR-DES.SECURITY.gitlab-like-organization-model` | Использовать GitLab-like модель организации: Group как контейнер команд, Project как единица доступа и версионирования; Ontology — содержимое Project (TBox/ABox, классы, свойства, индивиды, аксиомы), роли Viewer/Editor/Maintainer/Owner с… | ПРИНЯТО | 2026-05-13 | SECURITY |
| `ADR-DES.SECURITY.incident-secret-rotation-strategy` | Утвердить mandatory rotation SLA по категориям секретов (4/8/24 часа), с 100% охватом затронутых секретов и автоматическим отзывом старых значений. | ПРИНЯТО | 2026-05-17 | SECURITY |
| `ADR-DES.SECURITY.mfa-critical-ops-mandate` | MFA обязателен и не отключается для категорий A (необратимые destructive: backup delete, tenant purge, secure erase, decommission --purge-data) и B (критические state-changing: production restore, migration rollback); для категории C (ст… | ПРИНЯТО | 2026-05-13 | SECURITY |
| `ADR-DES.SECURITY.nl-query-opt-in-mandate` | Ввести обязательный opt-in для NL-режима в GUI Query Builder. MCP-сервер не требует opt-in. | ПРИНЯТО | 2026-05-24 | SECURITY |
| `ADR-DES.SECURITY.privileged-access-jit-pam-strategy` | Запретить standing access в production, внедрить JIT/PAM с TTL <= 60 минут, 100% session recording и phishing-resistant MFA (FIDO2/WebAuthn) для всех привилегированных ролей. | ПРИНЯТО | 2026-05-17 | SECURITY |
| `ADR-DES.SECURITY.prompt-injection-defense` | Внедрить многоуровневую защиту от промпт-инъекций: | ПРЕДЛОЖЕНО | 2026-07-15 | SECURITY |
| `ADR-DES.SECURITY.public-ontology-access` | Предоставить публичный просмотр опубликованных онтологий без аутентификации через Browse UI, который обращается к Public Browse API с изолированным read-only Neo4j. | ПРИНЯТО | 2026-05-13 | SECURITY |
| `ADR-DES.SECURITY.supply-chain-vulnerability-policy` | Принять единую политику управления уязвимостями цепочки поставок с блокирующими gates по severity, проверкой lockfile drift, формальным waiver-процессом, генерацией SBOM в формате CycloneDX и поддержкой offline-обновления advisory баз. | ПРИНЯТО | 2026-05-16 | SECURITY |
| `ADR-DES.UI.accessibility-manual-testing-strategy` | Для каждого релиза ввести закрытый перечень accessibility critical user scenarios A1–A12 с соответствующими пользовательскими историями US-a11y. (US-a11y.navigation.tree-reader, US-a11y.navigation.graph-fallback, US-a11y.search.fulltext-… | ПРИНЯТО | 2026-05-13 | UI |
| `ADR-DES.UI.ai-suggestion-ux-strategy` | Внедрить AI Suggestion Engine — компонент для генерации, управления и отображения AI-подсказок связей, состоящий из следующих элементов: | ПРЕДЛОЖЕНО | 2026-07-15 | UI |
| `ADR-DES.UI.dangerous-actions-recovery-strategy` | Моделировать каждое опасное действие как Command с обязательным dry-run preview и обратимым исполнением через единый Dangerous Action Flow. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.data-loss-prevention-strategy` | Использовать двухуровневую архитектуру защиты от потери данных: локальный Draft Store на клиентской части и подтверждённое server-side persistence через read-after-write. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.degraded-mode-ux-strategy` | Ввести обязательный degraded mode: сохранение read-only операций с измеримым SLO, блокировка write-path с детерминированным кодом ошибки и обязательным UI-баннером. | ПРИНЯТО | 2026-05-17 | UI |
| `ADR-DES.UI.design-system-contract` | Зафиксировать contract-first дизайн-систему: канонические артефакты `design/tokens.json`, `design/manifest.json`, `design/gui-tree.yaml`, `design/direction/`, `design/UI-ACCEPTANCE.md`; legacy-формат выводится из эксплуатации и архивируется после parity-аудита. | ПРИНЯТО | 2026-12-22 | UI |
| `ADR-DES.UI.design-system-customization-strategy` | Принять стратегию кастомизации UI по модели развёртывания: SaaS MVP — только светлая/тёмная тема, on-premise P2 — полная брендовая адаптация, приватное облако P3 — ограниченная кастомизация (цвета и логотип), SaaS Enterprise — по индивид… | ПРИНЯТО | 2026-05-18 | UI |
| `ADR-DES.UI.error-feedback-strategy` | Ввести единый структурированный error contract между серверной частью и клиентской частью с Error Presentation Layer для отображения. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.excel-import-strategy` | Внедрить Excel Import Pipeline — компонент для импорта Excel-файлов и преобразования их в OWL-онтологии, состоящий из следующих элементов: | ПРЕДЛОЖЕНО | 2026-07-15 | UI |
| `ADR-DES.UI.import-export-safety-strategy` | Разделить import/export конвейер на четыре стадии: parse → dry-run plan → apply as versioned batch → report artifact. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.incident-communication-sla-strategy` | Утвердить обязательный incident communication SLA: первый апдейт <= 10 минут, далее обновления каждые 15/30 минут для P0/P1, и публикация RCA в фиксированные сроки. | ПРИНЯТО | 2026-05-17 | UI |
| `ADR-DES.UI.merge-request-review-ui-strategy` | Зафиксировать GitLab/GitHub-подобный UI review-цикла онтологий: контекст ревизии с read-only снимками, диалог коммита с proposal branch, страницу Merge Request с Semantic Diff, Checks и approvals, а также Inbox, command palette, History, Overview и Releases. | ПРЕДЛОЖЕНО | 2026-12-22 | UI |
| `ADR-DES.UI.navigation-state-strategy` | Разделить domain data state и navigation/UI state через Navigation State Store с URL/session persistence. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.ontology-mental-model-strategy` | Ввести Ontology UI Type System — единый слой presentation metadata для онтологических типов и связей. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.public-landing-architecture` | Публичный лендинг VEDO Hub развёртывается в существующем сервисе publish-browse-ui как отдельное лёгкое Vue 3 приложение за nginx, изолированное от основного frontend. Данные для демо-онтологий поступают через public-browse-api (Rust, gR… | ПРЕДЛОЖЕНО | 2026-08-01 | UI |
| `ADR-DES.UI.usability-release-gates-strategy` | Расширить конвейер релиза отдельным Usability Gate, агрегирующим автоматические UX smoke tests, ручной checklist и summary usability-study. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.ux-delight-implementation-strategy` | Принять Delight-by-default implementation strategy: UX Delight реализуется как системный слой интерфейса с обязательными runtime-бюджетами, общими interaction-паттернами и релизной приоритизацией P0/P1/P2. | ПРИНЯТО | 2026-05-23 | UI |
| `ADR-DES.UI.version-context-visibility-strategy` | Ввести клиентской части Version Context Provider как обязательный контекст приложения и связать его с read model Versioning Service. | ПРИНЯТО | 2026-05-10 | UI |
| `ADR-DES.UI.wcag-accessibility-strategy` | Принять WCAG 2.1 Level AA как целевой уровень для MVP (обновление с Level A). Пять категорий критических сценариев обязаны соответствовать Level AA на момент релиза MVP: | ПРИНЯТО | 2026-05-17 | UI |
| `ADR-IMPL.DATA.support-db-sync-strategy` | ### A-01: Transactional Outbox для event-driven синхронизации - Изменения tenant-метаданных (create tenant, delete tenant, change SLA, change owner) пишутся в tenantoutbox в той же транзакции, что и изменение в tenant DB. - События имеют… | ПРЕДЛОЖЕНО | 2026-05-23 | DATA |
| `ADR-IMPL.INFRA.docker-adoption` | Контейнеризировать все сервисы в Docker, используя docker-compose для локальной разработки и тестирования. | ПРИНЯТО | 2026-05-09 | INFRA |
| `ADR-IMPL.INTEGRATION.commenting-service-architecture` | Создать Commenting Service как отдельный микросервис вместо Collaboration Service. | ПРИНЯТО | 2026-05-18 | INTEGRATION |
| `ADR-IMPL.OPS.ticket-management-system-architecture` | Принять единую подсистему управления тикетами VEDO Core как отдельный операционный контур с единым хранилищем, единым жизненным циклом и обязательной трассируемостью каждого изменения состояния. | ПРИНЯТО | 2026-05-18 | OPS |
| `ADR-IMPL.PROCESS.c4-notation-adoption` | Использовать C4 notation (Context, Container, Component, Code) для документирования архитектуры с рендерингом через Mermaid C4 диаграммы. | ПРИНЯТО | 2026-05-09 | PROCESS |
| `ADR-IMPL.PROCESS.deployment-checklist-mandate` | Принцип: "Deployment requires explicit risk visibility before execution" — ни один production deploy не выполняется без заполненного и утверждённого checklist. | ПРИНЯТО | 2026-05-17 | PROCESS |
| `ADR-IMPL.PROCESS.repository-layout-strategy` | Принять monorepo-стратегию для всех сервисов VEDO Core и хранить их в одном репозитории в структуре services/. | ПРИНЯТО | 2026-05-19 | PROCESS |
| `ADR-IMPL.PROCESS.ui-design-pencil-adoption` | Принять Pencil.dev как единый инструмент для создания wireframes, прототипов и дизайн-спецификаций. | ЗАМЕНЕНО | 2026-05-09 | PROCESS |
| `ADR-IMPL.SECURITY.bola-bfla-negative-tests-mandate` | Принцип: "Zero trust for object-level authorization testing" — каждый endpoint с объектными ID должен иметь negative-тест, доказывающий, что доступ без прав возвращает 403. | ПРИНЯТО | 2026-05-16 | SECURITY |
| `ADR-IMPL.SECURITY.parser-query-fuzz-gates-mandate` | Внедрить трёхуровневую защиту: шлюзы фаззинг- и нагрузочного тестирования в CI (обнаружение регрессий до релиза), защиту во время выполнения в промышленной среде (ограничение ущерба) и наблюдаемость (выявление атак в реальном времени). К… | ПРИНЯТО | 2026-05-17 | SECURITY |
| `ADR-IMPL.SECURITY.vedo-cli-credentials-strategy` | Принять цепочку разрешения credentials с приоритетом: HashiCorp Vault → AWS Secrets Manager → переменные окружения → plain-text файл (аварийный fallback). | ПРИНЯТО | 2026-05-18 | SECURITY |
| `ADR-IMPL.STACK.antora-docs-adoption` | Использовать Antora как основной генератор сайта документации: документация пишется на AsciiDoc (русский язык), хранится по подходу docs-as-code в docs/antora/, собирается в статический сайт и может поставляться без внешних зависимостей… | ПРИНЯТО | 2026-05-11 | STACK |
| `ADR-IMPL.STACK.lefthook-adoption` | Использовать Lefthook 2.1.x как единый менеджер Git-хуков для pre-commit и pre-push проверок в монорепозитории VEDO Core. | ПРИНЯТО | 2026-12-21 | STACK |
| `ADR-IMPL.STACK.api-gateway-go-strategy` | Реализовать API Gateway на Go. | ПРЕДЛОЖЕНО | 2026-07-14 | STACK |
| `ADR-IMPL.STACK.auth-service-go-strategy` | Реализовать Auth Service на Go с простыми HTTP-обработчиками и JWT-библиотеками. | ПРИНЯТО | 2026-05-09 | STACK |
| `ADR-IMPL.STACK.frontend-vue-strategy` | Использовать Vue 3 (Composition API, TypeScript) с Apollo Client для управления состоянием на основе GraphQL. | ПРИНЯТО | 2026-05-09 | STACK |
| `ADR-IMPL.STACK.metrics-python-strategy` | Реализовать Metrics Service на Python с FastAPI, pandas и prometheusclient. | ПРИНЯТО | 2026-05-09 | STACK |
| `ADR-IMPL.STACK.microservice-language-stack-strategy` | Принять единый принцип выбора стека: - CPU-bound сервисы: Rust - I/O-bound сервисы с большим количеством соединений: Go - I/O-bound CRUD/integration сервисы: Go - Аналитика/ETL: Python - Frontend: Vue 3 + TypeScript | ПРИНЯТО | 2026-05-19 | STACK |
| `ADR-IMPL.STACK.ontology-rust-strategy` | Реализовать Ontology Service на Rust с tokio async runtime и async-graphql. | ПРИНЯТО | 2026-05-09 | STACK |
| `ADR-IMPL.STACK.port-mapping-strategy` | Принять единую стратегию портов для Docker Compose контуров (local dev, CI, staging): - host port равен container port по умолчанию; - исключение допускается только при документированном конфликте (как для Grafana 3001:3000); - внешне пу… | ПРИНЯТО | 2026-05-19 | STACK |
| `ADR-IMPL.STACK.public-browse-api-rust-strategy` | Реализовать Public Browse API на Rust, в одном cargo workspace с Ontology Service и Versioning Service. | ПРЕДЛОЖЕНО | 2026-07-14 | STACK |
| `ADR-IMPL.STACK.publisher-rust-strategy` | Реализовать Publisher Service на Rust, в едином cargo workspace с Ontology Service, Versioning Service и Public Browse API. | ПРЕДЛОЖЕНО | 2026-07-14 | STACK |
| `ADR-IMPL.STACK.ticket-service-go-strategy` | Реализовать Ticket Service на Go. | ПРЕДЛОЖЕНО | 2026-07-14 | STACK |
| `ADR-IMPL.STACK.ticketing-language-strategy` | Принять смешанную языковую стратегию для подсистемы тикетов: - Go — для API сервиса тикетов, слушателя телеметрии, синхронизатора и модуля уведомлений. - Python — для классификатора (правила, нормализация, опциональное подключение модели). | ПРИНЯТО | 2026-05-18 | STACK |
| `ADR-IMPL.STACK.vedo-cli-framework-strategy` | Принять cobra (github.com/spf13/cobra) как фреймворк для построения команд vedo-cli. | ПРИНЯТО | 2026-05-19 | STACK |
| `ADR-IMPL.STACK.vedo-cli-language-strategy` | Принять Go как язык реализации vedo-cli. | ПРИНЯТО | 2026-05-18 | STACK |
| `ADR-IMPL.STACK.version-control-rust-strategy` | Реализовать Versioning Service на Rust с тем же async runtime, что и Ontology Service. | ПРИНЯТО | 2026-05-09 | STACK |
| `ADR-IMPL.SUP.ticket-operations-channels` | 1. В v1.0 операторские действия по тикетам выполняются через vedo-cli. 2. Админский интерфейс поддержки в VEDO GUI не реализуется (no duplicate admin GUI). 3. GitLab Issues остаётся внутренним контуром компании для доработок и исправлени… | ПРИНЯТО | 2026-05-24 | SUP |
| `ADR-IMPL.UI.volt-vs-primevue-vs-vuetify` | Выбрать Volt — официальную надстройку над PrimeVue с подходом "source-available" и стилизацией через Tailwind CSS. | ПРИНЯТО | 2026-05-22 | UI |

## Правила именования файлов

Файлы именуются по шаблону `<ADR-ID>.md`, где `ADR-ID` — уникальный
идентификатор решения.

**Формат идентификатора:**
```text
ADR-<LEVEL>.<AREA>.<semantic-tag>
```

Где:
- `LEVEL` = `BIZ` | `DES` | `IMPL` — бизнес- / проектные / реализационные решения
- `AREA` = `API` | `DATA` | `INFRA` | `SECURITY` | `UI` | `PROCESS` | `INTEGRATION` | `STACK` | `OPS` | `DOC`
- `semantic-tag` — короткая англоязычная метка в kebab-case (2–5 слов), отражающая суть выбора

## Структура ADR

Каждый ADR (шаблон — [_template.md](_template.md)) содержит обязательные поля:

- **Статус:** `[ЧЕРНОВИК | ПРЕДЛОЖЕНО | ПРИНЯТО | УСТАРЕЛО | ЗАМЕНЕНО]`
- **Дата:** `ГГГГ-ММ-ДД`
- **Контекст:** описание контекста проблемы
- **Требование-источник:** ссылки на ID требований (`vision.md`, `BR-*`, `UC-*`, NFR); для as-is решений — evidence-пути в коде и C4-модель
- **Решение:** краткое описание выбора (соответствует semantic-tag)
- **Рассмотренные альтернативы:** перечисление вариантов (если применимо)
- **Последствия:** положительные и отрицательные последствия + способы смягчения

## Паттерны semantic-tag

| Паттерн | Описание | Пример |
|---------|----------|--------|
| `-vs-` / `-vs-...-vs-` | Выбор между альтернативами | `postgres-vs-mysql` |
| `-or-` | Равнозначные варианты | `redis-or-memcached` |
| `-tradeoff` | Компромисс между качествами | `latency-vs-consistency-tradeoff` |
| `-adoption` | Внедрение технологии без альтернатив | `kubernetes-adoption` |
| `-mandate` | Вынужденное решение | `gdpr-mandate` |
| `-strategy` / `-approach` / `-pattern` | Выбор подхода | `cache-strategy`, `saga-pattern` |
| `-evolution` / `-migration` | Изменение существующего | `microservices-evolution` |
| `-scope` / `-boundary` | Определение границ | `context-boundary` |

## Правила

1. **Уникальность ID** — каждый ADR-ID уникален в рамках каталога и не пересекается с ID внешних реестров.
2. **LEVEL соответствует типу решения**: `BIZ` — бизнес, `DES` — проектные, `IMPL` — реализационные.
3. **Максимальная длина semantic-tag** — 40 символов.
4. **Запрещены пробелы** в ID — только дефисы и точки.
5. **Перед созданием нового ADR** проверьте существующие ADR и применяемые внешние решения на пересечение темы; при расхождении с внешним решением — сначала изменение во внешнем реестре, затем фиксация исключения в ADR проекта со ссылкой на ID внешнего решения.
6. **Изменения принятых ADR** оформляются через обновление статуса (заменено/устарело) и создание нового ADR.

## Референсы

- [ADR](../../.ai-factory/references/adr.md) — формат Nygard, статусы, supersede.
- [Markdown](../../.ai-factory/references/markdown.md) — разметка записей.

## Связанные артефакты

- [Видение продукта](../vision.md) — функции VF*, MVP и границы проекта (§2.7)
- [Глоссарий](../glossary.md) — терминология предметной области
- [Известные проблемы (KI)](../known-issues.md) — расхождения реализации и модели, архитектурные пробелы
- C4-модель: [README](../c4/README.md) — контекст, контейнеры, компоненты
- [Бизнес-правила](../business-rules/README.md) — правила `BR-*`, на которые ссылаются ADR
- [Прецеденты использования](../use-cases/README.md) · [Функциональные требования](../fun-req/README.md) · [Нефункциональные требования](../nonfun-req/README.md)
- [Домен](../domain/README.md) · [Контракты](../contracts/README.md) · [Контроль качества (QA)](../qa/README.md)
