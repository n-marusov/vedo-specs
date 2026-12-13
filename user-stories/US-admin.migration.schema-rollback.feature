# language: ru
# Роль: Пользователь
# Ценность: Миграция схемы Neo4j/PostgreSQL с rollback
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.migration.apply-migrations-with-rollback-via-cli
# Класс: to be
# События: MigrationApplied

@US-admin.migration.schema-rollback @UC-admin.migration.apply-migrations-with-rollback-via-cli @P0 @admin @migration

Функция: US-admin.migration.schema-rollback Миграция схемы Neo4j/PostgreSQL с rollback

  Предыстория:
    Дано DevOps имеет административные права на окружение "production"
    И существует verified pre-migration backup

  Сценарий: DevOps выполняет миграцию и откатывает её при ошибке
    Дано подготовлены идемпотентные миграции Neo4j и PostgreSQL
    Когда DevOps выполняет команду "vedo-cli migrate apply --version 2.0.0"
    Тогда система применяет миграции Neo4j и PostgreSQL
    И система выполняет integrity checks после миграции
    И результат фиксируется в audit log
    Когда проверка миграции завершается ошибкой
    Тогда DevOps выполняет команду "vedo-cli migrate rollback --to pre-migration"
    И система восстанавливается из pre-migration backup
    И post-restore verification подтверждает целостность
