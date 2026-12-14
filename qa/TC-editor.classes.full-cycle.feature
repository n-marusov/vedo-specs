# language: ru
# Роль: Инженер знаний
# Приоритет: P0
# Канал: Mixed
# Класс: as is
# Источник: VF1; specs/qa/README.md
@TC-editor.classes.full-cycle @P0 @e2e @editor @classes @US-editor.classes.create-parents @REQ-FR-process.workflow.e2e-testing

Функция: TC-editor.classes.full-cycle Полный цикл работы инженера знаний

  Сценарий: Создание онтологии от класса до коммита
    Дано пользователь аутентифицирован как "Инженер знаний"
    И создана новая онтология "University"
    Когда пользователь создаёт класс "Person" с описанием "A person"
    И создаёт класс "Student" с родителем "Person"
    И создаёт класс "Professor" с родителем "Person"
    И создаёт DatatypeProperty "name" для класса "Person" с типом "string"
    И создаёт ObjectProperty "advises" с domain "Professor" и range "Student"
    И создаёт индивид "John" класса "Professor"
    И создаёт индивид "Alice" класса "Student"
    И создаёт связь "advises" от "John" к "Alice"
    Тогда граф содержит узлы "Professor", "Student", "Person"
    И связь "advises" соединяет "John" и "Alice"
    Когда пользователь создаёт коммит с сообщением "Initial university ontology"
    Тогда коммит создан и версия обновлена
