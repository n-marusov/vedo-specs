# language: ru
# Роль: Пользователь
# Ценность: Ограничение видимости комментариев по правам доступа
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF5
# Анализ-UC: UC-team.comments.enforce-comment-visibility-by-access
# Класс: to be
# События: CommentAdded

@US-team.comments.visibility @UC-team.comments.enforce-comment-visibility-by-access @P0 @team @comments

Функция: US-team.comments.visibility Ограничение видимости комментариев по правам доступа

  Предыстория:
    Дано комментарии привязаны к сущности "Class:SensitiveAsset"
    И пользователь "viewer-user" не имеет прав чтения этой сущности

  Сценарий: Система скрывает комментарии при недостатке прав
    Когда пользователь "viewer-user" запрашивает комментарии к "Class:SensitiveAsset"
    Тогда система возвращает отказ доступа
    И комментарии и действия над ними не отображаются пользователю
