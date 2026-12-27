# ADR-DES.UI.design-system-contract: Контрактная дизайн-система как источник истины UI-дизайна

<!-- Контракт: [`_contract.yaml`](_contract.yaml) · README: [`README.md`](README.md) · Протокол: [`../AGENTS.md`](../AGENTS.md) -->

**Статус:** ПРИНЯТО
**Дата:** 2026-12-22
**Обновлено:** 2026-12-28 — обновлён baseline Редактора онтологии: three-panel ArchiGraph.MIR-inspired модель (ClassTree / центр Objects·Graph / entity-card PropertyPanel с Back-контекстом), shared UI-kit примитивы в организмах редактора, graph legend/expand и Lucide-иконки, переключатели TBox/ABox, 2D/3D и 2D scope full/neighborhood с прогрессивным раскрытием узлов, детерминированный 2D layout Dagre/Grid/Circular, resize-ручки и fullscreen toggle, контраст выбранного класса `primary-text/primary-muted` ≥4.5:1 в dark/light.
**Обновлено:** 2026-12-27 — добавлен детерминированный style-unification гейт для всех компонентов, страниц и форм; зафиксированы общие примитивы ProjectPage, ProjectContextBar, ListPagePanel, Panel, StatCard, LinkButton, общие списки `.ui-list-*`/`.ui-table` и общий слой `unification.css`; эталон списков — GroupsPage, включая страницу Merge Request Detail.
**Обновлено:** 2026-12-24 — зафиксирован фактический baseline Lattice v3: control-height 32/40/44, Inter для UI и JetBrains Mono только для технических значений, theme persistence, color-scheme/accent-color, UI-ACCEPTANCE gates.
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** UI
**Требования-источники:** `REQ-NFR-stack.maintainability.ui-design-tool`, `REQ-FR-ui.experience.gui-implementation`, `REQ-FR-ui.experience.customization`
**Supersedes:** `ADR-IMPL.PROCESS.ui-design-pencil-adoption`
**Решение (кратко):** Зафиксировать contract-first дизайн-систему: источник истины — токены, компонентный манифест, GUI-дерево и направление UI в репозитории; `.pen` выводится из рабочего процесса и архивируется только после parity-аудита.
**Ключевые ограничения:** Дизайн-контракт хранится и ревьюится в Git; Pencil/`.pen` не являются источником истины; внешние визуальные редакторы допустимы только как черновики и требуют отдельного ADR.

## Контекст

`REQ-NFR-stack.maintainability.ui-design-tool` требует единый инструмент UI-проектирования, который обеспечивает низкопороговый командный доступ, экспорт в формат, пригодный для хранения в репозитории, интеграцию с рабочим процессом разработки и хранение спецификаций вместе с кодом.

Действующий `ADR-IMPL.PROCESS.ui-design-pencil-adoption` (2026-05-09) закрепил Pencil.dev и формат `.pen`, однако фактическое состояние репозитория ему не соответствует:

- в `design/` находятся 28 страниц `pages/*.pen`, библиотека `ui-kit.lib.pen`, `gui-tree.yaml` и `README.md`;
- `design/README.md` одновременно говорит о Penpot и описывает `.pen`/Pencil-инструкции;
- ADR по кастомизации и `apps/services/frontend/src/assets/tokens.css` ссылаются на `design/frontend.pen`, которого в `design/` нет;
- в репозитории нет конвертера `.pen` в проверяемый контракт, а план `feature-ui-design-system-contract.md` фиксирует отсутствие компонентного манифеста, визуальных baseline и a11y-гейтов.

План `.ai-factory/plans/feature-ui-design-system-contract.md` уже содержит решение вывести `.pen` из source of truth: канонические артефакты — `design/tokens.json`, `design/manifest.json`, `design/gui-tree.yaml`, `design/direction/` и `design/UI-ACCEPTANCE.md`; визуальные и a11y-гейты выполняются на Vue-приложении через Playwright/axe. Настоящий ADR формализует этот выбор и заменяет Pencil-ADR.

## Требование-источник

- Нефункциональное требование: [`REQ-NFR-stack.maintainability.ui-design-tool.yaml`](../nonfun-req/REQ-NFR-stack.maintainability.ui-design-tool.yaml)
- Функциональные требования: [`REQ-FR-ui.experience.gui-implementation.yaml`](../fun-req/REQ-FR-ui.experience.gui-implementation.yaml), [`REQ-FR-ui.experience.customization.yaml`](../fun-req/REQ-FR-ui.experience.customization.yaml)
- C4-модель: [workspace.dsl](../c4/workspace.dsl)
- Evidence as-is: `design/`, `apps/services/frontend/package.json`, `apps/services/frontend/src/assets/tokens.css`, `.ai-factory/plans/feature-ui-design-system-contract.md`

## Решение

Принять **contract-first дизайн-систему** как единый источник истины UI-дизайна VEDO Core.

1. **Канонические артефакты в репозитории:**
   - `design/tokens.json` — нормализованный DTCG-контракт дизайн-токенов (primitive → semantic → mode); из него генерируются CSS-переменные;
   - `design/manifest.json` — компонентный манифест: слои, props, slots, events, states, testids, примеры;
   - `design/gui-tree.yaml` — структура экранов/маршрутов/компонентов без привязки к `.pen`;
   - `design/direction/` — зафиксированное направление ui-ux-pro-max (MASTER, ADHERENCE, immutable JSON-записи);
   - `design/UI-ACCEPTANCE.md` — критерии приёмки UI и правила review.
2. **Код и токены:** Vue 3 (Composition API, TypeScript) остаётся; CSS custom properties остаются механизмом темизации; переход на Tailwind или другую UI-библиотеку не вводится этим решением. Изменения дизайна вносятся через MR в канонические артефакты и компоненты, а не через внешний файл.
3. **Управление изменениями:** новые `.pen`-файлы не создаются. Существующие `.pen` замораживаются, проходят parity-аудит и переносятся в `design/archive/pen/` как read-only исторический артефакт. Живые ссылки на `.pen`, `design/frontend.pen` и `ui-kit.lib.pen` удаляются из правил, спецификаций, кода, документации и traceability.
4. **Проверяемость:** миграция и последующие изменения проходят через:
   - `tokens:check` и token-lint/contrast (текст ≥ 4.5:1, границы/focus ≥ 3.0:1);
   - `manifest:check`, `style:unification` и `gui-tree:validate`;
   - Playwright visual regression и axe для ключевых маршрутов;
   - проверку отсутствия живых `.pen`-ссылок вне архива и исторических записей.
5. **Порядок миграции:** выполняется по плану `.ai-factory/plans/pen-to-design-system-contract-migration.md`; он опирается на задачи `feature-ui-design-system-contract.md` и задаёт gating для архивирования `.pen`.
6. **Замена решения:** `ADR-IMPL.PROCESS.ui-design-pencil-adoption` получает статус `ЗАМЕНЕНО`. Ссылки на `design/frontend.pen` в `ADR-DES.UI.design-system-customization-strategy` и требованиях обновляются в рамках миграции.

## Фактический baseline Lattice v3 (2026-12-24)

- **Токены:** семантические роли dark/light и `--control-height-sm/md/lg` (32/40/44 px); радиусы `radius-sm/md/lg/xl/full`; единая шкала отступов `--space-*` без legacy-алиасов `--spacing-*`.
- **Типографика:** Inter для всего UI (headings, labels, buttons, inputs, select); JetBrains Mono только для кода, ID, SHA, IRI, SPARQL, SHACL, diff и `kbd`; оба шрифта self-hosted WOFF2, runtime font CDN и hardcoded font stacks запрещены. `input/select/textarea/button` наследуют UI-шрифт.
- **Элементы управления:** ui-kit и формы используют единый масштаб `sm 32 px / md 40 px / lg 44 px`, фон `surface-sunken`, hover `primary-border`, focus-visible 2 px, disabled/loading и touch target ≥ 44×44 px.
- **Темы:** dark/light через `data-theme`, сохранение выбора, системная тема до первого рендера без вспышки, `color-scheme` и `accent-color` для нативных контролов.
- **Состояния:** loading/empty/error/disabled для экранов и контролов; `prefers-reduced-motion` отключает transitions, animations и spinner; dialog/palette удерживают фокус, закрываются по Esc и возвращают фокус.
- **Общие поверхности и контролы:** UI-kit `PrimaryButton`, `GhostButton`, `LinkButton`, `IconButton`, `Panel`, `StatCard`, `Tab`, `Checkbox`, `TextInput`, `Select`, `InputGroup`, `SearchInput`; layout `PageShell`, `PageHeader`, `ProjectPage`, `ProjectContextBar`, `ListPagePanel`; общий слой `src/styles/unification.css` задаёт плоские `.ui-card`/`.ui-panel`/`.ui-form-card`, списки `.ui-list-panel`/`.ui-list-row`/`.ui-table`, `.ui-link` и формы; эталон списочного паттерна — GroupsPage (панель, вкладки, toolbar, строки-разделители), страницы/формы не дублируют базовые `.btn*`, `.tab*`, `.form-*`, `.ui-*` scoped-стили.
- **Гейты:** `tokens:check`, `token-contrast` (58/58, включая `primary-text/primary-muted`), `token-lint`, `manifest:check`, `style:unification`, `gui-tree:validate`, `design:refs`, `typecheck`, `build`, Playwright visual/axe. `style:unification` детерминированно проверяет все `.vue`-компоненты, страницы и формы: локальные shared-control стили, каркас страниц, raw-кнопки/контролы на страницах и в формах, наличие обязательных примитивов в manifest.
- **Редактор онтологии (2026-12-28):** сохраняет full-bleed shell (без ProjectPage) и добавляет fullscreen toggle; три панели — ClassTree с toolbar (create class, favorites, tree/list, expand/collapse all), центр Objects/Graph (TBox/ABox, 2D/3D, 2D scope full/neighborhood с центрированным классом и прогрессивным раскрытием), entity-card PropertyPanel с Back-контекстом и AI suggestions; организмы редактора используют shared UI-kit примитивы (`Tab`, `GhostButton`, `PrimaryButton`, `IconButton`, `Select`, `Checkbox`, `DropdownMenu`, `SegmentedControl`, `ExpandableSection`, `Panel`) без локальных дублей shared-control; выбранный класс использует `--primary-text` на `--primary-muted` (контраст ≥4.5:1 в dark/light), touch targets ≥44 px на mobile; legacy toolbar «Иерархия классов / Граф TBox / Граф ABox» и generic dropdown «Создать» удалены.

## Рассмотренные альтернативы

1. **Продолжить использовать Pencil/.pen.** Отклонено: инструмент не устраивает команду, а `.pen` не образует проверяемого контракта в репозитории; текущие ссылки на `design/frontend.pen` уже противоречат фактическому составу `design/`.
2. **Перейти на Penpot как новый визуальный редактор.** Отложено: Penpot упомянут в `design/README.md`, но текущие `.pen`-файлы — формат Pencil; в репозитории нет конвертера/регламента импорта, а хранение единственной копии дизайна вне Git не соответствует требованию о хранении спецификаций вместе с кодом. При необходимости canvas решение оформляется отдельным ADR.
3. **Внешний SaaS-редактор (Figma и аналоги).** Отклонено/отложено: в проектных артефактах такой процесс не зафиксирован; облачный файл становится внешним источником истины, что требует отдельного ADR, регламента экспорта и проверки лицензий/доступа.
4. **Только Vue-код без токенов и манифеста.** Отклонено: теряется контракт дизайна, состояния компонентов и возможность автоматически проверять дрейф токенов/маршрутов; contract-first сохраняет проверяемые артефакты и связь с SDD.

## Последствия

**Положительные:**
- Дизайн-решения хранятся в Git и ревьюятся в MR вместе с кодом и спецификациями.
- Токены, компоненты, маршруты и состояния проверяются автоматически; дрейф выявляется в CI.
- Нет зависимости от конкретного графического редактора и формата `.pen`.
- Требование `REQ-NFR-stack.maintainability.ui-design-tool` выполняется через единый repo-контракт и интегрированный workflow.

**Отрицательные и смягчение:**
- Потеря привычного визуального canvas для быстрых набросков. Смягчение: `design/direction/` и `preview.html` для направления, при необходимости — Storybook/Histoire как каталог компонентов (отдельное решение) или внешний редактор только для черновиков.
- Стоимость миграции существующих `.pen` и обновления ссылок. Смягчение: parity-аудит до архивирования, read-only архив, поэтапные коммиты и автоматическая проверка живых ссылок.
- Риск потери неочевидных визуальных решений из `.pen`. Смягчение: parity-аудит фиксирует соответствие страниц маршрутам/компонентам/состояниям; архив и git-история сохраняются.

## Связанные артефакты

- `.ai-factory/plans/feature-ui-design-system-contract.md` — полный план внедрения контрактной дизайн-системы.
- `.ai-factory/plans/pen-to-design-system-contract-migration.md` — план миграции с `.pen` на contract-first.
- `design/README.md` — актуальные правила работы с дизайн-артефактами после миграции.
- `design/customization-variables.md` — производный справочник CSS-переменных.
- `specs/adr/ADR-IMPL.PROCESS.ui-design-pencil-adoption.md` — заменённое решение.