# language: ru
# Роль: Пользователь
# Ценность: Создание коммита с клавиатуры
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF3.1
# Анализ-UC: UC-git.commits.manage-commit-history
# Класс: to be
# События: не заданы

@US-a11y.versioning.create-commit @UC-git.commits.manage-commit-history @P1 @a11y @versioning

Функция: US-a11y.versioning.create-commit Создание коммита с клавиатуры

  Предыстория:
    Дано пользователь использует keyboard-only навигацию
    И в рабочей ветке есть изменения

  Сценарий: Пользователь создает коммит с сообщением
    Когда пользователь открывает форму коммита
    И вводит commit message
    И подтверждает создание коммита через Enter
    Тогда система создает коммит
    И screen reader объявляет успешный результат
