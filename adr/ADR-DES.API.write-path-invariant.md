# ADR-DES.API.write-path-invariant

**Дата:** 2026-08-01
**Статус:** ПРИНЯТО
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** API
**Требования-источники:**

```text
BR-integrity.write-path-invariant
ADR-DES.DATA.storage-stack-strategy
ADR-DES.PROCESS.merge-request-strategy
REQ-FR-integration.boundary.collaboration
REQ-FR-agent.assist.propose-changes
REQ-FR-agent.sandbox.create-draft
REQ-NFR-security.security.deterministic-gate
BR-integrity.agent-autonomy-boundary
```

**Решение (кратко):** Принять write-path invariant как первоклассное архитектурное ограничение: НЕ существует пути мутации состояния онтологии вне конвейера версионирования.
**Ключевые ограничения:** Полный аудиторский след каждой мутации.; Git-парадигма отката работает на уровне данных.; Внешние AI-агенты получают безопасный контейнер (capability scopes + namespace containment).

## Контекст

Текущий код нарушает инвариант пути записи: ontology-service выполняет прямые CRUD-записи в Neo4j (классы, свойства, индивиды) без ветки и коммита; импорт выполняется напрямую (replace/merge). Versioning и CRUD разъединены: коммит пишет дельту в PostgreSQL и НЕ применяет её к Neo4j — только checkout пересоздаёт состояние и обновляет внутренний state.

Следствия текущей модели:
- Нет аудиторского следа для каждой мутации (кто, что, когда, ветка).
- Невозможен откат к произвольной точке (Git-парадигма не работает на уровне данных).
- Риск повреждения данных при конкурентных записях.
- Невозможно ввести внешних AI-агентов без жёсткого контейнера записи.

## Требование-источник

- `BR-integrity.write-path-invariant.md`
- [ADR-DES.SECURITY.agent-autonomy-boundary.md](ADR-DES.SECURITY.agent-autonomy-boundary.md) — границы автономии агента, песочница и identity `deterministic-gate`
- [ADR-DES.INTEGRATION.agent-model-access.md](ADR-DES.INTEGRATION.agent-model-access.md) — read-only модель для внешнего агента
- [ADR-DES.DATA.formal-rules-versioning.md](ADR-DES.DATA.formal-rules-versioning.md) — формальные правила как версионируемая часть Онтологии
- [ADR-DES.DATA.storage-stack-strategy.md](ADR-DES.DATA.storage-stack-strategy.md) — «deltas per commit»
- [ADR-DES.PROCESS.merge-request-strategy.md](ADR-DES.PROCESS.merge-request-strategy.md) — MR-жизненный цикл
- `REQ-FR-integration.boundary.collaboration.md` — §3.3

## Решение

**Принять write-path invariant как первоклассное архитектурное ограничение: НЕ существует пути мутации состояния онтологии вне конвейера версионирования.**

Каждая мутация:

```
branch → commit → MR → review → merge
```

- **REST write-эндпоинты** работают с branch-local снимками (`branch snapshots`), никогда с живой онтологией.
- **Внутренние обработчики** вызывают versioning-service; они никогда не пишут в хранилище напрямую.
- **Импорт/экспорт** становятся операциями, порождающими коммиты.
- **Каждая мутация** = залогированный коммит с аудиторским следом (кто, что, когда, ветка).

### Контейнер внешних AI-агентов (subsection)

- AI-агенты интегрируются через платформенный API (F6), а не как внутренние акторы.
- **Capability scopes** (не RBAC role ladder): `read`, `propose:abox`, `propose:tbox`, `mr:create`, `publish:restricted`.
- **Запрещённые scopes:** `write:direct`, `merge:self`, `publish:public` (требует человека).
- **Autonomy × Authority:** ABox auto-propose допустим; TBox требует детерминированный gate; public-публикация = человеческий gate.
- **Security containment:** AI пишет ТОЛЬКО в собственные ветки в пространстве `branches/{client}/*`.
- **Identity separation:** proposer ≠ approver ≠ publisher даже при полной автоматизации.
- **Review gate** = детерминированный код (reasoner, policy engine); никогда «AI ревьюит AI».

### Песочница агента и детерминированный гейт (уточнение 2026-12-19)

- Без участия человека агент создаёт и наполняет Онтологию только в собственной песочнице (`branches/{client}/*`); merge внутри песочницы выполняет системный актор `deterministic-gate` по структурной проверке (только структура, не семантический сертификат).
- Запись об одобрении содержит identity `deterministic-gate`, версию политики, базовый Коммит и результат проверки; токен агента не имеет `merge` и `publish`; изменение политики гейта аудируется (`TBD-gate-policy-authority`).
- Вне песочницы merge, принятие черновика в личный/командный Проект, изменение существующей Онтологии, destructive-операции и публичный релиз требуют человека. P0 пересмотрен по радиусу поражения (см. `ADR-DES.SECURITY.agent-autonomy-boundary`).
- Read-only модель для внешнего агента — `ADR-DES.INTEGRATION.agent-model-access`; формальные правила — `ADR-DES.DATA.formal-rules-versioning`.

## Рассмотренные альтернативы

| Альтернатива | Причина отклонения |
|--------------|--------------------|
| A) Текущая модель (прямые записи + разъединённый versioning) | Нет аудиторского следа, нет инварианта, риск повреждения данных |
| B) Двухфазная запись (прямая запись + отложенный commit) | Гонки, сложность, двойная семантика |
| C) Полный инвариант (выбрано) | Чистейшая модель, Git-парадигма корректна, единый путь мутации |

## Последствия

**Положительные:**
- Полный аудиторский след каждой мутации.
- Git-парадигма отката работает на уровне данных.
- Внешние AI-агенты получают безопасный контейнер (capability scopes + namespace containment).
- Единый путь мутации упрощает тестирование и reasoning.

**Отрицательные:**
- M10 MR workflow становится обязательным enforcement backbone — без него инвариант не выполним.
- ontology-service нуждается в рефакторинге: все write-пути → versioning-service.
- Импорт/экспорт становятся commit-порождающими операциями.
- Существующие direct-write тесты требуют миграции.

**Меры снижения рисков:**
- Code guardrails (deprecation headers, planned stubs) применяются в M5 до полной миграции.
- Тесты, упражняющие прямые записи, аннотируются `// NOTE: violates ADR-DES.API.write-path-invariant; to be migrated in M10`.
- Планирование M10 включает enforcement backbone как критический путь.

## Связанные ADR

- [ADR-DES.DATA.storage-stack-strategy.md](ADR-DES.DATA.storage-stack-strategy.md) — «deltas per commit»
- [ADR-DES.PROCESS.merge-request-strategy.md](ADR-DES.PROCESS.merge-request-strategy.md) — MR-жизненный цикл (enforcement backbone)
- [ADR-DES.API.rest-gitlab-alignment.md](ADR-DES.API.rest-gitlab-alignment.md) — REST-структура (branch-local snapshots)
- `BR-integrity.write-path-invariant.md`

---
