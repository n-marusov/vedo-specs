# language: ru
# Роль: Пользователь
# Ценность: Выполнение SPARQL SELECT запроса через API
# Приоритет: P1
# Канал: API
# Ключевая функция: VF16
# Анализ-UC: UC-browse.search.execute-sparql-query-through-gui
# Класс: to be
# События: не заданы

@US-api.sparql.execute @UC-browse.search.execute-sparql-query-through-gui @P1 @api @sparql

Функция: US-api.sparql.execute Выполнение SPARQL SELECT запроса через API

  Предыстория:
    Дано разработчик имеет доступ к REST API VEDO
    И онтология "test" содержит классы и свойства

  Сценарий: Разработчик выполняет SPARQL SELECT запрос
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/sparql"
    И тело запроса: { "query": "SELECT ?s ?p ?o WHERE { ?s ?p ?o } LIMIT 10" }
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит "results" с массивом строк
    И ответ содержит execution_time_ms и triple_count

  Сценарий: API отклоняет SPARQL INSERT запрос
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/sparql"
    И тело запроса: { "query": "INSERT DATA { <urn:a> <urn:b> <urn:c> }" }
    Тогда API возвращает HTTP 400 Bad Request
    И тело ответа содержит код "GATEWAY-QUERY-READONLY"

  Сценарий: API отклоняет некорректный SPARQL синтаксис
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет POST-запрос на "/api/v1/sparql"
    И тело запроса: { "query": "SELECT INVALID SYNTAX" }
    Тогда API возвращает HTTP 400 Bad Request
    И тело ответа содержит код ошибки

  Сценарий: API возвращает 401 без аутентификации
    Дано API-запрос не содержит JWT-токен
    Когда разработчик отправляет POST-запрос на "/api/v1/sparql"
    Тогда API возвращает HTTP 401 Unauthorized
