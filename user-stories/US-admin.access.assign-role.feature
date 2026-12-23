# language: ru
# Роль: Owner
# Ценность: Owner назначает пользователю роль Editor
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF17.4
# Анализ-UC: UC-admin.access.manage-membership-and-permissions
# Класс: to be
# События: не заданы

@US-admin.access.assign-role @UC-admin.access.manage-membership-and-permissions @P0 @admin @access

Функция: US-admin.access.assign-role Owner назначает пользователю роль Editor

  Предыстория:
    Дано пользователь аутентифицирован как "Owner"
    И существует онтология "CustomerOntology"

  Сценарий: Owner назначает пользователю роль Editor
    Дано пользователь "Bob" зарегистрирован в Keycloak
    Когда Owner открывает управление участниками онтологии "CustomerOntology"
    И добавляет пользователя "Bob"
    И назначает роль "Editor"
    И сохраняет изменения
    Тогда пользователь "Bob" может редактировать классы в "CustomerOntology"
    И пользователь "Bob" не получает прав Owner

  Сценарий: Система запрещает управление членством без роли Owner
    Дано пользователь "Carol" имеет роль "Maintainer" в онтологии "CustomerOntology"
    Когда пользователь "Carol" пытается добавить пользователя "Bob" в онтологию "CustomerOntology"
    Тогда API возвращает HTTP 403 Forbidden
    И тело ответа содержит "Owner role required for membership management"

  Сценарий: Система запрещает действие без роли Editor
    Дано пользователь "Bob" имеет роль "Viewer" в онтологии
    Когда пользователь "Bob" отправляет DELETE-запрос на "/api/v1/classes/Person"
    Тогда API возвращает HTTP 403 Forbidden
    И тело ответа содержит "Insufficient permissions: Editor role required"
