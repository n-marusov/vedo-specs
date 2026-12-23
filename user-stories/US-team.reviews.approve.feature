# language: ru
# Роль: Пользователь
# Ценность: Ревью Merge Request перед слиянием
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF13.2, VF3.3
# Анализ-UC: UC-team.reviews.review-merge-request
# Класс: to be
# События: не заданы

@US-team.reviews.approve @UC-team.reviews.review-merge-request @P1 @team @reviews

Функция: US-team.reviews.approve Ревью Merge Request перед слиянием

  Предыстория:
    Дано пользователи "Alice" и "Bob" аутентифицированы как "Инженер знаний"
    И открыта онтология "Project"

  Сценарий: Ревьюер одобряет Merge Request
    Дано пользователь "Alice" создала ветку "feature/person-updates"
    И пользователь "Alice" изменила класс "Person" в своей ветке
    И пользователь "Alice" создала Merge Request в ветку "main"
    Когда пользователь "Bob" открывает Merge Request
    И просматривает семантический diff
    И нажимает "Approve"
    Тогда статус Merge Request становится "Approved"
    И Merge Request готов к слиянию

  Сценарий: Система помечает Merge Request как конфликтный
    Дано пользователь "Alice" создала Merge Request из ветки "feature/person-updates" в "main"
    И в ветке "main" есть несовместимые изменения того же класса "Person"
    Когда пользователь "Alice" запускает слияние Merge Request
    Тогда система показывает сообщение "Merge conflict detected"
    И Merge Request остаётся открытым до разрешения конфликта
