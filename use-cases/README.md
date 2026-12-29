# Прецеденты использования — VEDO Core

## Контракты каталога

- Машинный контракт: [`_contract.yaml`](_contract.yaml) — `UC-<domain>.<subdomain>.<action>`, `Домен`/`Поддомен`, фрагментация `block` (`header`/`section`/`relationship`).
- Протокол выборки: [`../AGENTS.md`](../AGENTS.md); машинный индекс: [`../index/README.md`](../index/README.md).
- Шаблон: [`_template.puml`](_template.puml); перед созданием артефакта прочитайте контракт, README и шаблон.
- Матрица US→UC: [`../traceability.yaml`](../traceability.yaml); правила покрытия и команды — в разделе [«Матрица US → UC»](#матрица-us--uc).

В этой директории находятся отдельные файлы прецедентов использования
(Use Cases) проекта **VEDO Core** — 81 файл `UC-*.puml`. Каждый файл
соответствует одному UC и назван по шаблону `<UC-ID>.puml`.

**Место UC в модели требований:** US ([user-stories/](../user-stories/README.md))
— язык бизнеса (первичный пользовательский артефакт, Gherkin); UC — артефакт
анализа: каждый UC выводится из одной или нескольких пользовательских историй и
трассируется на них (поле `' Источник:`), детализируя поведение до акторов,
каналов, потоков и постусловий. FR детализируют UC. Внешние системы — вне
контура: UC описывают поведение системы в фокусе, а не internals зависимостей.

## Для человека

UC ведётся одним PlantUML-файлом `UC-<L1>.<L2>.<L3>.puml` по шаблону
[`_template.puml`](_template.puml): метаданные в комментариях, сообщения —
шаги основного потока, `alt`/`else` — альтернативы. Актуальный состав и
покрытие US→UC — в разделах [«Реестр прецедентов»](#реестр-прецедентов-81-uc)
и [«Матрица US → UC»](#матрица-us--uc).

## Для AI-агента

- **Читать до записи:** [`vision.md`](../vision.md) §2.2, §3.1, §2.6, исходную
  US, этот README, [`_template.puml`](_template.puml), связанные
  [бизнес-правила](../business-rules/README.md) и [DDD-модель](../domain/README.md).
- **Куда писать:** `UC-<L1>.<L2>.<L3>.puml` — PlantUML-артефакт UC. Один UC на
  файл; L1/L2 — только из таблицы доменов ниже; L3 — семантический kebab-case.
- **Инварианты:** каждый UC выводится из US и содержит поле `' Источник:` со
  списком `US-*`; основной поток и PlantUML-диаграмма согласованы 1:1; канал
  указан; класс `as is` / `to be` и фаза roadmap указаны явно.
- **Не создавать** новый домен/поддомен в UC: сначала расширьте
  [`tools/sdd-migration/vocabulary.yaml`](../../tools/sdd-migration/vocabulary.yaml)
  и таблицу доменов здесь — это единый источник для US, UC и FR.
- **После изменения** обновите таблицы доменов, реестр ниже, маппинг `VF* → UC`
  и обратные ссылки в US/FR; пересоберите матрицу
  `python3 tools/sdd-migration/build_traceability.py` и проверьте покрытие
  `python3 tools/sdd-migration/check_traceability.py`. Пробелы — `TBD` +
  [`open-questions.md`](../open-questions.md).

---

## Формат идентификатора UC

```text
UC-<L1>.<L2>.<L3>
```

Где:

| Часть | Описание | Допустимые значения |
|-------|----------|---------------------|
| **L1** | Домен (соответствует функциям `VF*` из `vision.md`) | Домены из таблицы ниже |
| **L2** | Поддомен | Поддомены из таблицы ниже |
| **L3** | Семантический англоязычный тег в kebab-case, отражающий суть UC | Свободная семантическая метка (не ограничена глаголами) |

### Правила именования

1. Только **kebab-case**, без цифр и индексов.
2. **L1** — строго из списка доменов; список — единый источник для UC, US и FR.
3. **L3** — свободная семантическая метка, отражающая конкретный сценарий.
4. UC моделируют не только GUI-сценарии: допустимы GUI, API, CLI, Schedule/Job.
5. Для каждого UC указываются метаданные `**Канал:** GUI | API | CLI | Schedule | Mixed`.

### Примеры

| ✅ Корректно | ❌ Некорректно |
|---|---|
| `UC-editor.classes.manage-class-lifecycle` | `UC-editor.classes.1` (содержит цифру) |
| `UC-browse.search.search-ontology-elements` | `UC-editor.classes.manageClassLifecycle` (camelCase, слитно) |
| `UC-team.comments.view-project-comment-feed` | `UC-team.comments.manage` (L3 слишком короткий) |

---

## Формат описания UC

Артефакт UC — PlantUML `sequence` [`UC-<L1>.<L2>.<L3>.puml`](_template.puml).
Markdown-карточки нет: метаданные и потоки фиксируются в самом `.puml`.

| Элемент PlantUML | Содержание |
|---|---|
| Комментарии в начале файла | `UC-ID`, название, актор, приоритет, ключевая функция, канал, класс `as is`/`to be`, источник (US, VF, BR) |
| `participant` | Актор, система в фокусе, внешние системы |
| `== N. Заголовок ==` | Раздел основного потока |
| `->` / `-->` | Запрос/ответ; сообщения = шагам основного потока 1:1 |
| `alt` / `else` / `opt` | Альтернативные потоки A1, A2, … |
| `note over X` | Постусловия, инварианты, класс UC и фаза roadmap |

Правила:

1. Один UC — один `.puml`; имя файла равно ID.
2. Участники: `participant "<Русское название>" as ID`; ID — короткий латинский.
3. Сообщения соответствуют шагам основного потока 1:1; внутренние действия —
   `note over`.
4. `to be`-UC помечается в `note`; целевая модель не выдаётся за текущую.
5. Внешние системы — только через контракты; их внутренние детали не моделируются.

---

## Домены UC

Единственный источник доменов и поддоменов — `tools/sdd-migration/vocabulary.yaml`;
таблица ниже — его сгенерированное представление с фактическим числом UC
в корпусе, не второй словарь.

| Домен (L1) | Функция (vision.md) | L2 (поддомены) | UC | Описание |
|------------|--------------------|----------------|----|----------|
| `a11y` | `VF2` | `account`, `auth`, `classes`, `comments`, `editing`, `i18n`, `individuals`, `navigation`, `properties`, `publish`, `search`, `versioning` | 0 | Доступность: клавиатура, screen reader, i18n, контраст (US-only; UC — в других доменах) |
| `abox` | `VF4` | `individuals` | 5 | Индивиды: создание, редактирование, навигация по связям |
| `admin` | `VF9` | `access`, `airgap`, `backup`, `endpoints`, `migration`, `system` | 6 | Администрирование: доступ, backup/restore, миграции, air-gap |
| `agent` | `VF18` | `authoring`, `autonomy`, `gate`, `read-model`, `sandbox` | 5 | Агентные возможности: предложения, песочница, гейт, границы автономии |
| `api` | `VF16` | `auth`, `classes`, `cypher`, `docs`, `integration`, `ontologies`, `sparql`, `webhooks` | 5 | Публичный API: REST/GraphQL/gRPC, JWT, webhooks, OpenAPI |
| `auth` | `VF17` | `login` | 0 | Аутентификация через Keycloak/OIDC (US-only; UC — в других доменах) |
| `browse` | `VF1` | `graph`, `individuals`, `public`, `search`, `tree` | 7 | Просмотр и поиск: дерево, граф, публичный просмотр |
| `diagnostics` | `VF9` | `trace` | 1 | Диагностика инцидентов по trace_id |
| `editor` | `VF2` | `annotations`, `classes`, `properties`, `rules`, `workspace` | 6 | Редактор TBox: классы, свойства, аннотации, правила, компоновка рабочего пространства |
| `git` | `VF3` | `branches`, `commits` | 7 | Версионирование: коммиты, ветки, diff, rollback |
| `io` | `VF8` | `document`, `export`, `forms`, `import`, `ontology`, `publish`, `reports`, `xlsx` | 10 | Импорт/экспорт: документы, XLSX, Turtle, публикация, отчёты, LLM-генерация |
| `metrics` | `VF7` | `analytics` | 2 | Метрики и аналитика онтологии |
| `ops` | `VF9` | `operations` | 0 | Эксплуатационные операции (резерв L1, пока нет US/UC) |
| `org` | `VF17` | `groups`, `projects` | 2 | Организационная модель: группы и проекты |
| `platform` | `VF11` | `landing` | 1 | Публичная посадочная страница и вход |
| `projects` | `VF17` | `fork`, `lifecycle` | 1 | Жизненный цикл проекта и форки |
| `query` | `VF10` | `cypher`, `introspection`, `mcp`, `results`, `sparql` | 3 | Гибкие запросы к графу: SPARQL, CYPHER, MCP, introspection, результаты |
| `social` | `VF13` | `cicd`, `commissions`, `doi`, `forks`, `issues`, `profiles`, `pull-requests`, `sponsorship`, `stars` | 7 | Социальный хаб: звёзды, issues, профили, DOI, монетизация, CI/CD |
| `support` | `VF12` | `community`, `feedback`, `knowledge`, `roadmap`, `status`, `telemetry`, `tickets` | 9 | Поддержка: тикеты, база знаний, feedback, roadmap, статус |
| `team` | `VF5` | `comments`, `reviews` | 4 | Командная работа: комментарии и ревью Merge Request |

**Фактическое покрытие:** 81 UC в 17 доменах. Домены `a11y` и `auth` сейчас
содержат только US (их `Анализ-UC` ведёт в UC других доменов), `ops`
зарезервирован. Поддомены `admin.endpoints`, `api.classes`, `api.cypher`,
`api.ontologies`, `api.sparql`, `browse.individuals`, `editor.annotations`,
`editor.rules`, `io.document`, `io.xlsx`, `projects.fork`, `query.cypher`,
`query.sparql`, `social.forks` и `social.pull-requests` объявлены в
словаре, но пока не имеют собственных UC.

### Маппинг функций vision.md (VF*) → домены UC (для трассируемости)

> Цепочка трассируемости: `Vision (VF) → US → UC → FR → ADR → COMP → TEST`.
> Каждый L1 привязан к функции `VF*`; обратное отображение используется
> валидатором `check_ids.py` и `traceability.yaml`.

| Функция (vision.md §2.2) | L1 |
|---|---|
| `VF1` | `browse` |
| `VF2` | `a11y` |
| `VF2` | `editor` |
| `VF3` | `git` |
| `VF4` | `abox` |
| `VF5` | `team` |
| `VF6` | `api` |
| `VF7` | `metrics` |
| `VF8` | `io` |
| `VF9` | `admin` |
| `VF9` | `diagnostics` |
| `VF9` | `ops` |
| `VF10` | `query` |
| `VF11` | `platform` |
| `VF12` | `support` |
| `VF13` | `social` |
| `VF14` | `io` |
| `VF15` | `browse` |
| `VF16` | `api` |
| `VF17` | `auth` |
| `VF17` | `org` |
| `VF17` | `projects` |
| `VF18` | `agent` |

---

## Реестр прецедентов (81 UC)

Реестр сгенерирован по файлам `specs/use-cases/UC-*.puml`; при добавлении или
удалении UC обновите список и пересоберите матрицу US→UC.

### `abox` (5)

- `individuals`: [`UC-abox.individuals.export-individuals-to-xlsx`](UC-abox.individuals.export-individuals-to-xlsx.puml), [`UC-abox.individuals.manage-individual-lifecycle`](UC-abox.individuals.manage-individual-lifecycle.puml), [`UC-abox.individuals.manage-individuals-in-bulk`](UC-abox.individuals.manage-individuals-in-bulk.puml), [`UC-abox.individuals.navigate-linked-individuals`](UC-abox.individuals.navigate-linked-individuals.puml), [`UC-abox.individuals.search-individuals`](UC-abox.individuals.search-individuals.puml)

### `admin` (6)

- `access`: [`UC-admin.access.manage-membership-and-permissions`](UC-admin.access.manage-membership-and-permissions.puml)
- `airgap`: [`UC-admin.airgap.prepare-air-gapped-package-via-cli`](UC-admin.airgap.prepare-air-gapped-package-via-cli.puml)
- `backup`: [`UC-admin.backup.manage-backup-and-restore-via-cli`](UC-admin.backup.manage-backup-and-restore-via-cli.puml)
- `migration`: [`UC-admin.migration.apply-migrations-with-rollback-via-cli`](UC-admin.migration.apply-migrations-with-rollback-via-cli.puml), [`UC-admin.migration.transfer-and-diff-ontologies-via-cli`](UC-admin.migration.transfer-and-diff-ontologies-via-cli.puml)
- `system`: [`UC-admin.system.manage-platform-configuration`](UC-admin.system.manage-platform-configuration.puml)

### `agent` (5)

- `authoring`: [`UC-agent.authoring.propose-changes`](UC-agent.authoring.propose-changes.puml)
- `autonomy`: [`UC-agent.autonomy.define-boundaries`](UC-agent.autonomy.define-boundaries.puml)
- `gate`: [`UC-agent.gate.run-deterministic-gate`](UC-agent.gate.run-deterministic-gate.puml)
- `read-model`: [`UC-agent.read-model.retrieve-model`](UC-agent.read-model.retrieve-model.puml)
- `sandbox`: [`UC-agent.sandbox.create-draft`](UC-agent.sandbox.create-draft.puml)

### `api` (5)

- `auth`: [`UC-api.auth.issue-and-validate-jwt-tokens`](UC-api.auth.issue-and-validate-jwt-tokens.puml)
- `docs`: [`UC-api.docs.view-openapi-specification`](UC-api.docs.view-openapi-specification.puml)
- `integration`: [`UC-api.integration.execute-graph-query`](UC-api.integration.execute-graph-query.puml), [`UC-api.integration.integrate-through-platform-apis`](UC-api.integration.integrate-through-platform-apis.puml)
- `webhooks`: [`UC-api.webhooks.manage-subscriptions-and-delivery`](UC-api.webhooks.manage-subscriptions-and-delivery.puml)

### `browse` (7)

- `graph`: [`UC-browse.graph.view-ontology-graph-with-pagination`](UC-browse.graph.view-ontology-graph-with-pagination.puml)
- `public`: [`UC-browse.public.view-published-ontology`](UC-browse.public.view-published-ontology.puml)
- `search`: [`UC-browse.search.execute-sparql-query-through-gui`](UC-browse.search.execute-sparql-query-through-gui.puml), [`UC-browse.search.export-sparql-results`](UC-browse.search.export-sparql-results.puml), [`UC-browse.search.save-sparql-query`](UC-browse.search.save-sparql-query.puml), [`UC-browse.search.search-ontology-elements`](UC-browse.search.search-ontology-elements.puml)
- `tree`: [`UC-browse.tree.view-ontology-tree-and-graph`](UC-browse.tree.view-ontology-tree-and-graph.puml)

### `diagnostics` (1)

- `trace`: [`UC-diagnostics.trace.diagnose-incident-by-trace-id`](UC-diagnostics.trace.diagnose-incident-by-trace-id.puml)

### `editor` (6)

- `classes`: [`UC-editor.classes.manage-class-lifecycle`](UC-editor.classes.manage-class-lifecycle.puml), [`UC-editor.classes.manage-data-quality-rules`](UC-editor.classes.manage-data-quality-rules.puml), [`UC-editor.classes.validate-ontology-with-shacl`](UC-editor.classes.validate-ontology-with-shacl.puml)
- `properties`: [`UC-editor.properties.manage-ontology-annotations`](UC-editor.properties.manage-ontology-annotations.puml), [`UC-editor.properties.manage-property-lifecycle`](UC-editor.properties.manage-property-lifecycle.puml)
- `workspace`: [`UC-editor.workspace.adjust-workspace-layout`](UC-editor.workspace.adjust-workspace-layout.puml)

### `git` (7)

- `branches`: [`UC-git.branches.manage-branch-workflow`](UC-git.branches.manage-branch-workflow.puml)
- `commits`: [`UC-git.commits.compare-ontology-versions`](UC-git.commits.compare-ontology-versions.puml), [`UC-git.commits.export-revision`](UC-git.commits.export-revision.puml), [`UC-git.commits.manage-commit-history`](UC-git.commits.manage-commit-history.puml), [`UC-git.commits.view-entity-history-and-blame`](UC-git.commits.view-entity-history-and-blame.puml), [`UC-git.commits.view-readonly-revision`](UC-git.commits.view-readonly-revision.puml), [`UC-git.commits.view-recent-changes`](UC-git.commits.view-recent-changes.puml)

### `io` (10)

- `export`: [`UC-io.export.export-ontology-to-docx`](UC-io.export.export-ontology-to-docx.puml)
- `forms`: [`UC-io.forms.configure-import-form-templates`](UC-io.forms.configure-import-form-templates.puml)
- `import`: [`UC-io.import.batch-extract-ontology`](UC-io.import.batch-extract-ontology.puml), [`UC-io.import.extract-ontology-from-document`](UC-io.import.extract-ontology-from-document.puml), [`UC-io.import.import-and-export-ontology-data`](UC-io.import.import-and-export-ontology-data.puml), [`UC-io.import.import-and-export-ontology-xlsx`](UC-io.import.import-and-export-ontology-xlsx.puml), [`UC-io.import.import-structured-data`](UC-io.import.import-structured-data.puml)
- `ontology`: [`UC-io.ontology.generate-and-refine-ontology`](UC-io.ontology.generate-and-refine-ontology.puml)
- `publish`: [`UC-io.publish.publish-ontology-snapshot`](UC-io.publish.publish-ontology-snapshot.puml)
- `reports`: [`UC-io.reports.generate-ontology-reports`](UC-io.reports.generate-ontology-reports.puml)

### `metrics` (2)

- `analytics`: [`UC-metrics.analytics.view-ontology-complexity-trends`](UC-metrics.analytics.view-ontology-complexity-trends.puml), [`UC-metrics.analytics.view-ontology-metrics`](UC-metrics.analytics.view-ontology-metrics.puml)

### `org` (2)

- `groups`: [`UC-org.groups.manage-group-lifecycle`](UC-org.groups.manage-group-lifecycle.puml)
- `projects`: [`UC-org.projects.manage-project-lifecycle`](UC-org.projects.manage-project-lifecycle.puml)

### `platform` (1)

- `landing`: [`UC-platform.landing.first-visit-and-signup`](UC-platform.landing.first-visit-and-signup.puml)

### `projects` (1)

- `lifecycle`: [`UC-projects.lifecycle.fork`](UC-projects.lifecycle.fork.puml)

### `query` (3)

- `introspection`: [`UC-query.introspection.load-schema`](UC-query.introspection.load-schema.puml)
- `mcp`: [`UC-query.mcp.query-graph`](UC-query.mcp.query-graph.puml)
- `results`: [`UC-query.results.unified-response`](UC-query.results.unified-response.puml)

### `social` (7)

- `cicd`: [`UC-social.cicd.deploy-on-push`](UC-social.cicd.deploy-on-push.puml)
- `commissions`: [`UC-social.commissions.earn-commission`](UC-social.commissions.earn-commission.puml)
- `doi`: [`UC-social.doi.register-doi`](UC-social.doi.register-doi.puml)
- `issues`: [`UC-social.issues.create-issue`](UC-social.issues.create-issue.puml)
- `profiles`: [`UC-social.profiles.view-author-profile`](UC-social.profiles.view-author-profile.puml)
- `sponsorship`: [`UC-social.sponsorship.sponsor-author`](UC-social.sponsorship.sponsor-author.puml)
- `stars`: [`UC-social.stars.mark-ontology`](UC-social.stars.mark-ontology.puml)

### `support` (9)

- `community`: [`UC-support.community.participate-in-community-forum`](UC-support.community.participate-in-community-forum.puml)
- `feedback`: [`UC-support.feedback.review-feedback-analytics`](UC-support.feedback.review-feedback-analytics.puml), [`UC-support.feedback.submit-in-app-feedback-and-nps`](UC-support.feedback.submit-in-app-feedback-and-nps.puml)
- `knowledge`: [`UC-support.knowledge.search-knowledge-base-and-faq`](UC-support.knowledge.search-knowledge-base-and-faq.puml)
- `roadmap`: [`UC-support.roadmap.vote-and-comment-roadmap-items`](UC-support.roadmap.vote-and-comment-roadmap-items.puml)
- `status`: [`UC-support.status.view-public-status-page`](UC-support.status.view-public-status-page.puml)
- `telemetry`: [`UC-support.telemetry.manage-usage-telemetry-opt-in`](UC-support.telemetry.manage-usage-telemetry-opt-in.puml)
- `tickets`: [`UC-support.tickets.create-and-track-support-ticket`](UC-support.tickets.create-and-track-support-ticket.puml), [`UC-support.tickets.manage-ticket-via-vedo-cli`](UC-support.tickets.manage-ticket-via-vedo-cli.puml)

### `team` (4)

- `comments`: [`UC-team.comments.discuss-merge-request-changes`](UC-team.comments.discuss-merge-request-changes.puml), [`UC-team.comments.enforce-comment-visibility-by-access`](UC-team.comments.enforce-comment-visibility-by-access.puml), [`UC-team.comments.view-project-comment-feed`](UC-team.comments.view-project-comment-feed.puml)
- `reviews`: [`UC-team.reviews.review-merge-request`](UC-team.reviews.review-merge-request.puml)

---

## Матрица US → UC

Матрица трассируемости — [`../traceability.yaml`](../traceability.yaml).
Рёбра `refines` с `from.id = US-*` и `to.id = UC-*` строятся генератором
`tools/sdd-migration/build_traceability.py` из двух источников:

- `# Анализ-UC:` в шапке US (`specs/user-stories/US-*.feature`);
- `' Источник:` в шапке UC (`specs/use-cases/UC-*.puml`).

Правило покрытия: каждый `US-*` имеет хотя бы одно ребро в `UC-*`, каждый
`UC-*` имеет хотя бы одно входящее ребро из `US-*`. Исключение —
документированный waiver в `tools/sdd-migration/traceability-waivers.yaml`
(обязательны `id` и непустой `reason`; `kind` выводится из префикса ID).
Валидатор печатает пропущенные US/UC, waiver-лист и завершается с ненулевым
кодом при недокументированном разрыве.

```bash
# пересобрать specs/traceability.yaml и tools/sdd-migration/test-coverage.json
python3 tools/sdd-migration/build_traceability.py

# проверить связи, P0-покрытие и US↔UC (пропуски + waiver-лист)
python3 tools/sdd-migration/check_traceability.py

# быстрый гейт корпуса; включает check_traceability.py
tools/scripts/specs-validate.sh --fast
```

---

## Классификация UC: `as is` vs целевое состояние (`to be`)

Каждый UC относится к одному из двух классов по фактическому наличию функции:

- **`as is` (фича реализована полностью или частично)** — UC описывает фактическое поведение: реальные каналы, компоненты и статусы. Если реализация беднее целевой модели, UC фиксирует текущее поведение, а расширения выносятся в явные target-примечания (не в основной поток).
- **Целевое состояние (`to be`, фича не реализована)** — UC описывает целевую capability, явно помеченную `to be`/target, со ссылкой на `vision.md` и корректную фазу roadmap. Такой UC не подгоняется под отсутствующую реализацию.

Правила:

1. Для `as is`-UC диаграмма последовательности и основной поток соответствуют фактическим компонентам и каналам; в `' Источник:` указываются породившая US и файлы требований.
2. Для `to be`-UC обязательна пометка целевого состояния и фазы roadmap; формулировки не выдают целевую модель за текущую реализацию.
3. Неподтверждённые фактическим поведением гарантии не указываются как основной поток `as is`-UC — при необходимости они выносятся в target-примечания.

---

## Референсы

- [PlantUML](../../.ai-factory/references/plantuml.md) — sequence-диаграммы и `-checkonly`.

## Связанные артефакты

- [Видение продукта](../vision.md) — функции VF* (§2.1–2.2), события предметной области (§2.4), роли (§3.1), roadmap (§2.6)
- [Глоссарий](../glossary.md) — термины предметной области
- [Доменная модель](../domain/domain-model.puml) — контексты, агрегаты и их трассировка к UC
- [Поведение домена](../domain/behavior.puml) — состояния и взаимодействия
- [Доменные события](../domain/domain-events.yaml) — каталог событий и каскады
- [Модель хранения](../domain/schema.dbml) — таблицы и связи
- [C4-диаграммы](../c4/README.md) — контекст, контейнеры, компоненты
- [Открытые вопросы](../open-questions.md) — лакуны и `TBD` по UC
- [Матрица трассируемости](../traceability.yaml) — рёбра `US → UC → FR → ADR → TEST`
