# language: ru
# Роль: Пользователь
# Ценность: Сравнение двух версий онтологии через diff
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.migration.transfer-and-diff-ontologies-via-cli
# Класс: to be
# События: MigrationApplied

@US-admin.migration.diff @UC-admin.migration.transfer-and-diff-ontologies-via-cli @P1 @admin @migration

Функция: US-admin.migration.diff Сравнение двух версий онтологии через diff

  Предыстория:
    Дано администратор онтологий имеет доступ к двум версиям онтологии

  Сценарий: Администратор сравнивает версии онтологии
    Дано существует файл "production.ttl"
    И существует файл "staging.ttl"
    Когда администратор выполняет команду "vedo-cli ontology diff --left production.ttl --right staging.ttl"
    Тогда vedo-cli показывает добавленные сущности
    И vedo-cli показывает удалённые сущности
    И vedo-cli показывает изменённые сущности
    И неожиданные удаления требуют явного подтверждения перед import в production
