# language: ru
# Роль: Инженер знаний
# Приоритет: P1
# Канал: Mixed
# Класс: as is
# Источник: VF1; specs/qa/README.md
@TC-git.branches.switch-rollback @P1 @e2e @git @branches @US-git.branches.create-switch @REQ-FR-data.model.versioning

Функция: TC-git.branches.switch-rollback Переключение веток и откат версий

  Сценарий: Инженер знаний создаёт ветку, переключается, модифицирует и откатывает
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "University"
    И существует коммит "Initial ontology" на ветке "main"
    Когда пользователь создаёт ветку "feature/experiment" из "main"
    И переключается на ветку "feature/experiment"
    И создаёт класс "TestClass" с описанием "Experimental"
    И создаёт коммит с сообщением "Add TestClass experiment"
    Тогда история коммитов ветки "feature/experiment" содержит 2 записи
    Когда пользователь переключается на ветку "main"
    Тогда дерево классов не содержит "TestClass"
    Когда пользователь откатывает ветку "main" к начальному коммиту
    Тогда состояние ветки "main" соответствует начальному коммиту
    И материализованное состояние в Neo4j соответствует ожидаемому
