# language: ru
# Роль: Пользователь
# Ценность: Подготовка air-gapped package
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.airgap.prepare-air-gapped-package-via-cli
# Класс: to be
# События: не заданы

@US-admin.airgap.prepare @UC-admin.airgap.prepare-air-gapped-package-via-cli @P1 @admin @airgap

Функция: US-admin.airgap.prepare Подготовка air-gapped package

  Предыстория:
    Дано DevOps имеет доступ к сборочному окружению VEDO Core

  Сценарий: DevOps готовит offline-пакет для изолированной среды
    Когда DevOps выполняет команду "vedo-cli airgap prepare --output ./dist/airgap"
    Тогда пакет содержит container images
    И пакет содержит Helm charts
    И пакет содержит offline documentation
    И пакет содержит checksums и default configuration
    Когда DevOps выполняет команду "vedo-cli airgap verify ./dist/airgap"
    Тогда проверка подтверждает полноту пакета
    И проверка подтверждает отсутствие runtime-зависимости от public internet
