# language: ru
# Роль: Инженер знаний
# Приоритет: P1
# Канал: Mixed
# Класс: as is
# Источник: VF1; specs/qa/README.md
@TC-api.sparql.execute @P1 @e2e @api @sparql @US-api.sparql.execute @REQ-FR-api.contract.rest-gitlab-alignment

Функция: TC-api.sparql.execute Выполнение SPARQL и CYPHER запросов

  Сценарий: Разработчик выполняет SPARQL SELECT и CYPHER MATCH запросы
    Дано разработчик имеет доступ к REST API VEDO
    И онтология "test" содержит классы "Person" и "Organization"
    Когда разработчик отправляет SPARQL SELECT запрос
    Тогда ответ содержит результаты в табличном формате
    Когда разработчик отправляет CYPHER MATCH запрос
    Тогда ответ содержит результаты в едином формате
    И каждый результат содержит execution_time_ms и triple_count

  Сценарий: API отклоняет мутирующий SPARQL запрос
    Дано разработчик имеет доступ к REST API VEDO
    Когда разработчик отправляет SPARQL INSERT запрос
    Тогда API возвращает HTTP 400
    И ответ содержит код ошибки "GATEWAY-QUERY-READONLY"

  Сценарий: API отклоняет запрос с некорректным синтаксисом
    Дано разработчик имеет доступ к REST API VEDO
    Когда разработчик отправляет SPARQL запрос с неверным синтаксисом
    Тогда API возвращает HTTP 400
    И ответ содержит код ошибки

  Сценарий: API возвращает 401 без аутентификации
    Дано API-запрос не содержит JWT-токен
    Когда разработчик отправляет SPARQL запрос
    Тогда API возвращает HTTP 401 Unauthorized
