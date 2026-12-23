# language: ru
# Роль: Пользователь
# Ценность: Закрытие аккаунта через typed confirmation с клавиатуры
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF17.4
# Анализ-UC: UC-admin.access.manage-membership-and-permissions
# Класс: to be
# События: не заданы

@US-a11y.account.close-confirm @UC-admin.access.manage-membership-and-permissions @P1 @a11y @account

Функция: US-a11y.account.close-confirm Закрытие аккаунта через typed confirmation с клавиатуры

  Предыстория:
    Дано пользователь использует keyboard-only навигацию

  Сценарий: Пользователь с моторными нарушениями закрывает аккаунт
    Когда пользователь открывает настройки аккаунта
    И активирует процедуру закрытия аккаунта
    Тогда система запрашивает typed confirmation
    Когда пользователь вводит подтверждение с клавиатуры
    И подтверждает действие
    Тогда система выполняет закрытие аккаунта
    И screen reader объявляет статус операции
