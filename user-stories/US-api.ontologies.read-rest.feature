# language: ru
# Роль: Пользователь
# Ценность: Чтение списка онтологий, классов, свойств и индивидов через REST API
# Приоритет: P1
# Канал: API
# Ключевая функция: VF6.1
# Анализ-UC: UC-api.integration.integrate-through-platform-apis
# Класс: to be
# События: не заданы

@US-api.ontologies.read-rest @UC-api.integration.integrate-through-platform-apis @P1 @api @ontologies

Функция: US-api.ontologies.read-rest Чтение списка онтологий, классов, свойств и индивидов через REST API

  Предыстория:
    Дано разработчик имеет доступ к REST API VEDO
    И существует онтология "test" с классами, свойствами и индивидами

  Сценарий: Разработчик получает список онтологий
    Дано API-ключ имеет права "Viewer"
    Когда разработчик отправляет GET-запрос на "/api/v1/ontologies"
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит массив онтологий
    И каждый элемент содержит id, title и counts

  Сценарий: Разработчик получает классы онтологии
    Дано онтология "test" содержит классы "Person" и "Organization"
    Когда разработчик отправляет GET-запрос на "/api/v1/ontologies/test/classes"
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит классы "Person" и "Organization"
    И ответ содержит пагинацию

  Сценарий: Разработчик получает детали класса с иерархией
    Дано существует класс "Student" с родителем "Person"
    Когда разработчик отправляет GET-запрос на "/api/v1/ontologies/test/classes/Student"
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит id, label, ancestors и descendants

  Сценарий: Разработчик получает индивидов класса
    Дано существует класс "Person" с 5 индивидами
    Когда разработчик отправляет GET-запрос на "/api/v1/ontologies/test/individuals?class_id=Person"
    Тогда API возвращает HTTP 200 OK
    И тело ответа содержит массив индивидов
    И ответ содержит total = 5

  Сценарий: REST API возвращает 401 без аутентификации
    Дано API-запрос не содержит JWT-токен
    Когда разработчик отправляет GET-запрос на "/api/v1/ontologies"
    Тогда API возвращает HTTP 401 Unauthorized
