# language: ru
# Роль: Пользователь
# Ценность: Использование OpenAPI/Swagger для тестирования API
# Приоритет: P0
# Канал: API
# Ключевая функция: VF6.4
# Анализ-UC: UC-api.docs.view-openapi-specification
# Класс: to be
# События: не заданы

@US-api.docs.openapi @UC-api.docs.view-openapi-specification @P0 @api @docs

Функция: US-api.docs.openapi Использование OpenAPI/Swagger для тестирования API

  Предыстория:
    Дано опубликована актуальная OpenAPI спецификация

  Сценарий: Интегратор находит endpoint и выполняет тестовый вызов
    Когда интегратор открывает Swagger UI
    И выбирает endpoint создания класса
    И отправляет тестовый запрос
    Тогда система показывает структуру запроса и ответа
    И тестовый вызов выполняется по спецификации
