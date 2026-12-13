# language: ru
# Роль: Пользователь
# Ценность: Отправка in-app feedback и NPS
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF12
# Анализ-UC: UC-support.feedback.submit-in-app-feedback-and-nps
# Класс: to be
# События: не заданы

@US-support.feedback.in-app-nps @UC-support.feedback.submit-in-app-feedback-and-nps @P1 @support @feedback

Функция: US-support.feedback.in-app-nps Отправка in-app feedback и NPS

  Предыстория:
    Дано пользователь работает в интерфейсе VEDO Core

  Сценарий: Пользователь отправляет отзыв через in-app виджет
    Когда пользователь открывает виджет "Оставить отзыв"
    И вводит текст обратной связи
    И отправляет форму
    Тогда система сохраняет отзыв
    И прикладывает контекст URL, действия и trace_id

  Сценарий: Пользователь отправляет оценку NPS
    Когда система показывает форму NPS
    И пользователь выбирает оценку и комментарий
    Тогда система сохраняет NPS-ответ
