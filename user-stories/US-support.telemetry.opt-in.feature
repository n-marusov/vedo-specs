# language: ru
# Роль: Пользователь
# Ценность: Управление opt-in телеметрии использования
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF12
# Анализ-UC: UC-support.telemetry.manage-usage-telemetry-opt-in
# Класс: to be
# События: не заданы

@US-support.telemetry.opt-in @UC-support.telemetry.manage-usage-telemetry-opt-in @P2 @support @telemetry

Функция: US-support.telemetry.opt-in Управление opt-in телеметрии использования

  Предыстория:
    Дано пользователь имеет доступ к настройкам телеметрии tenant

  Сценарий: Администратор отключает сбор телеметрии
    Когда администратор открывает настройки телеметрии
    И переключает режим на "off"
    Тогда система прекращает сбор usage-метрик для tenant
    И сохраняет статус согласия
