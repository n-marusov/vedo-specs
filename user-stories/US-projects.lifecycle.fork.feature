# language: ru
# Роль: Knowledge Engineer
# Ценность: Fork demo project into user workspace
# Приоритет: P0
# Канал: GUI
# Ключевая функция: VF13.1, VF14.5
# Анализ-UC: UC-projects.lifecycle.fork
# Класс: to be
# События: ProjectCreated

@US-projects.lifecycle.fork @UC-projects.lifecycle.fork @P0 @projects @lifecycle

Функция: US-projects.lifecycle.fork Fork demo project into user workspace

  Предыстория:
    Дано user is authenticated as "Knowledge Engineer"
    И a public project "VEDO Demos/Organization" exists

  Сценарий: Knowledge Engineer forks a demo project
    Дано user is authenticated as "Knowledge Engineer"
    И a public project "VEDO Demos/Organization" exists with branches and commits
    Когда user opens "VEDO Demos/Organization"
    И clicks "Fork"
    Тогда a new private project is created in user's personal space
    И the new project contains a copy of the "Organization" ontology
    И the new ontology contains copies of all source branches and commits
    И the main branch state is materialized
    И the new project has upstream_project_id = "VEDO Demos/Organization"
    И the user becomes Owner of the new project

  Сценарий: Fork copy failure rolls back the new project
    Дано user is authenticated as "Knowledge Engineer"
    И the Versioning Service copy call fails
    Когда user forks "VEDO Demos/Organization"
    Тогда the system returns 503 Service Unavailable
    И no new project or ontology record remains

  Сценарий: User forks a private project without access
    Когда user attempts to fork a private project they don't have access to
    Тогда the system returns 403 Forbidden
    И no new project is created
