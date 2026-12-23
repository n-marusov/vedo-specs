# language: ru
# Роль: Пользователь
# Ценность: Создание класса через REST API
# Приоритет: P1
# Канал: API
# Ключевая функция: VF6.1
# Анализ-UC: UC-api.integration.integrate-through-platform-apis
# Класс: to be
# События: не заданы

@US-api.classes.create-rest @UC-api.integration.integrate-through-platform-apis @P1 @api @classes

Функция: US-api.classes.create-rest Создание класса через REST API

  Предыстория:
    Дано разработчик имеет доступ к REST API VEDO
    И открыта онтология "test"

  Сценарий: Разработчик создаёт класс через REST API
    Дано API-ключ имеет права "Editor"
    Когда разработчик отправляет POST-запрос на "/api/v1/ontologies/test/classes"
    И тело запроса содержит label "Vehicle"
    И тело запроса содержит parents "owl:Thing"
    Тогда API возвращает HTTP 201 Created
    И тело ответа содержит id "Vehicle"
    И класс "Vehicle" создан в онтологии

  Сценарий: API отклоняет запрос без аутентификации
    Дано API-запрос не содержит JWT-токен
    Когда разработчик отправляет POST-запрос на "/api/v1/ontologies/test/classes"
    Тогда API возвращает HTTP 401 Unauthorized
    И тело ответа содержит "Authentication required"
