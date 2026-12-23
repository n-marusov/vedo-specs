# language: ru
# Роль: Пользователь
# Ценность: Просмотр истории коммитов и diff с клавиатуры
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF3.4
# Анализ-UC: UC-git.commits.manage-commit-history
# Класс: to be
# События: не заданы

@US-a11y.versioning.commit-history @UC-git.commits.manage-commit-history @P1 @a11y @versioning

Функция: US-a11y.versioning.commit-history Просмотр истории коммитов и diff с клавиатуры

  Предыстория:
    Дано пользователь использует screen reader
    И открыта онтология "TestOntology" с историей коммитов

  Сценарий: Пользователь screen reader просматривает diff
    Когда пользователь открывает историю коммитов
    И выбирает два коммита для сравнения
    Тогда diff отображается в текстовом представлении
    И screen reader объявляет добавленные, удалённые и изменённые сущности
