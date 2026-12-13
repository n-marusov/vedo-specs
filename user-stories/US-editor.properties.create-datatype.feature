# language: ru
# Роль: Инженер знаний
# Ценность: Создание DatatypeProperty с XSD-типом
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF2
# Анализ-UC: UC-editor.properties.manage-property-lifecycle
# Класс: to be
# События: не заданы

@US-editor.properties.create-datatype @UC-editor.properties.manage-property-lifecycle @P0 @editor @properties

Функция: US-editor.properties.create-datatype Создание DatatypeProperty с XSD-типом

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний создаёт DatatypeProperty для класса
    Дано существует класс "Person"
    Когда пользователь создаёт свойство типа "DatatypeProperty"
    И вводит наименование "ФИО"
    И устанавливает range "xsd:string"
    И устанавливает minCardinality "1"
    И сохраняет свойство
    Тогда свойство "ФИО" создано как обязательное
    И при создании индивида класса "Person" поле "ФИО" обязательно для заполнения
