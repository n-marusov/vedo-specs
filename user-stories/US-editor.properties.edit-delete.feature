# language: ru
# Роль: Инженер знаний
# Ценность: Редактирование и удаление ObjectProperty и DatatypeProperty
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF2
# Анализ-UC: UC-editor.properties.manage-property-lifecycle
# Класс: to be
# События: не заданы

@US-editor.properties.edit-delete @UC-editor.properties.manage-property-lifecycle @P0 @editor @properties

Функция: US-editor.properties.edit-delete Редактирование и удаление ObjectProperty и DatatypeProperty

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний редактирует ObjectProperty
    Дано существует ObjectProperty "hasChild" с domain "Person" и range "Person"
    Когда пользователь изменяет domain "hasChild" на "Animal"
    И изменяет характеристику на "transitive"
    И сохраняет изменения
    Тогда система обновляет ObjectProperty "hasChild"
    И domain "hasChild" теперь "Animal"
    И характеристика "transitive" активна

  Сценарий: Инженер знаний редактирует DatatypeProperty
    Дано существует DatatypeProperty "age" с domain "Person" и xsd:type "integer"
    Когда пользователь изменяет xsd:type "age" на "string"
    И сохраняет изменения
    Тогда система обновляет DatatypeProperty "age"
    И xsd:type "age" теперь "string"

  Сценарий: Инженер знаний удаляет свойство
    Дано существует ObjectProperty "obsoleteRelation"
    Когда пользователь удаляет свойство "obsoleteRelation"
    Тогда система удаляет "obsoleteRelation"
    И свойство не отображается в списке свойств

  Сценарий: Система предупреждает при удалении используемого свойства
    Дано существует ObjectProperty "hasParent"
    И свойство "hasParent" используется классами "Person" и "Animal"
    Когда пользователь пытается удалить "hasParent"
    Тогда система показывает предупреждение "Property 'hasParent' is in use by 2 classes"
    И запрашивает подтверждение
