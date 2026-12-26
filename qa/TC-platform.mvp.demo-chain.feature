# language: ru
# Роль: Инженер знаний / Владелец проекта
# Приоритет: P0
# Канал: Mixed (GUI + API)
# Класс: as is
# Источник: M7 MVP acceptance; specs/user-stories/US-projects.lifecycle.fork.feature; specs/user-stories/US-io.document.preview-sequence.feature
@TC-platform.mvp.demo-chain @US-projects.lifecycle.fork @REQ-FR-process.workflow.e2e-testing @P0
#
# Карта disposition пропущенных GUI-спек (M7 Task 5):
#   editor.spec.ts          — @skip, M9 (ABox batch/editor polish) + M12 (SHACL/rules)
#   browse.spec.ts          — @skip, M8/M9 (search, ABox filters) + M11 (public browse)
#   git.spec.ts             — @skip, M10 (MR lifecycle UI, commit compare UI)
#   commenting-flow.spec.ts — @skip, M10 (threaded comments UI)
#   api.spec.ts             — @skip, M6/M10 (Swagger UI page; REST reads covered by API suite)
#   team.spec.ts            — @skip, M10 (review/approval UI, comment visibility)
# Активные MVP-пути, покрывающие MVP-часть: ontology-lifecycle.spec.ts,
# abox-crud.spec.ts, graph-visualization.spec.ts, compose-health.spec.ts.
# M7 UI-состояния (loading/error/empty) принадлежат mvp-states.spec.ts (Task 15).

Функция: TC-platform.mvp.demo-chain Сквозная демо-цепочка MVP на реальном стеке

  Предыстория:
    Дано изолированный тестовый стек запущен с детерминированным stub-провайдером извлечения документов
    И тестовые данные засеяны командой "make seed-test"
    И пользователь Owner аутентифицирован валидным JWT

  @smoke @e2e
  Сценарий: Пользователь проходит полную демо-цепочку от публичного лендинга до слияния MR
    Дано публичный лендинг отображает пять демо-проектов без аутентификации
    Когда владелец создаёт группу и проект через REST API
    И добавляет участника в проект
    И открывает TBox и ABox демо-проекта "Organization"
    И форкает демо-проект
    И загружает Markdown-документ и получает последовательность извлечения
    И фиксирует TBox и ABox изменения в ветке через коммит
    Тогда история коммитов и diff содержат созданный коммит
    Когда владелец создаёт merge request, одобряет и сливает его в main
    Тогда merge request находится в состоянии "merged" с идентификатором merge-коммита
    И ветка main содержит базовый и merge-коммиты

  @negative
  Сценарий: Демо-цепочка недоступна без засеянных демо-проектов
    Дано тестовый стек не содержит демо-проекта "Organization"
    Когда сценарий ищет публичный демо-проект "Organization"
    Тогда проверка завершается ошибкой с указанием запустить "make seed-test"
    И система не создаёт частичные сущности демо-цепочки
