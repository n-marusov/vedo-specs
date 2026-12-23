# language: ru
# Роль: Пользователь
# Ценность: Управление webhook-подписками и доставка событий
# Приоритет: P1
# Канал: API
# Ключевая функция: VF6.3
# Анализ-UC: UC-api.webhooks.manage-subscriptions-and-delivery
# Класс: to be
# События: не заданы

@US-api.webhooks.manage @UC-api.webhooks.manage-subscriptions-and-delivery @P1 @api @webhooks

Функция: US-api.webhooks.manage Управление webhook-подписками и доставка событий

  Предыстория:
    Дано разработчик аутентифицирован в API

  Сценарий: Разработчик получает webhook при событии изменения
    Когда разработчик создает webhook-подписку на событие "class.updated"
    И в онтологии происходит обновление класса
    Тогда система отправляет HTTP POST на подписанный endpoint
    И фиксирует результат доставки
