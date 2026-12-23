# language: ru
# Роль: Пользователь
# Ценность: Создание класса через screen reader
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF2.1
# Анализ-UC: UC-editor.classes.manage-class-lifecycle
# Класс: to be
# События: не заданы

@US-a11y.classes.create-reader @UC-editor.classes.manage-class-lifecycle @P0 @a11y @classes

Функция: US-a11y.classes.create-reader Создание класса через screen reader

  Предыстория:
    Дано пользователь использует screen reader
    И открыта онтология "TestOntology"

  Сценарий: Пользователь screen reader создаёт класс
    Когда пользователь активирует кнопку "Создать класс"
    Тогда screen reader объявляет открытие формы создания
    Когда пользователь заполняет поле Label
    И заполняет поле Comment
    И выбирает родительский класс из autocomplete с клавиатуры
    И сохраняет класс
    Тогда система создаёт класс
    И screen reader объявляет подтверждение создания
    И класс отображается в дереве под выбранным родителем
