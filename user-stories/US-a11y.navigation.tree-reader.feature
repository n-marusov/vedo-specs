# language: ru
# Роль: Пользователь
# Ценность: Навигация по дереву классов через screen reader
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF1.1
# Анализ-UC: UC-browse.tree.view-ontology-tree-and-graph
# Класс: to be
# События: не заданы

@US-a11y.navigation.tree-reader @UC-browse.tree.view-ontology-tree-and-graph @P0 @a11y @navigation

Функция: US-a11y.navigation.tree-reader Навигация по дереву классов через screen reader

  Предыстория:
    Дано пользователь использует screen reader
    И открыта онтология "TestOntology" с вложенными классами

  Сценарий: Пользователь screen reader навигируется по дереву
    Когда фокус находится на дереве классов
    Тогда screen reader объявляет текущий выбранный класс, его уровень вложенности и состояние (свёрнут/развёрнут)
    Когда пользователь раскрывает узел дерева
    Тогда screen reader объявляет дочерние классы
    И фокус перемещается на первый дочерний класс
