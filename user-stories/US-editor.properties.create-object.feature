# language: ru
# Роль: Инженер знаний
# Ценность: Создание ObjectProperty с domain и range
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF2
# Анализ-UC: UC-editor.properties.manage-property-lifecycle
# Класс: to be
# События: не заданы

@US-editor.properties.create-object @UC-editor.properties.manage-property-lifecycle @P0 @editor @properties

Функция: US-editor.properties.create-object Создание ObjectProperty с domain и range

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний создаёт ObjectProperty между классами
    Дано существует класс "Person"
    И существует класс "Organization"
    Когда пользователь создаёт свойство типа "ObjectProperty"
    И вводит наименование "РаботаетВ"
    И устанавливает domain "Person"
    И устанавливает range "Organization"
    И сохраняет свойство
    Тогда свойство "РаботаетВ" создано
    И свойство отображается в списке свойств класса "Person"
    И для индивидов класса "Person" можно выбрать индивид класса "Organization"
