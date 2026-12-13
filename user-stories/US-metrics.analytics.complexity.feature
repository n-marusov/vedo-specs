# language: ru
# Роль: Пользователь
# Ценность: Просмотр графиков сложности онтологии
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF7
# Анализ-UC: UC-metrics.analytics.view-ontology-complexity-trends
# Класс: to be
# События: не заданы

@US-metrics.analytics.complexity @UC-metrics.analytics.view-ontology-complexity-trends @P2 @metrics @analytics

Функция: US-metrics.analytics.complexity Просмотр графиков сложности онтологии

  Предыстория:
    Дано в системе собрана история метрик онтологии "EnterpriseOntology"

  Сценарий: Пользователь анализирует тренды сложности
    Когда пользователь открывает раздел аналитики сложности
    И выбирает период "последние 30 дней"
    Тогда система отображает графики глубины, ветвления и количества orphan-классов
    И пользователь видит изменение метрик по времени
