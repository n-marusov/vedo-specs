// Шаблон C4-модели в Structurizr DSL (EKAS: C4 + Structurizr DSL).
// Контракт каталога: specs/c4/_contract.yaml; README: specs/c4/README.md;
// протокол: specs/AGENTS.md.
//
// Замените плейсхолдеры в кавычках <...> значениями проекта.
// Источник истины архитектурной модели — этот файл; PNG/SVG/UI — экспорт CI.
// Теги: External — внешняя система; planned/target — целевое состояние.

workspace "<Название проекта>" "<Краткое описание системы>" {

    model {
        // --- Акторы ---------------------------------------------------------
        operator = person "<Роль пользователя>" "<Что делает в системе>"

        // --- Система в фокусе ----------------------------------------------
        system = softwareSystem "<Система в фокусе>" "<Назначение системы>" {
            // --- Контейнеры -------------------------------------------------
            api = container "<API>" "<Назначение>" "Go, REST" "Container"
            worker = container "<Обработчик>" "<Назначение>" "Go" "Container"
            database = container "<Хранилище>" "<Назначение>" "PostgreSQL" "Container,Database"

            api -> worker "<Команда>" "внутренний вызов"
            worker -> database "<Чтение/запись>" "SQL"
        }

        // --- Внешние системы -----------------------------------------------
        external = softwareSystem "<Внешняя система>" "<Назначение>" "External"

        // --- Связи ----------------------------------------------------------
        operator -> api "<Действие>" "HTTPS/JSON"
        api -> external "<Вызов>" "HTTPS/JSON"
    }

    views {
        systemContext system "context" {
            include *
            autolayout lr
        }

        container system "containers" {
            include *
            autolayout lr
        }

        // Component View добавляйте только для сложных контейнеров:
        // component api "components-api" {
        //     include *
        //     autolayout lr
        // }

        // Deployment View добавьте при необходимости:
        // deployment system "deployment" {
        //     environment "Production" {
        //         include *
        //     }
        // }

        styles {
            element "Person" {
                shape Person
            }
            element "External" {
                background "#999999"
                color "#ffffff"
            }
            element "Database" {
                shape Cylinder
            }
            element "planned" {
                opacity 60
            }
        }
    }
}
