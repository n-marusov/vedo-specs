# language: ru
# Роль: Инженер знаний
# Ценность: Добавление rdfs:label на нескольких языках
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF2
# Анализ-UC: UC-editor.properties.manage-ontology-annotations
# Класс: to be
# События: не заданы

@US-editor.annotations.add-label @UC-editor.properties.manage-ontology-annotations @P1 @editor @annotations

Функция: US-editor.annotations.add-label Добавление rdfs:label на нескольких языках

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний добавляет многоязычные label
    Дано существует класс "Product"
    Когда пользователь открывает класс "Product" для редактирования
    И вводит rdfs:label "Товар" с языком "ru"
    И вводит rdfs:label "Product" с языком "en"
    И сохраняет изменения
    Тогда при выборе языка "ru" отображается "Товар"
    И при выборе языка "en" отображается "Product"
    И экспорт Turtle содержит языковые теги "@ru" и "@en"
