# ADR-DES.DATA.versioning-history-revision-access

**Дата:** 2026-12-28
**Статус:** ПРЕДЛОЖЕНО
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** DATA
**Требования-источники:**

```text
REQ-FR-ui.experience.entity-history
REQ-FR-ui.experience.recent-changes
REQ-FR-ui.experience.revision-context
REQ-FR-ui.experience.revision-export
REQ-FR-data.model.rollback-semantics
REQ-NFR-ui.performance-efficiency.versioning-history-latency
REQ-NFR-ui.usability.versioning-history-accessibility
REQ-NFR-security.security.revision-export-access
```

**Решение (кратко):** History/Blame, последние изменения, read-only ревизии и экспорт ревизий строятся как read models Versioning Service поверх коммитов и неизменяемых снимков, без отдельного history-store и без изменения рабочей ветки.
**Ключевые ограничения:** Нет точечного восстановления сущности на дату; нет real-time co-editing и блокировок; экспорт использует только read-only снимок и подчиняется RBAC/аудиту.

## Контекст

Git-подобная модель VEDO Hub хранит изменения онтологии в коммитах и ветках Versioning Service. Пользователю нужны History/Blame сущности, лента последних изменений, просмотр предыдущей ревизии только для чтения и скачивание выбранной ревизии. При этом модель не поддерживает real-time co-editing, pessimistic locks и редактирование «на дату»; рабочая ветка не должна изменяться при просмотре или экспорте исторической ревизии.

## Требование-источник

- Функциональные требования: `REQ-FR-ui.experience.entity-history`, `REQ-FR-ui.experience.recent-changes`, `REQ-FR-ui.experience.revision-context`, `REQ-FR-ui.experience.revision-export`, `REQ-FR-data.model.rollback-semantics`
- Нефункциональные требования: `REQ-NFR-ui.performance-efficiency.versioning-history-latency`, `REQ-NFR-ui.usability.versioning-history-accessibility`, `REQ-NFR-security.security.revision-export-access`
- C4-модель: [workspace.dsl](../c4/workspace.dsl)

## Решение

1. **History/Blame и последние изменения** читаются из Versioning Service commit store (PostgreSQL JSONB) и Semantic Diff Engine. Отдельное хранилище истории не вводится; история сущности и Blame аксиом вычисляются по коммитам и дельтам.
2. **Read-only ревизия** разрешается по `ref` (ветка, тег, коммит) в неизменяемый снимок. Просмотр исторической ревизии не выполняет checkout рабочей ветки и не создаёт коммит; UI блокирует редактирование, сохранение и публикацию и сохраняет `ref` в URL.
3. **Экспорт ревизии** формирует файл Turtle/RDF из read-only снимка выбранного коммита или тега через существующий export pipeline/Object Storage. Экспорт не изменяет граф и рабочую ветку, требует права чтения проекта и фиксируется в аудите.
4. **Rollback** выполняется только выбором коммита и создаёт новый коммит с инвертированным diff. Точечное восстановление отдельной сущности и выбор даты не поддерживаются.
5. **Метаданные версии** — сообщение коммита, автор, время и тег; отдельные поля номера/наименования версии не вводятся. Параллельная работа идёт через ветки и Merge Request; блокировки модели и real-time co-editing не вводятся.

## Рассмотренные альтернативы

1. **Восстанавливать историю из Neo4j.** Отклонено: Neo4j хранит актуальный граф, а не полную историю коммитов; реконструкция даст расхождение с Versioning Service.
2. **Отдельный history-store.** Отклонено: дублирует commit store и создаёт риск рассинхронизации; read models поверх коммитов достаточны для History/Blame и ленты изменений.
3. **Делать checkout исторической ревизии в рабочую ветку.** Отклонено: меняет контекст пользователя и смешивает просмотр с редактированием; используется read-only снимок.
4. **Редактирование и восстановление «на дату».** Отклонено: противоречит коммит-ориентированной модели и не имеет подтверждённого сценария; откат выполняется по коммиту новым коммитом.
5. **Отдельные поля номера и наименования версии.** Отклонено: версия идентифицируется коммитом/тегом/веткой; метаданные изменения — сообщение коммита.

## Последствия

Положительные:
- История, Blame, последние изменения, read-only ревизия и экспорт используют единый источник истины — Versioning Service.
- Просмотр и экспорт исторических ревизий не изменяют рабочую ветку и не создают ложных коммитов.
- Нет дополнительного хранилища истории и дополнительной синхронизации.

Отрицательные и смягчение:
- Запросы History/Blame и последних изменений требуют индексов и ограничений по проекту/периоду. Смягчение: read models и NFR `REQ-NFR-ui.performance-efficiency.versioning-history-latency`.
- Экспорт больших ревизий может быть тяжёлым. Смягчение: потоковая отдача/асинхронный export pipeline и аудит в `REQ-NFR-security.security.revision-export-access`.
- Точечное восстановление сущности на дату недоступно. Смягчение: явно зафиксировано в `REQ-FR-data.model.rollback-semantics` и UI-текстах.