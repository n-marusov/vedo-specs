# language: ru
# Роль: Пользователь
# Ценность: Диагностика инцидента по trace_id
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-diagnostics.trace.diagnose-incident-by-trace-id
# Класс: to be
# События: IncidentDiagnosed

@US-diagnostics.trace.diagnose @UC-diagnostics.trace.diagnose-incident-by-trace-id @P0 @diagnostics @trace

Функция: US-diagnostics.trace.diagnose Диагностика инцидента по trace_id

  Предыстория:
    Дано инженер поддержки имеет доступ к observability stack
    И Grafana Tempo, Loki и Prometheus доступны

  Сценарий: Инженер поддержки локализует ошибку по trace_id
    Дано инженер поддержки получил trace_id "abc123" из P0-алерта
    Когда инженер поддержки выполняет команду "vedo-cli diagnose trace --id abc123"
    Тогда инструмент загружает trace из Tempo
    И показывает span с ошибкой
    И загружает связанные логи из Loki
    И отображает метрики CPU, memory, latency и error rate за время инцидента
    И инженер поддержки получает данные для сокращения MTTD
