workspace "VEDO Hub" "Многопользовательская платформа редактирования онтологий с Git-подобным версионированием." {

    model {
        user = person "Инженер знаний" "Проектирует и редактирует онтологии, ведёт ветки и коммиты."
        architect = person "ИТ-архитектор" "Моделирует структуры, проверяет согласованность."
        analyst = person "Бизнес-аналитик" "Создаёт глоссарии и таксономии, использует NLP→OWL и импорт."
        developer = person "Разработчик интеграций" "Интегрирует онтологии через REST/GraphQL."
        devops = person "DevOps-инженер" "Разворачивает, бэкапит, диагностирует инциденты."
        support = person "Инженер поддержки" "Обрабатывает тикеты и инциденты по SLA."

        vedo = softwareSystem "VEDO Hub" "Социальный хаб онтологий и инфраструктурный слой." {
            spa = container "Web UI" "Vue 3, TypeScript" "Редактор TBox/ABox, граф, комментарии, администрирование."
            browseUi = container "Public Browse UI" "Vue 3, nginx" "Публичный просмотр опубликованных онтологий."
            docs = container "Antora Docs" "Node 22 / Antora 3.1, nginx" "Статический сайт документации из пяти компонентов, тема Lattice, внутренний порт 8080."
            gateway = container "API Gateway" "Go, gin" "Единая точка входа, JWT, маршрутизация, rate limit."
            ontology = container "Ontology Service" "Rust, Actix-web" "CRUD графа, TBox/ABox, валидация, Neo4j."
            versioning = container "Versioning Service" "Rust, Tokio" "Коммиты, ветки, semantic diff, history/blame, read-only ревизии, экспорт ревизий, merge requests." {
                semanticDiff = component "Semantic Diff Engine" "Rust" "Группирует изменения по сущностям, поддерживает фильтры и base/target."
                historyBlame = component "History & Blame" "Rust" "История сущности, Blame аксиом и последние изменения из коммитов."
                recentChanges = component "Recent Changes" "Rust" "Лента последних изменений с фильтрами по сущности, операции и периоду."
                revisionAccess = component "Read-only Revision Access" "Rust" "Разрешает ветки/теги/коммиты в read-only снимок без изменения рабочей ветки."
                revisionExport = component "Revision Export" "Rust" "Экспортирует выбранную ревизию в Turtle/RDF через read-only снимок."
            }
            publisher = container "Publisher Service" "Rust, Actix-web" "Снимки и публикация в serving-store."
            publicApi = container "Public Browse API" "Rust" "Read-only API опубликованных онтологий."
            auth = container "Auth Service" "Go" "Keycloak-интеграция, membership, capability scopes."
            commenting = container "Commenting Service" "Go" "Комментарии и обсуждения."
            metrics = container "Metrics Service" "Python, FastAPI" "Метрики онтологий, телеметрия, feedback."
            extractor = container "Document Extractor" "Python" "Извлечение OWL из документов через LLM."
            ai = container "AI Orchestration Service" "Go" "Политики LLM, шаблоны, аудит, HITL."
            tickets = container "Ticket Services" "Go" "ticket-api, notifier, sync, classifier, telemetry listener."
            cli = container "vedo-cli" "Go" "Backup/restore, миграции, диагностика, air-gap."
            llmShared = container "LLM Shared Library" "Go" "Провайдеры, ретраи, OTEL, лимиты."

            neo4j = container "Neo4j" "Neo4j 5" "Граф онтологий (TBox/ABox)."
            servingNeo4j = container "Serving Neo4j" "Neo4j 5, read-only" "Опубликованные снимки для public-browse."
            postgres = container "PostgreSQL" "PostgreSQL 15 + JSONB" "Версии, коммиты, membership, аудит, тикеты."
            redis = container "Redis" "Redis 7" "Кэш, блокировки, rate limit."
            rabbitmq = container "RabbitMQ" "RabbitMQ 3" "Доменные события между сервисами."
            storage = container "Object Storage" "S3-совместимое" "Экспорт, документы, backup-артефакты."

            spa -> gateway "REST/GraphQL, WebSocket" "HTTPS"
            browseUi -> publicApi "read-only" "HTTPS"
            gateway -> ontology "gRPC" "repository operations"
            gateway -> versioning "gRPC" "commits/branches/MR/history/revisions/export"
            gateway -> historyBlame "gRPC" "history, recent changes, revision context"
            gateway -> recentChanges "gRPC" "recent changes"
            gateway -> revisionExport "gRPC" "export selected revision"
            gateway -> auth "gRPC" "membership, tokens"
            gateway -> commenting "gRPC" "comments"
            gateway -> metrics "REST" "metrics/telemetry"
            gateway -> ai "REST" "LLM operations"
            gateway -> tickets "REST" "support"
            gateway -> docs "Antora documentation" "HTTP /api/v1/documentation/"
            versioning -> ontology "gRPC" "apply delta"
            publisher -> servingNeo4j "write snapshot" "Bolt"
            publicApi -> servingNeo4j "read" "Bolt"
            ontology -> neo4j "Bolt"
            versioning -> postgres "SQL"
            semanticDiff -> postgres "SQL" "diff data"
            historyBlame -> postgres "SQL" "history/blame"
            historyBlame -> semanticDiff "diff details"
            recentChanges -> postgres "SQL" "commit activity"
            revisionAccess -> postgres "SQL" "revision refs"
            revisionAccess -> historyBlame "revision context"
            revisionExport -> revisionAccess "snapshot"
            revisionExport -> storage "write export" "S3"
            auth -> postgres "SQL"
            commenting -> postgres "SQL"
            metrics -> postgres "SQL"
            extractor -> ai "gRPC" "LLM policy"
            ai -> llmShared "in-process"
            cli -> postgres "SQL"
            cli -> neo4j "Bolt"
            spa -> rabbitmq "events" "AMQP"
            ontology -> rabbitmq "events" "AMQP"
            versioning -> rabbitmq "events" "AMQP"
            metrics -> rabbitmq "events" "AMQP"
            gateway -> redis "cache/locks" "RESP"
            gateway -> storage "exports" "S3"
        }

        keycloak = softwareSystem "Keycloak" "OIDC/OAuth2, роли, федерация идентичности." {
            tags "External"
        }
        llm = softwareSystem "LLM Providers" "OpenAI-совместимый API, Anthropic." {
            tags "External"
        }
        doi = softwareSystem "DOI Registry" "Присвоение DOI опубликованным онтологиям." {
            tags "External"
        }
        pager = softwareSystem "PagerDuty/Opsgenie" "Эскалация P0/P1." {
            tags "External"
        }
        observability = softwareSystem "Observability Stack" "Prometheus, Grafana, Loki, Tempo." {
            tags "External"
        }

        analyst -> spa "работает" "HTTPS"
        architect -> spa "работает" "HTTPS"
        developer -> gateway "интегрирует" "HTTPS"
        devops -> cli "эксплуатирует" "CLI"
        support -> tickets "ведёт тикеты" "HTTPS"
            spa -> keycloak "OIDC login" "HTTPS"
        auth -> keycloak "OIDC" "HTTPS"
        ai -> llm "LLM calls" "HTTPS"
        extractor -> llm "LLM calls" "HTTPS"
        publisher -> doi "register DOI" "HTTPS"
        tickets -> pager "escalate" "HTTPS"
        vedo -> observability "metrics/logs/traces" "OTLP"

        views {
            systemContext vedo "systemContext" {
                include *
                autolayout lr
            }

            container vedo "container" {
                include *
                autolayout lr
            }

            component gateway "gatewayComponent" {
                include *
                autolayout tb
            }

            component versioning "versioningComponent" {
                include *
                autolayout tb
            }

            deployment vedo "deployment" {
                include *
                autolayout lr
            }

            styles {
                element "Person" {
                    shape Person
                    background "#08427b"
                    color "#ffffff"
                }
                element "External" {
                    background "#999999"
                    color "#ffffff"
                }
                element "Container" {
                    background "#438dd5"
                    color "#ffffff"
                }
                element "Database" {
                    shape Cylinder
                    background "#2e6b8a"
                    color "#ffffff"
                }
            }
        }
    }
}