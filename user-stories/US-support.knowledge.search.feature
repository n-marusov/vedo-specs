# language: ru
# Роль: Пользователь
# Ценность: Поиск решения в базе знаний и FAQ
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF12
# Анализ-UC: UC-support.knowledge.search-knowledge-base-and-faq
# Класс: to be
# События: не заданы

@US-support.knowledge.search @UC-support.knowledge.search-knowledge-base-and-faq @P1 @support @knowledge

Функция: US-support.knowledge.search Поиск решения в базе знаний и FAQ

  Предыстория:
    Дано база знаний и FAQ опубликованы

  Сценарий: Пользователь находит инструкцию без обращения в поддержку
    Когда пользователь вводит поисковый запрос "как восстановить backup"
    Тогда система показывает релевантные статьи
    И пользователь открывает инструкцию и выполняет шаги
