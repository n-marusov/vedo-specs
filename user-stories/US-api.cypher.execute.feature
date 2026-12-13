# language: ru
# Роль: Пользователь
# Ценность: Выполнение CYPHER MATCH запроса через API
# Приоритет: P1
# Канал: API
# Ключевая функция: VF16
# Анализ-UC: UC-browse.search.execute-sparql-query-through-gui
# Класс: to be
# События: не заданы

@US-api.cypher.execute @UC-browse.search.execute-sparql-query-through-gui @P1 @api @cypher

Функция: US-api.cypher.execute Выполнение CYPHER MATCH запроса через API

  Предыстория:
    Дано разработчик имеет доступ к REST API VEDO
    И онтология "test" содержит классы и индивиды

  Сценарий: Разработчик выполняет CYPHER MATCH запрос
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/cypher"
    И тело запроса: { "query": "MATCH (n) RETURN n LIMIT 10" }
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит "results" с массивом строк
    И ответ содержит execution_time_ms и triple_count

  Сценарий: API отклоняет CYPHER запрос на запись
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/cypher"
    И тело запроса: { "query": "CREATE (n:Test {id: 'x'})" }
    Тогда API возвращает HTTP 400 Bad Request
    И тело ответа содержит код "GATEWAY-QUERY-READONLY"

  Сценарий: API отклоняет некорректный CYPHER синтаксис
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/cypher"
    И тело запроса: { "query": "MATCH INVALID SYNTAX" }
    Тогда API возвращает HTTP 400 Bad Request
    И тело ответа содержит код ошибки

  Сценарий: API возвращает 401 без аутентификации
    Дано API-запрос не содержит JWT-токен
    Когда разработчик отправляет POST-запрос на "/api/v1/cypher"
    Тогда API возвращает HTTP 401 Unauthorized
