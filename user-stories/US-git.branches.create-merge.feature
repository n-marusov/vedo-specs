# language: ru
# Роль: Инженер знаний
# Ценность: Создание ветки и выполнение merge
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF3
# Анализ-UC: UC-git.branches.manage-branch-workflow
# Класс: to be
# События: не заданы

@US-git.branches.create-merge @UC-git.branches.manage-branch-workflow @P2 @git @branches

Функция: US-git.branches.create-merge Создание ветки и выполнение merge

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний создаёт ветку и выполняет merge
    Дано ветка "main" содержит классы "Person" и "Organization"
    Когда пользователь создаёт ветку "feature/new-property" от "main"
    Тогда активная ветка переключается на "feature/new-property"
    И классы "Person" и "Organization" присутствуют в новой ветке
    Когда пользователь инициирует merge "feature/new-property" в "main"
    Тогда система создаёт merge commit или показывает конфликт для ручного разрешения
