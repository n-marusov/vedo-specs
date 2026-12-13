# language: ru
# Роль: Инженер знаний
# Ценность: Установка и изменение значений свойств индивида
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF4
# Анализ-UC: UC-abox.individuals.manage-individual-lifecycle
# Класс: to be
# События: не заданы

@US-abox.individuals.edit-property-values @UC-abox.individuals.manage-individual-lifecycle @P1 @abox @individuals

Функция: US-abox.individuals.edit-property-values Установка и изменение значений свойств индивида

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний устанавливает значение DatatypeProperty
    Дано существует класс "Person" с DatatypeProperty "fullName"
    И существует индивид "person-001" класса "Person"
    Когда пользователь открывает карточку индивида "person-001"
    И устанавливает "fullName" = "Иванов Иван"
    И сохраняет изменения
    Тогда система сохраняет значение "fullName" = "Иванов Иван" для "person-001"
    И значение отображается в карточке индивида

  Сценарий: Инженер знаний изменяет значение ReferenceProperty
    Дано существует класс "Person" с ObjectProperty "worksFor"
    И существует индивид "person-001" класса "Person"
    И существует индивид "org-001" класса "Organization"
    Когда пользователь изменяет "worksFor" на "org-001"
    Тогда система обновляет ссылку "worksFor" на "org-001"
    И связь отображается в графе

  Сценарий: Инженер знаний удаляет значение свойства
    Дано существует индивид "person-001" со значением "email" = "test@example.com"
    Когда пользователь удаляет значение свойства "email"
    Тогда система удаляет значение "email" для "person-001"
    И свойство "email" отображается как пустое

  Сценарий: Система проверяет xsd-тип при установке значения
    Дано существует DatatypeProperty "age" с xsd:type "integer"
    Когда пользователь устанавливает "age" = "not-a-number"
    Тогда система показывает ошибку "Value must be of type integer"
    И значение не сохраняется
