# ADR-IMPL.STACK.lefthook-adoption

<!-- Контракт: [`_contract.yaml`](_contract.yaml) · README: [`README.md`](README.md) · Протокол: [`../AGENTS.md`](../AGENTS.md) -->

**Статус:** ПРИНЯТО
**Дата:** 2026-12-21
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** STACK
**Требования-источники:**

```text
REQ-FR-process.workflow.linting-static-analysis
REQ-FR-process.workflow.ci-cd-procedures
```

**Решение (кратко):** Использовать Lefthook 2.1.x как единый менеджер Git-хуков для pre-commit и pre-push проверок в монорепозитории VEDO Core.
**Ключевые ограничения:** Единый `lefthook.yml` в корне репозитория; локальные хуки быстрые и не заменяют CI-гейты; один кроссплатформенный Go-бинарник без runtime-зависимостей; проверки запускаются по staged/затронутым файлам.

## Контекст

VEDO Core — полиглотный монорепозиторий: Go, Rust, Python, TypeScript/Vue, а также SDD-корпус в git-сабмодуле `specs/` и OpenAPI-контракты. Требования `REQ-FR-process.workflow.linting-static-analysis` и `REQ-FR-process.workflow.ci-cd-procedures` фиксируют обязательный линтинг и CI-проверки для всех языков, но запуск этих проверок только в CI даёт позднюю обратную связь и пропускает дефекты в удалённую ветку.

Нужен локальный механизм, который:

- запускает быстрые проверки перед коммитом и более тяжёлые — перед push;
- работает одинаково на Linux, macOS и Windows;
- поддерживает фильтрацию по staged-файлам, глобам, исключениям и автофиксацию с повторным `git add`;
- позволяет описывать локальные команды и скрипты разных языков в одном конфиге без управления отдельными окружениями хуков;
- оставляет CI обязательным источником истины и не блокирует экстренный обход (`LEFTHOOK=0`).

Фактическое состояние репозитория (evidence as-is):

- `lefthook.yml` в корне описывает `pre-commit` (generic checks, SDD `specs-validate-fast`, OpenAPI drift, Ruff, Biome, gofmt/vet, cargo fmt), `pre-push` (JSON/YAML, golangci-lint, cargo clippy, go mod tidy) и пользовательские задачи `specs-fast`, `specs-full`, `format`;
- `apps/services/frontend/package.json` фиксирует `lefthook: ^2.1.10` и запускает `lefthook install` в `postinstall`;
- `Makefile` предоставляет `install-hooks`, `uninstall-hooks`, `run-hooks`, `validate-hooks`;
- `.ai-factory/RULES.md` уже закрепляет Lefthook как обязательный инструмент pre-commit-проверок;
- `README.md` и `docs/antora/developer-guide/modules/ROOT/pages/development.adoc` документируют установку и запуск хуков.

## Требование-источник

- Функциональные требования: `REQ-FR-process.workflow.linting-static-analysis`, `REQ-FR-process.workflow.ci-cd-procedures`
- Бизнес-правила: не применимо
- Нефункциональные требования: не применимо (требования к инструменту хуков вытекают из процесса линтинга и CI/CD)
- C4-модель: [workspace.dsl](../c4/workspace.dsl)
- Evidence as-is (код): `lefthook.yml`, `apps/services/frontend/package.json`, `Makefile`, `.ai-factory/RULES.md`, `docs/antora/developer-guide/modules/ROOT/pages/development.adoc`

## Решение

Принять **Lefthook 2.1.x** как единый менеджер Git-хуков VEDO Core.

Ключевые положения:

1. Единственный источник конфигурации хуков — `lefthook.yml` в корне монорепозитория; `min_version: 2.1.0`, `assert_lefthook_installed: true`, `glob_matcher: doublestar`, `run_timeout: 120`.
2. `pre-commit` выполняет быстрые проверки, релевантные staged-файлам: generic checks, быструю валидацию SDD-корпуса, проверку дрейфа OpenAPI, Ruff с закреплённой версией `uvx ruff@0.15.21` и `stage_fixed`, Biome для frontend и publish-browse-ui, gofmt/vet и cargo fmt.
3. `pre-push` выполняет более тяжёлые последовательные проверки (`piped: true`): JSON/YAML, golangci-lint, cargo clippy, go mod tidy.
4. Пользовательские задачи `specs-fast`, `specs-full`, `format` запускаются через `lefthook run` и дублируют/упрощают локальные сценарии разработчика.
5. Установка хуков выполняется через `pnpm install` (frontend `postinstall`) или `make install-hooks`; проверка конфигурации — `make validate-hooks`.
6. Локальные хуки не заменяют CI-гейты: CI остаётся обязательным для merge; экстренный обход хука (`LEFTHOOK=0 git commit`) допустим только как осознанное исключение и не отменяет CI.

## Рассмотренные альтернативы

1. **pre-commit (Python-фреймворк).** Отклонено: требует Python-рантайма и управления окружениями хуков, ориентирован на hook-репозитории и `.pre-commit-config.yaml`; для полиглотных локальных команд и скриптов, уже описанных в `lefthook.yml`, даёт больше накладных расходов и менее прямой маппинг на текущие задачи.
2. **prek (Rust-совместимая замена pre-commit).** Отклонено на текущем этапе: сильные стороны — один Rust-бинарник, скорость, совместимость с pre-commit, `repo: builtin`, workspace-режим и управляемые окружения; однако модель конфигурации и хуков центрирована на `.pre-commit-config.yaml`/`prek.toml`, а текущий репозиторий уже использует локальные скрипты и оркестрацию `lefthook.yml`. Миграция добавит риск изменения поведения проверок без продуктовой выгоды. Пересмотреть, если понадобится каталог закреплённых внешних pre-commit-хуков и единый workspace-режим.
3. **Husky + lint-staged.** Отклонено: JS-ориентированная экосистема, слабее подходит для оркестрации Go/Rust/Python-проверок и pre-push-цепочек в монорепозитории.
4. **Только CI без локальных хуков.** Отклонено: поздняя обратная связь, больше циклов исправления и «грязных» push-ов; не соответствует цели быстрого локального feedback loop.
5. **Собственные shell-скрипты в `.git/hooks`.** Отклонено: ручная установка, отсутствие переносимости между машинами и ОС, сложность сопровождения и версионирования.

## Последствия

Положительные:

- Единый конфиг и единая точка входа для pre-commit/pre-push проверок во всех языках монорепозитория.
- Быстрый локальный feedback loop: фильтрация по staged-файлам, глобам и исключениям, параллельный/последовательный режимы.
- Один Go-бинарник без runtime-зависимостей; работает на Linux, macOS и Windows.
- `stage_fixed` автоматически возвращает исправленные форматтером файлы в индекс.
- CI-гейты остаются неизменными и обязательными; Lefthook их дополняет, а не заменяет.

Отрицательные и смягчение:

- Локальные хуки можно обойти (`LEFTHOOK=0`). Смягчение: CI-гейты обязательны для merge, а обход — только осознанное исключение.
- Конфигурация `lefthook.yml` требует поддержки при добавлении новых языков/сервисов. Смягчение: изменения хуков проверяются `make validate-hooks` и проходят ревью в Merge Request.
- Версия Lefthook закреплена в `apps/services/frontend/package.json` и `min_version`; обновление требует синхронного изменения lock-файла и проверки на всех ОС. Смягчение: обновление выполняется отдельным MR с прогоном `make validate-hooks` и `make run-hooks`.
- На Windows часть shell-скриптов зависит от `sh`/`bash` и `uv`; отсутствие инструмента должно явно ронять проверку. Смягчение: `assert_lefthook_installed: true`, явные сообщения в Makefile и документации.

## Ссылки

- Конфигурация: `lefthook.yml`
- Установка и команды: `README.md`, `docs/antora/developer-guide/modules/ROOT/pages/development.adoc`
- Правило проекта: `.ai-factory/RULES.md` (п. 7)
- Справочник: `.ai-factory/references/lefthook.md`
- Сравнение альтернатив: `.ai-factory/references/prek.md`
