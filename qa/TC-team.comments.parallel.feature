# language: ru
# Роль: Инженер знаний
# Приоритет: P1
# Канал: Mixed
# Класс: as is
# Источник: VF1; specs/qa/README.md
@TC-team.comments.parallel @P1 @e2e @team @comments @US-team.comments.mention @REQ-FR-integration.boundary.collaboration

Функция: TC-team.comments.parallel Командная работа над онтологией

  Сценарий: Параллельная работа через ветки, MR и комментарии
    Дано пользователь "Alice" открыла онтологию "Project"
    И пользователь "Bob" открыл ту же онтологию
    Когда пользователь "Alice" создаёт ветку "feature/task-fields"
    И пользователь "Bob" создаёт ветку "feature/task-status"
    И пользователь "Alice" редактирует класс "Task" в своей ветке
    И пользователь "Bob" редактирует класс "Task" в своей ветке
    И пользователь "Alice" создаёт Merge Request в "main"
    Тогда пользователь "Bob" видит Merge Request и семантический diff
    Когда пользователь "Bob" добавляет комментарий "@Alice check status consistency"
    Тогда пользователь "Alice" получает уведомление
    Когда пользователь "Alice" обновляет изменения и повторно отправляет на ревью
    Тогда после одобрения Merge Request изменения сливаются в "main"
