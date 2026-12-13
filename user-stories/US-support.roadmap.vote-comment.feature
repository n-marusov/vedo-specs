# language: ru
# Роль: Пользователь
# Ценность: Голосование и комментарии в публичном roadmap
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF12
# Анализ-UC: UC-support.roadmap.vote-and-comment-roadmap-items
# Класс: to be
# События: не заданы

@US-support.roadmap.vote-comment @UC-support.roadmap.vote-and-comment-roadmap-items @P2 @support @roadmap

Функция: US-support.roadmap.vote-comment Голосование и комментарии в публичном roadmap

  Предыстория:
    Дано опубликован публичный roadmap VEDO Core

  Сценарий: Пользователь голосует за feature и оставляет комментарий
    Когда пользователь открывает карточку feature "Advanced SPARQL templates"
    И голосует за feature
    И добавляет комментарий с обоснованием
    Тогда система учитывает голос
    И комментарий отображается в обсуждении roadmap
