# language: ru
# Роль: Пользователь
# Ценность: Навигация по графу через screen reader (fallback)
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF1.1
# Анализ-UC: UC-browse.tree.view-ontology-tree-and-graph
# Класс: to be
# События: не заданы

@US-a11y.navigation.graph-fallback @UC-browse.tree.view-ontology-tree-and-graph @P0 @a11y @navigation

Функция: US-a11y.navigation.graph-fallback Навигация по графу через screen reader (fallback)

  Предыстория:
    Дано пользователь использует screen reader
    И открыта онтология "TestOntology"

  Сценарий: Пользователь screen reader переключает классы на графе
    Когда граф отображается
    Тогда screen reader корректно читает элементы графа
    И пользователь может переключаться между классами на графе
