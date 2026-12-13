# language: ru
# Роль: Администратор
# Ценность: Создание точки доступа и привязка хранилища
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.system.manage-platform-configuration
# Класс: to be
# События: не заданы

@US-admin.endpoints.create-bind @UC-admin.system.manage-platform-configuration @P1 @admin @endpoints

Функция: US-admin.endpoints.create-bind Создание точки доступа и привязка хранилища

  Предыстория:
    Дано пользователь аутентифицирован как "Администратор"

  Сценарий: Администратор создаёт точку доступа и привязывает хранилище
    Дано существует хранилище "PostgreSQL Store" типа "postgresql_jsonb"
    Когда администратор создаёт точку доступа "Production"
    И привязывает хранилище "PostgreSQL Store" к точке доступа "Production"
    Тогда точка доступа "Production" создана
    И хранилище привязано к точке доступа "Production"
    И объекты точки доступа "Production" сохраняются в PostgreSQL
