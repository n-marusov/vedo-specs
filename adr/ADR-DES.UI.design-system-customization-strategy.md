# ADR-DES.UI.design-system-customization-strategy

**Дата:** 2026-05-18
**Статус:** ПРИНЯТО
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** UI
**Требования-источники:**

```text
REQ-FR-ui.experience.customization
```

**Обновлено:** 2026-05-18 — добавлен конкретный перечень CSS-переменных, палитра по умолчанию и артефакт-справочник
**Обновлено:** 2026-12-22 — источник дизайн-токенов перенесён на `design/tokens.json` (см. `ADR-DES.UI.design-system-contract`); ссылки на legacy-файл дизайна удалены
**Обновлено:** 2026-12-23 — палитра, типографика, motion и layout приведены к Lattice v3 (`design/tokens.json`, `design/direction/ADHERENCE.md`); убраны Tailwind-ссылки и устаревшая палитра
**Обновлено:** 2026-12-24 — добавлены control-height токены 32/40/44, единая типографика UI/код, color-scheme/accent-color и политика self-hosted шрифтов без runtime CDN

Зафиксировано изменение статуса (исходный статус: Изменено).

**Решение (кратко):** Принять стратегию кастомизации UI по модели развёртывания: SaaS MVP — только светлая/тёмная тема, on-premise P2 — полная брендовая адаптация, приватное облако P3 — ограниченная кастомизация (цвета и логотип), SaaS Enterprise — по индивид…
**Ключевые ограничения:** SaaS MVP остаётся простым и дешёвым в поддержке.; Корпоративные клиенты/on-premise получают понятный путь брендовой адаптации.; CSS-переменные дают низкую стоимость базовой темизации.

## Контекст

VEDO Core поставляется в нескольких моделях развёртывания: SaaS, on-premise, приватное облако и выделенный SaaS Enterprise. Корпоративные стандарты UI зависят от заказчика, особенно для Enterprise-клиентов в нефтегазе, ритейле и госсекторе. При этом мультитенантный SaaS не может поддерживать отдельные кастомные темы и компоненты для каждого арендатора без резкого роста стоимости разработки, тестирования и поддержки.

Нужно разделить базовый дизайн VEDO, допустимые специфичные для заказчика настройки, конкретный перечень CSS-переменных для переопределения и границы кастомизации.

## Требование-источник
- `ui-customization.md`

## Решение

Принять стратегию кастомизации UI по модели развёртывания: SaaS MVP — только светлая/тёмная тема, on-premise P2 — полная брендовая адаптация, приватное облако P3 — ограниченная кастомизация (цвета и логотип), SaaS Enterprise — по индивидуальному договору.

SaaS MVP остаётся простым и дешёвым в поддержке благодаря единому интерфейсу. Корпоративные клиенты и on-premise получают понятный путь брендовой адаптации через CSS-переменные без изменения кода. Границы кастомизации (запрет на замену структуры карточек, алгоритмов layout графа и доменной терминологии) защищают UX, accessibility и тестируемость.

Механизм кастомизации — CSS-переменные, директория `customer-overrides/` вне Git-репозитория VEDO. On-premise: файл `customer-overrides/theme.css` загружается после основных стилей. SaaS: кастомизация не поддерживается (единый бренд VEDO Core). Все переменные обязаны иметь fallback (значение по умолчанию).

Разрешённые области: логотип, favicon, футер, атрибуция, страницы 404/403, переводы i18n. Русский язык — обязательный для MVP, английский — запасной вариант. Кастомизация через админку не входит в MVP.

### Exposed CSS Variables

Для переопределения доступны CSS-переменные, генерируемые из `design/tokens.json` в `apps/services/frontend/src/styles/tokens.css` (полный перечень с описанием — в производном `design/customization-variables.md`):

**1. Цветовая схема:** семантические роли `--background`, `--foreground`, `--card`, `--card-foreground`, `--popover`, `--muted`, `--muted-foreground`, `--accent`, `--primary`, `--primary-foreground`, `--primary-text`, `--primary-hover`, `--primary-muted`, `--secondary`, `--destructive`, `--destructive-foreground`, `--destructive-text`, `--border`, `--input`, `--ring`, `--surface-raised`, `--surface-sunken`, `--surface-overlay`; статусные и семантические семейства `--success`, `--warning`, `--info`, `--agent`, `--tool`, `--status-*`, `--diff-*-bg`, `--diff-*-text`, `--graph-*`.

**2. Типографика:** семейства шрифтов (`--font-family-sans`, `--font-family-mono`, `--font-family-heading`), размеры (`--font-size-xs`…`--font-size-3xl`), высота строки (`--line-height-tight/normal/relaxed`), насыщенность (`--font-weight-normal/medium/semibold/bold`).

**3. Отступы:** `--space-0/1/2/3/4/6/8/12/16` на ритме 4/8px; legacy-алиасы `--spacing-*` удалены, единый неймспейс — `--space-*`.

**4. Элементы управления:** `--control-height-sm/md/lg` = 32/40/44 px; ui-kit и формы используют md 40 px, sm 32 px, lg 44 px; touch target ≥ 44×44 px; радиус md 10 px; focus-visible 2 px; нативные select/checkbox/radio следуют теме через `color-scheme` и `accent-color`.

**5. Скругления:** `--radius-sm/md/lg/xl/full` (6 / 10 / 14 / 20 / 9999 px).

**6. Анимации:** `--motion-fast/normal/slow` (120 / 150 / 180 ms), `--motion-easing: cubic-bezier(0.2, 0, 0, 1)`, `--transition-fast/normal/slow`.

**7. Z-index:** `--z-dropdown` 100, `--z-sticky` 200, `--z-overlay` 300, `--z-modal` 400, `--z-toast` 500.

**8. Layout:** `--sidebar-width` 240px, `--sidebar-compact-width` 64px, `--header-height` 56px, `--workspace-tree-width` 280px, `--workspace-inspector-width` 340px, `--workspace-bottom-height` 220px, `--drawer-breakpoint` 1024px, `--touch-target` 44px.

### Default Color Palette (Lattice v3)

Палитра по умолчанию (MVP, `design/tokens.json` version 3.0.0). Используется в SaaS и как fallback для on-premise; CSS-переменные генерируются из токенов, а не задаются вручную.

| Переменная | Dark (primitive) | Light (primitive) | Назначение |
|------------|------------------|-------------------|------------|
| `--background` | `graphite-950` | `porcelain-50` | Canvas |
| `--card` | `graphite-900` | `white` | Поверхность карточек |
| `--primary` | `cobalt-500` | `cobalt-700` | Cobalt action fill |
| `--primary-foreground` | `white` | `white` | Текст на primary |
| `--primary-text` | cobalt light tint | `cobalt-700` | Текст-ссылки/акценты |
| `--foreground` | graphite light tint | graphite-950 | Основной текст |
| `--muted-foreground` | `slate-400` | graphite muted | Второстепенный текст |
| `--border` | graphite border | slate border | Границы (≥ 3:1) |
| `--ring` | cobalt light tint | `cobalt-700` | Focus ring |
| `--destructive` | `rose-400` dark variant | `rose-400` light variant | Опасное действие |
| `--success` | `emerald-400` | emerald dark variant | Успех |
| `--warning` | `amber-400` | amber dark variant | Предупреждение |
| `--info` | info cobalt tint | info cobalt dark | Информация |

Точные hex-значения и семантические семейства cyan (`--graph-individual`, `--tool`), violet (`--graph-property`, `--agent`), amber (`--graph-relation`, `--warning`), emerald (`--status-done`, `--success`), rose (`--status-failed`, `--destructive`) — в `design/tokens.json` и производном `design/customization-variables.md`; CSS-переменные генерируются командой `pnpm tokens:generate`.

### Typography, Spacing, and Other Tokens

Подробный перечень всех переменных — в `design/customization-variables.md`; источник истины — `design/tokens.json` (contract-first, см. `ADR-DES.UI.design-system-contract`). Краткая сводка:

- UI/headings: `Inter` (`--font-family-sans`, `--font-family-heading`); код/ID/SHA/IRI/SPARQL/SHACL/diff/kbd: `JetBrains Mono` (`--font-family-mono`); оба шрифта self-hosted WOFF2 (Latin + Cyrillic), `font-display: swap`; runtime font CDN и hardcoded font stacks запрещены; input/select/textarea/button наследуют UI-шрифт.
- Размеры шрифта: `--font-size-xs` 12px … `--font-size-3xl` 30px (base 14px).
- Базовый ритм отступов: 4/8px (`--space-1` 4px, `--space-2` 8px).
- Скругления: sm 6px, md 10px, lg 14px, xl 20px, full 9999px.
- Длительности переходов: 120ms (fast), 150ms (normal), 180ms (slow); `prefers-reduced-motion` отключает transitions, animations и spinner.
- Контролы: sm 32 px, md 40 px, lg 44 px; touch target ≥ 44×44 px; radius md 10 px.
- Z-index: dropdown 100, sticky 200, overlay 300, modal 400, toast 500.

Тематизация выполняется только CSS custom properties (Vue 3 + CSS, без Tailwind). Значения по умолчанию генерируются командой `pnpm tokens:generate`.

## Рассмотренные альтернативы

| Альтернатива | Причина отклонения |
|--------------|--------------------|
| Полная кастомизация для каждого SaaS-tenant | Слишком дорого поддерживать, тестировать и регрессировать в мультитенантной версии |
| Полный запрет кастомизации | Не подходит on-premise корпоративным клиентам с корпоративными стандартами |
| Кастомизация через админку в MVP | Увеличивает сложность продукта и не нужна для базового SaaS MVP |
| Свободная замена любых компонентов | Ломает UX-согласованность, accessibility, тестируемость и совместимость контрактов |

## Последствия

**Положительные последствия:**
- SaaS MVP остаётся простым и дешёвым в поддержке.
- Корпоративные клиенты/on-premise получают понятный путь брендовой адаптации.
- CSS-переменные дают низкую стоимость базовой темизации.
- Границы кастомизации защищают UX, accessibility и QA-чеклисты.
- Конкретный перечень переменных исключает неоднозначность: заказчик и разработчик знают точные точки кастомизации.
- Единый источник истины: `design/tokens.json` (contract-first, `ADR-DES.UI.design-system-contract`). Артефакт `design/customization-variables.md` — производный (генерируется из `design/tokens.json`).
- Изменение палитры по умолчанию не является breaking change (переменные сохранены, меняются только значения).

**Отрицательные последствия:**
- On-premise кастомизация требует документации и отдельной поддержки сборки.
- Некоторые enterprise-запросы на глубокую перестройку UI будут отклоняться или требовать изменения кода.
- Нужно тестировать минимум стандартную тему и разрешённые override-точки.
- Артефакт-справочник нужно поддерживать в актуальном состоянии при изменении дизайн-системы.

**Меры снижения рисков:**
- Документировать `customer-overrides/`, CSS-переменные и список разрешённых слотов.
- Держать кастомизацию вне основного репозитория VEDO.
- Проверять кастомные темы на базовый контраст, keyboard navigation и отсутствие regressions в основных сценариях.
- Включить `design/tokens.json` в код-ревью при изменении дизайн-токенов (принцип spec-driven: изменяется токен-контракт, CSS-переменные генерируются).

## Related Artifacts

- `design/tokens.json` — единый источник истины для всех дизайн-токенов (contract-first).
- `design/customization-variables.md` — производный артефакт (CSS-переменные, сгенерированные из `design/tokens.json`).
- `ui-customization.md` — исходные требования к кастомизации UI по моделям развёртывания.

---