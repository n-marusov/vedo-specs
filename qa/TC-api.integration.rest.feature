# language: ru
# Роль: Инженер знаний
# Приоритет: P1
# Канал: Mixed
# Класс: as is
# Источник: VF1; specs/qa/README.md
@TC-api.integration.rest @P1 @e2e @api @integration @US-api.ontologies.read-rest @REQ-FR-api.contract.rest-gitlab-alignment

Функция: TC-api.integration.rest Интеграция через REST API

  Сценарий: Внешняя система создаёт онтологию и подписывается на изменения
    Дано внешняя система имеет API-ключ с правами "Editor"
    Когда система отправляет POST-запрос на "/api/v1/ontologies"
    И тело запроса содержит name "ProductCatalog"
    Тогда API возвращает HTTP 201 Created
    И онтология "ProductCatalog" создана
    Когда система настраивает webhook на URL "https://webhook.site/vedo-events"
    И подписывается на события "class.created" и "class.updated"
    И создаёт класс "Product" через REST API
    Тогда webhook-сервер получает уведомление о создании класса
    Когда система экспортирует онтологию через REST API в формате Turtle
    Тогда ответ содержит Turtle-сериализацию онтологии
