# language: ru
# Роль: Пользователь
# Ценность: Добавление комментария к Merge Request с упоминанием коллеги
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF5
# Анализ-UC: UC-team.comments.discuss-merge-request-changes
# Класс: to be
# События: CommentAdded

@US-team.comments.mention @UC-team.comments.discuss-merge-request-changes @P1 @team @comments

Функция: US-team.comments.mention Добавление комментария к Merge Request с упоминанием коллеги

  Предыстория:
    Дано пользователи "Alice" и "Bob" аутентифицированы как "Инженер знаний"
    И открыта онтология "Project"

  Сценарий: Рецензент добавляет комментарий с упоминанием
    Дано пользователь "Alice" создала Merge Request из ветки "feature/person-updates" в "main"
    Когда пользователь "Bob" открывает Merge Request
    И вводит комментарий "@Alice нужно добавить свойство 'Дата рождения'"
    И отправляет комментарий
    Тогда комментарий отображается у Merge Request
    И комментарий содержит автора "Bob" и timestamp
    И пользователь "Alice" получает уведомление об упоминании
