# language: ru
# Роль: Пользователь
# Ценность: Экспорт production ontology в staging
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.migration.transfer-and-diff-ontologies-via-cli
# Класс: to be
# События: MigrationApplied

@US-admin.migration.transfer-staging @UC-admin.migration.transfer-and-diff-ontologies-via-cli @P1 @admin @migration

Функция: US-admin.migration.transfer-staging Экспорт production ontology в staging

  Предыстория:
    Дано администратор онтологий имеет доступ к окружениям "production" и "staging"

  Сценарий: Администратор переносит ontology из production в staging
    Когда администратор выполняет команду "vedo-cli ontology export --env production --format turtle --canonical --output ontology.ttl"
    Тогда vedo-cli создаёт canonical Turtle export
    И production остаётся неизменным
    Когда администратор выполняет команду "vedo-cli ontology import --env staging --input ontology.ttl"
    Тогда ontology загружена в staging
    И изменения не влияют на живую production-систему
