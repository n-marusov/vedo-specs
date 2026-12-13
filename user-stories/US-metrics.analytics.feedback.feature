# language: ru
# Роль: Пользователь
# Ценность: Анализ дашборда обратной связи
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF7
# Анализ-UC: UC-support.feedback.review-feedback-analytics
# Класс: to be
# События: не заданы

@US-metrics.analytics.feedback @UC-support.feedback.review-feedback-analytics @P2 @metrics @analytics

Функция: US-metrics.analytics.feedback Анализ дашборда обратной связи

  Предыстория:
    Дано в системе накоплены тикеты и in-app отзывы за период

  Сценарий: Product Manager анализирует тренды обратной связи
    Когда Product Manager открывает дашборд обратной связи
    Тогда система показывает классификацию отзывов по категориям
    И отображает тренды удовлетворенности и топ проблем
    И данные доступны для приоритезации roadmap
