# language: ru
# Роль: Пользователь
# Ценность: Создание ObjectProperty с клавиатуры
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF2.2
# Анализ-UC: UC-editor.properties.manage-property-lifecycle
# Класс: to be
# События: не заданы

@US-a11y.properties.create-object @UC-editor.properties.manage-property-lifecycle @P1 @a11y @properties

Функция: US-a11y.properties.create-object Создание ObjectProperty с клавиатуры

  Предыстория:
    Дано пользователь использует keyboard-only навигацию
    И открыта онтология "TestOntology"

  Сценарий: Пользователь создаёт ObjectProperty без мыши
    Когда пользователь открывает форму создания свойства
    И выбирает тип "ObjectProperty"
    И заполняет Domain и Range через клавиатурный autocomplete
    И устанавливает характеристики свойства
    И сохраняет свойство
    Тогда система валидирует заполненные поля
    И сообщения об ошибках доступны для screen reader
    И свойство создано при успешной валидации
