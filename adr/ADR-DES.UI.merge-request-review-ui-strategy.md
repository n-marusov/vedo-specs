# ADR-DES.UI.merge-request-review-ui-strategy: UI-стратегия review-цикла Merge Request в стиле GitLab/GitHub

<!-- Контракт: [`_contract.yaml`](_contract.yaml) · README: [`README.md`](README.md) · Протокол: [`../AGENTS.md`](../AGENTS.md) -->

**Статус:** ПРЕДЛОЖЕНО
**Дата:** 2026-12-22
**Обновлено:** 2026-12-27 — страница Merge Request Detail использует общие PageHeader, ListPagePanel/Tab, строки ui-list-row и shared UI-kit кнопки/бейджи/поля; сайдбар встроен секциями в панель.
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** UI
**Требования-источники:** `REQ-FR-ui.experience.revision-context`, `REQ-FR-ui.experience.commit-propose-changes`, `REQ-FR-ui.experience.semantic-diff-review`, `REQ-FR-ui.experience.merge-request-detail`, `REQ-FR-ui.experience.merge-request-checks`, `REQ-FR-ui.experience.review-decisions`, `REQ-FR-ui.experience.notification-inbox`, `REQ-FR-ui.experience.command-palette`, `REQ-FR-ui.experience.entity-history`, `REQ-FR-ui.experience.ontology-overview`, `REQ-FR-ui.experience.release-publishing`, `REQ-FR-api.contract.validation-pr`, `REQ-FR-ui.experience.gui-implementation`
**Решение (кратко):** Зафиксировать GitLab/GitHub-подобный UI review-цикла онтологий: контекст ревизии с read-only снимками, диалог коммита с proposal branch, отдельную страницу Merge Request с Semantic Diff, Checks и approvals, а также персональные навигационные поверхности (Inbox, command palette, History, Overview, Releases).
**Ключевые ограничения:** Semantic Diff остаётся основным представлением изменений; прямой коммит в защищённую ветку запрещён; проверки валидации блокируют merge только при блокирующих ошибках; UI следует дизайн-контракту и WCAG-цели MVP.

## Контекст

Каркас интерфейса VEDO Core уже воспроизводит часть паттернов GitHub/GitLab: оболочка с поиском и счётчиками, сайдбар, группы и проекты, вкладки версионирования, список Merge Request, комментарии и страницы валидации. При этом review-цикл разорван:

- `DiffView` показывает плоский список путей и diff без группировки по онтологическим сущностям, статистики, inline-обсуждений и отметки «Viewed»;
- у Merge Request нет отдельной страницы с обсуждением, коммитами, изменениями и проверками; вкладка Merge Requests в версионировании остаётся заглушкой;
- `OntologyToolbar` отображает ветку и SHA, но не позволяет переключать ревизию и не имеет режима read-only снимка;
- сохранение изменений не открывает диалог коммита с выбором ветки и созданием Merge Request;
- результаты валидации не связаны с Merge Request как блокирующие Checks;
- отсутствуют персональный Inbox действий, command palette, история сущности, обзор онтологии и представление опубликованных снимков как Releases.

При этом действующие спецификации уже закрепляют основу процесса: `BR-action.merge-request-workflow` и `BR-integrity.branch-protection` требуют ревью Semantic Diff и запрещают прямой push в `main`; `ADR-DES.PROCESS.merge-request-strategy` описывает состав Merge Request и статусы; `REQ-FR-api.contract.validation-pr` требует валидацию при создании MR с блокировкой merge при блокирующих ошибках; `ADR-DES.UI.version-context-visibility-strategy` вводит Version Context Provider и URL-синхронизацию; `ADR-DES.API.rest-gitlab-alignment` закрепляет project-scoped REST и параметр `?ref=`.

## Требование-источник

- Функциональные требования: `REQ-FR-ui.experience.revision-context`, `REQ-FR-ui.experience.commit-propose-changes`, `REQ-FR-ui.experience.semantic-diff-review`, `REQ-FR-ui.experience.merge-request-detail`, `REQ-FR-ui.experience.merge-request-checks`, `REQ-FR-ui.experience.review-decisions`, `REQ-FR-ui.experience.notification-inbox`, `REQ-FR-ui.experience.command-palette`, `REQ-FR-ui.experience.entity-history`, `REQ-FR-ui.experience.ontology-overview`, `REQ-FR-ui.experience.release-publishing`, `REQ-FR-api.contract.validation-pr`, `REQ-FR-ui.experience.gui-implementation`, `REQ-FR-ui.experience.ontology-mental-model`.
- Бизнес-правила: `BR-action.merge-request-workflow`, `BR-integrity.branch-protection`, `BR-integrity.write-path-invariant`.
- Нефункциональные требования: `REQ-NFR-ui.usability.accessibility`, `REQ-NFR-ui.usability.wcag-mvp-scenarios`.
- Связанные ADR: `ADR-DES.PROCESS.merge-request-strategy`, `ADR-DES.UI.version-context-visibility-strategy`, `ADR-DES.UI.navigation-state-strategy`, `ADR-DES.UI.design-system-contract`, `ADR-DES.UI.wcag-accessibility-strategy`, `ADR-DES.API.rest-gitlab-alignment`, `ADR-DES.SECURITY.gitlab-like-organization-model`, `ADR-DES.INFRA.ontology-publishing`, `ADR-DES.INFRA.publishing-extension`.
- C4-модель: [workspace.dsl](../c4/workspace.dsl)
- Evidence as-is (код): `apps/services/frontend/src/pages/VersioningPage.vue`, `apps/services/frontend/src/pages/MergeRequestsPage.vue`, `apps/services/frontend/src/components/organisms/DiffView.vue`, `apps/services/frontend/src/components/organisms/OntologyToolbar.vue`, `design/gui-tree.yaml`.

## Решение

Принять GitLab/GitHub-подобный UI review-цикла, адаптированный к семантической модели онтологий. Раскладка и визуальные решения подчиняются `ADR-DES.UI.design-system-contract`: токены, компонентный манифест, GUI-дерево и `design/UI-ACCEPTANCE.md`; новые компоненты не вводят вторую icon- или стилевую систему.

### 1. Контекст ревизии и read-only снимки

1. В рабочей области онтологии используется searchable-переключатель веток, тегов и коммитов. Выбранный ref синхронизируется с URL параметром `ref` в соответствии с `ADR-DES.UI.version-context-visibility-strategy`.
2. Выбор не-HEAD ревизии открывает read-only снимок: показывается баннер, действия редактирования, сохранения и публикации блокируются с объяснением, mutation-запросы не отправляются. Возврат к рабочей ветке восстанавливает редактируемый контекст.
3. При несохранённых изменениях переключение контекста требует подтверждения в соответствии с `US-git.branches.create-switch`.
4. Контрол следует модели ARIA listbox/option, управляется стрелками, Enter и Esc, возвращает фокус на trigger.

### 2. Диалог коммита и proposal branch

1. Действие Save открывает модальный диалог коммита с обязательным сообщением и сводкой Semantic Diff изменений.
2. Пользователь выбирает коммит в текущую ветку или создание proposal branch с опцией создать Merge Request.
3. Для защищённой ветки `main` прямой коммит недоступен: UI предлагает только proposal branch и Merge Request, следуя `BR-action.merge-request-workflow` и `BR-integrity.branch-protection`.
4. Опция проверки перед коммитом использует результаты валидации: блокирующие ошибки запрещают отправку, предупреждения показываются и не блокируют.
5. После успеха показывается Toast со ссылкой на коммит или MR; ошибка сохраняет введённые данные; диалог удерживает и возвращает фокус.

### 3. Страница Merge Request и Semantic Diff

1. Merge Request имеет отдельный маршрут и страницу. Шапка использует общий PageHeader: breadcrumbs, заголовок, state badge (draft / open / approved / merged / closed), автора, ревьюеров и пару source → target. Вкладки встроены в общий ListPagePanel как shared Tab, а Conversation, Commits, Changes, Checks и правая колонка располагаются внутри одной панели; комментарии, коммиты и проверки используют строки `ui-list-row`, сайдбар — секции, разделённые линиями панели.
2. Вкладки страницы: Conversation (обсуждение и timeline), Commits, Changes и Checks. Правая колонка содержит assignees, reviewers, связанный тикет, статус валидации и доступные метаданные; merge box показывает причину блокировки.
3. Вкладка Changes использует Semantic Diff как основное представление. Изменения группируются по классам, свойствам, индивидам и аксиомам; показываются счётчики added / removed / modified, IRI и label сущности, детали изменённых атрибутов и связей. Доступны фильтры, swap base/target, inline-комментарии с resolve/unresolve, отметка Viewed и вторичный raw Turtle/OWL режим.
4. Сравнение веток из версионирования использует тот же Semantic Diff и предлагает создать Merge Request.
5. Типы и связи в diff используют единый presentation metadata слой из `REQ-FR-ui.experience.ontology-mental-model`; статусы не передаются только цветом.
6. Конфликт с целевой веткой показывается как блокирующее состояние со ссылкой на ConflictResolver; merge недоступен до разрешения.

### 4. Валидация как Checks и гейт merge

1. Результаты структурной и формальной валидации отображаются на вкладке Checks как список проверок со статусами pass / fail / warn, иконкой и текстом.
2. Блокирующие ошибки отключают Merge и объясняют причину; предупреждения отображаются, но не блокируют merge. Это соответствует `REQ-FR-api.contract.validation-pr` и `REQ-FR-ui.experience.validation-feedback`.
3. Детали проверки ведут в ValidationPage; повторный запуск обновляет статусы. История валидации сохраняется в комментариях MR.
4. Изменение статуса объявляется через `aria-live`; управление проверками доступно с клавиатуры.

### 5. Решения ревьюера и обязательные одобрения

1. На странице MR доступны действия Approve, Request changes и Comment. Ревью и merge выполняет Maintainer согласно `BR-action.merge-request-workflow`; Owner управляет членством, Editor и Viewer не могут выполнять merge.
2. Решения фиксируются в timeline с автором и временем. Request changes оставляет MR открытым и помечает его возвращённым на доработку.
3. Новый коммит после Approve сбрасывает устаревшее одобрение и требует повторного ревью.
4. Кнопка Merge доступна только при наличии обязательных одобрений и отсутствии блокирующих ошибок Checks; причина блокировки показывается текстом.

### 6. Навигационные поверхности

1. **Inbox** — персональная очередь действий с фильтрами Review requested, Mentions, Returned, Failed validation и Waiting for me; элементы поддерживают mark read/done, переход в исходный MR/комментарий/проверку и клавиатурную навигацию `j/k`.
2. **Command palette** — открывается по `Ctrl+K` или `/`, поддерживает scope-поиск по онтологиям, сущностям, MR, коммитам и комментариям, квалификаторы `is:open`, `author:`, `branch:` и действия New class, Run validation, Open MR, Switch branch. Реализация следует ARIA combobox/listbox и использует `ADR-DES.UI.navigation-state-strategy`.
3. **History / Blame сущности** — вкладка History у класса, свойства и индивида: коммиты, Semantic Diff изменения, последний коммит для каждой аксиомы, Copy IRI и Permalink с параметрами ревизии и сущности.
4. **Overview онтологии** — описание, метрики, последняя валидация, последние коммиты и MR, участники и onboarding-checklist (Import ontology, Create class, Validate, Invite members, Publish) с переходами к реальным действиям и возможностью пропуска.
5. **Releases** — опубликованные снимки представляются как релизы с тегом, датой, автором, changelog из коммитов, ссылкой на Semantic Diff от предыдущего релиза и неизменяемой публичной ссылкой; сохраняются история версий и обработка ошибок публикации.

### 7. Доступность и дизайн-контракт

1. Целевой уровень доступности MVP — WCAG 2.1 Level AA для критических категорий по `ADR-DES.UI.wcag-accessibility-strategy`, `REQ-NFR-ui.usability.accessibility` и `REQ-NFR-ui.usability.wcag-mvp-scenarios`; проверки `design/UI-ACCEPTANCE.md` (включая axe-гейт) выполняются как обязательный инженерный гейт и не заменяют целевую планку спецификации. WCAG 2.2 AA остаётся целью Release 1.0.
2. Новые компоненты используют только токены из `design/tokens.json` (через генерацию `tokens.css`), существующие layout/UI-kit/организмы (`PageShell`, `PageHeader`, `ListPagePanel`, `Tab`, `Badge`, `PrimaryButton`, `GhostButton`, `TextInput`), `@lucide/vue` и i18n-ключи из `locales/ru.json` и `locales/en.json`; страница MR не создаёт собственную систему вкладок, карточек и кнопок.
3. Обязательны состояния loading / empty / error / disabled / focus-visible, видимый фокус, skip-link, возврат фокуса из диалогов, touch targets не менее 44×44 px, отсутствие горизонтального скролла на 320 px (кроме внутренних контейнеров diff), поддержка `prefers-reduced-motion` и `prefers-contrast: high`.

### 8. API и модель данных

1. UI использует project-scoped контракты из `ADR-DES.API.rest-gitlab-alignment` и `REQ-FR-api.contract.rest-gitlab-alignment`: `?ref=` для чтения содержимого, iid-based Merge Request, `/diffs`, `/protected_branches`, `/releases`.
2. Write-операции выполняются только через конвейер версионирования (ветка → коммит → Merge Request); прямой записи в защищённую ветку нет, что соответствует `BR-integrity.write-path-invariant`.
3. При отсутствии серверного метода UI не подменяет данные постоянными фейками: используется typed-клиент и явные состояния недоступности.

## Рассмотренные альтернативы

1. **Скопировать интерфейс GitHub/GitLab целиком, включая raw-дифф, CI/CD-пайплайны, boards, wiki и packages.** Отклонено: для онтологий первичен Semantic Diff, а перечисленные поверхности не входят в домен VEDO и раздувают продукт.
2. **Оставить плоский список изменений (текущий DiffView) как основное представление.** Отклонено: он не объясняет изменения в терминах онтологии, не поддерживает обсуждение изменений и делает ревью неудобным.
3. **Оставить Merge Request в виде списка без отдельной страницы.** Отклонено: review-цикл требует обсуждения, коммитов, изменений, проверок, решений ревьюера и merge box в одном контексте.
4. **Разрешить прямой коммит в `main` с предупреждением.** Отклонено: противоречит `BR-action.merge-request-workflow` и `BR-integrity.branch-protection`; MR остаётся обязательным механизмом для защищённых веток.
5. **Хранить выбранную ревизию и сущность только в локальном состоянии компонентов.** Отклонено: противоречит `ADR-DES.UI.version-context-visibility-strategy` и `ADR-DES.UI.navigation-state-strategy`, ломает deep link и восстановление сессии.
6. **Ограничиться виджетами дашборда вместо Inbox и command palette.** Отклонено: виджеты показывают сводку, но не дают разобрать персональную очередь действий и быстро перейти к нужной сущности или MR.

## Последствия

Положительные:
- Review-цикл замыкается в понятный поток: ревизия → коммит/proposal branch → Semantic Diff → Checks → approvals → merge/release.
- Semantic Diff и проверки валидации становятся частью ревью, а не отдельными экранами без связи.
- Deep link на ревизию, сущность и MR снижает потерю контекста и поддерживает совместную работу.
- Переиспользование дизайн-контракта и существующих компонентов сохраняет единообразие тем и доступность.

Отрицательные и смягчение:
- Увеличивается объём frontend-кода и число компонентов. Смягчение: выносить панели в отдельные компоненты, не раздувать `OntologyWorkspace.vue`, покрывать новое поведение точечными тестами.
- Требуется API для детальной истории сущности, checks и releases. Смягчение: typed-клиент и явные состояния недоступности; backend-контракты развивать в рамках `ADR-DES.API.rest-gitlab-alignment`.
- Больше состояний и элементов управления повышают риск ошибок доступности. Смягчение: ARIA-паттерны, keyboard-only тесты, axe-гейт и ручная проверка по `design/UI-ACCEPTANCE.md`.
- Риск дублирования с существующими `MergeRequestsPage` и `DiffView`. Смягчение: развивать существующие компоненты и маршруты, а не создавать параллельные реализации.

## Связанные ADR

- [ADR-DES.PROCESS.merge-request-strategy](ADR-DES.PROCESS.merge-request-strategy.md) — процесс и состав Merge Request.
- [ADR-DES.UI.version-context-visibility-strategy](ADR-DES.UI.version-context-visibility-strategy.md) — Version Context Provider, header/action bar и deep link.
- [ADR-DES.UI.navigation-state-strategy](ADR-DES.UI.navigation-state-strategy.md) — разделение domain state и navigation state.
- [ADR-DES.UI.design-system-contract](ADR-DES.UI.design-system-contract.md) — contract-first дизайн-система.
- [ADR-DES.UI.wcag-accessibility-strategy](ADR-DES.UI.wcag-accessibility-strategy.md) — целевой уровень доступности.
- [ADR-DES.API.rest-gitlab-alignment](ADR-DES.API.rest-gitlab-alignment.md) — project-scoped REST и `?ref=`.
- [ADR-DES.SECURITY.gitlab-like-organization-model](ADR-DES.SECURITY.gitlab-like-organization-model.md) — роли и границы ответственности.
- [ADR-DES.INFRA.ontology-publishing](ADR-DES.INFRA.ontology-publishing.md) — публикация снимков и изолированный read-only контур.
- [ADR-DES.INFRA.publishing-extension](ADR-DES.INFRA.publishing-extension.md) — расширенная модель публикации.
