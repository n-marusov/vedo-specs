# language: ru
# Роль: Инженер знаний
# Ценность: Удаление индивида из онтологии
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF4
# Анализ-UC: UC-abox.individuals.manage-individual-lifecycle
# Класс: to be
# События: не заданы

@US-abox.individuals.delete @UC-abox.individuals.manage-individual-lifecycle @P1 @abox @individuals

Функция: US-abox.individuals.delete Удаление индивида из онтологии

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"

  Сценарий: Инженер знаний удаляет индивид из ABox
    Дано существует класс "Person"
    И существует индивид "Alice" класса "Person"
    И существует индивид "Bob" класса "Person"
    Когда пользователь удаляет индивид "Alice"
    Тогда индивид "Alice" удалён и отсутствует в списке индивидов
    И индивид "Bob" остаётся в списке
