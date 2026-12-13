# language: ru
# Роль: Пользователь
# Ценность: LLM-рекомендации по устранению инцидента
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-diagnostics.trace.diagnose-incident-by-trace-id
# Класс: to be
# События: IncidentDiagnosed

@US-diagnostics.trace.llm-recommend @UC-diagnostics.trace.diagnose-incident-by-trace-id @P1 @diagnostics @trace

Функция: US-diagnostics.trace.llm-recommend LLM-рекомендации по устранению инцидента

  Предыстория:
    Дано инженер поддержки имеет доступ к observability stack
    И LLM diagnostics включён политикой окружения

  Сценарий: Инженер поддержки получает рекомендации по инциденту
    Дано инженер поддержки получил trace_id "abc123" из алерта
    Когда инженер поддержки выполняет команду "vedo-cli diagnose trace --id abc123 --recommend"
    Тогда vedo-cli маскирует секреты и PII в диагностическом контексте
    И вызывает LLM для анализа ошибки
    И показывает конкретные рекомендации и команды устранения
