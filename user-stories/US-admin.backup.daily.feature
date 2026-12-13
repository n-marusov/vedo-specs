# language: ru
# Роль: Пользователь
# Ценность: Ежедневный автоматический backup всей онтологии
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF9
# Анализ-UC: UC-admin.backup.manage-backup-and-restore-via-cli
# Класс: to be
# События: BackupCreated

@US-admin.backup.daily @UC-admin.backup.manage-backup-and-restore-via-cli @P0 @admin @backup

Функция: US-admin.backup.daily Ежедневный автоматический backup всей онтологии

  Предыстория:
    Дано DevOps имеет административные права на окружение "production"
    И настроено S3/MinIO-compatible storage

  Сценарий: DevOps создаёт и проверяет полный backup
    Когда DevOps выполняет команду "vedo-cli backup create --full --name pre-upgrade"
    Тогда создаётся backup в S3/MinIO-compatible storage
    И backup включает TBox в canonical Turtle
    И backup включает ABox как Neo4j binary dump
    И backup включает WAL или incremental logs для Point-in-Time Recovery
    И команда возвращает ID backup
    Когда DevOps выполняет проверку backup по ID
    Тогда проверка подтверждает целостность backup
    И действие записано в audit log
