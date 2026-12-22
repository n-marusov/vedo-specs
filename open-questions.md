# Открытые вопросы и TBD — VEDO Hub

> Реестр лакун требований и незакрытых решений. Любой `TBD` в артефактах
> спецификации обязан иметь запись здесь. Артефакт с незакрытым `TBD`
> не считается готовым.

## Оглавление

- [1. Резюме](#1-резюме)
- [2. Реестр вопросов](#2-реестр-вопросов)
- [3. Итог](#3-итог)

## 1. Резюме

Вопросы сгруппированы по областям; префикс ID соответствует области.
Ни один вопрос не блокирует формальную структуру корпуса, но `TBD-api1`,
`TBD-api1` и `TBD-auth4` блокируют публичную публикацию API и модель прав; `TBD-process3` закрыт решением 2026-12-19.

| Категория | Кол-во | Блокирует MVP |
|-----------|--------|---------------|
| API и контракты | 2 | да |
| Процесс и HITL | 1 | да |
| Безопасность и capability-модель | 1 | да |
| Публичный просмотр | 1 | нет |
| Инфраструктура serving-store | 1 | нет |
| AI-агентные возможности | 7 | нет |
| Стратегия и сегмент (ICP) | 1 | нет |
| Цены и монетизация | 1 | нет |
| Календарный план | 1 | нет |
| Масштаб производительности | 1 | нет |
| Маппинг реляционных данных | 1 | нет |
| Порог пилота MVP | 1 | нет |
| BYO LLM (провайдер, приватность, совместимость) | 3 | нет |

## 2. Реестр вопросов

| ID | Вопрос | Источник | Затрагивает | Владелец | Статус |
|----|--------|----------|-------------|----------|--------|
| `TBD-api1` | Убрать `/api/v1/ontologies/{id}` из публичной поверхности и оставить только project-scoped пути? Решение определяет, является ли плоский ontology-путь поддерживаемым контрактом или удаляется до релиза. | `.ai-factory/RESEARCH.md` (Active Summary); [known-issues.md](known-issues.md#ki-002) | `VF6`, `VF16`, `REQ-FR-*` | domain-architect | `open` |
| `TBD-api2` | Перейти в GraphQL с `ontology_id` на `project_id` + `branch`, добавить cursor-пагинацию и DataLoader? Без решения схема остаётся привязанной к старой модели 1:1. | `.ai-factory/RESEARCH.md` (Active Summary); [vision.md](vision.md) §2.2 (`VF16`) | `VF16`, `REQ-FR-*`, GraphQL-контракт | domain-architect | `open` |
| `TBD-process3` | **Закрыт решением 2026-12-19:** «без участия человека» = только создание и наполнение в песочнице агента; merge в песочнице выполняет `deterministic-gate` по структурной проверке; вне песочницы, принятие черновика, destructive-операции и публикация требуют человека. P0 пересмотрен по радиусу поражения. | [ADR-DES.SECURITY.agent-autonomy-boundary](adr/ADR-DES.SECURITY.agent-autonomy-boundary.md); `BR-integrity.agent-autonomy-boundary`; `REQ-NFR-security.security.llm-write-human-approval` | `VF3`, `VF14`, `VF18`, `BR-*`, `REQ-NFR-security.security.llm-write-human-approval` | platform-owner | `closed` |
| `TBD-auth4` | Модель capability: отдельный bot-пользователь или `principal_type` в membership? Решение определяет форму membership, аудит и ограничения сервисных токенов. | `.ai-factory/RESEARCH.md` (Active Summary); [known-issues.md](known-issues.md#ki-004) | `VF17`, `BR-*`, требования к membership | domain-architect | `open` |
| `TBD-public5` | Форма публичного API: плоский `/public/snapshots/{id}` или вложенный `/public/projects/{pid}/releases/{id}`? Влияет на публичный просмотр и кэширование. | `.ai-factory/RESEARCH.md` (Active Summary); [vision.md](vision.md) §2.2 (`VF11`) | `VF11`, публичные контракты, `public-browse-api` | domain-architect | `open` |
| `TBD-adr1` | **Закрыт 2026-12-19:** источник требования для MCP — `REQ-FR-agent.model.retrieve` (read-only модель для внешнего агента) и `REQ-FR-agent.assist.propose-changes`; perimeter-формулировка ADR исправлена. | [adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md](adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md); [adr/ADR-DES.INTEGRATION.agent-model-access.md](adr/ADR-DES.INTEGRATION.agent-model-access.md) | `ADR-DES.INTEGRATION.mcp-server-query-adoption`, `REQ-FR-agent.model.retrieve` | specs-maintainer | `closed` |
| `TBD-adr2` | Для ADR о шаблонах через форки не указан источник-требование. | [adr/ADR-DES.PROCESS.templates-via-forks.md](adr/ADR-DES.PROCESS.templates-via-forks.md) | `ADR-DES.PROCESS.templates-via-forks` | specs-maintainer | `open` |
| `TBD-adr3` | Для ADR об opt-in NL-запросов не указан источник-требование. | [adr/ADR-DES.SECURITY.nl-query-opt-in-mandate.md](adr/ADR-DES.SECURITY.nl-query-opt-in-mandate.md) | `ADR-DES.SECURITY.nl-query-opt-in-mandate` | specs-maintainer | `open` |
| `TBD-adr4` | Для ADR о структуре репозитория не указан источник-требование. | [adr/ADR-IMPL.PROCESS.repository-layout-strategy.md](adr/ADR-IMPL.PROCESS.repository-layout-strategy.md) | `ADR-IMPL.PROCESS.repository-layout-strategy` | specs-maintainer | `open` |
| `TBD-adr5` | Для ADR о языковом стеке микросервисов не указан источник-требование. | [adr/ADR-IMPL.STACK.microservice-language-stack-strategy.md](adr/ADR-IMPL.STACK.microservice-language-stack-strategy.md) | `ADR-IMPL.STACK.microservice-language-stack-strategy` | specs-maintainer | `open` |
| `TBD-adr6` | Для ADR о стратегии портов не указан источник-требование и уточнена дата. | [adr/ADR-IMPL.STACK.port-mapping-strategy.md](adr/ADR-IMPL.STACK.port-mapping-strategy.md) | `ADR-IMPL.STACK.port-mapping-strategy` | specs-maintainer | `open` |
| `TBD-adr7` | ADR ссылается на отсутствующий ADR о Go-стратегии collaboration-сервиса: восстановить решение или снять ссылку. | [adr/ADR-IMPL.INTEGRATION.commenting-service-architecture.md](adr/ADR-IMPL.INTEGRATION.commenting-service-architecture.md) | `ADR-IMPL.INTEGRATION.commenting-service-architecture` | specs-maintainer | `open` |
| `TBD-adr8` | ADR ссылается на отсутствующий ADR о branch-based collaboration: восстановить решение или снять ссылку. | [adr/ADR-IMPL.INTEGRATION.commenting-service-architecture.md](adr/ADR-IMPL.INTEGRATION.commenting-service-architecture.md) | `ADR-IMPL.INTEGRATION.commenting-service-architecture` | specs-maintainer | `open` |
| `TBD-adr9` | ADR ссылается на отсутствующий ADR о stub-репозитории: восстановить решение или снять ссылку. | [adr/ADR-IMPL.PROCESS.repository-layout-strategy.md](adr/ADR-IMPL.PROCESS.repository-layout-strategy.md) | `ADR-IMPL.PROCESS.repository-layout-strategy` | specs-maintainer | `open` |
| `TBD-cb252b54` | ADR ссылается на отсутствующее требование `REQ-FUN.API.templates-catalog`: восстановить требование или снять ссылку. | `.ai-factory/RESEARCH.md` (Active Summary) | `ADR-DES.INFRA.ai-orchestration-service-strategy` | domain-architect | `open` |
| `TBD-316973b9` | ADR ссылается на отсутствующее требование `REQ-FUN.API.templates-definition`: восстановить требование или снять ссылку. | `.ai-factory/RESEARCH.md` (Active Summary) | `ADR-DES.INFRA.ai-orchestration-service-strategy` | domain-architect | `open` |
| `TBD-acd028d8` | ADR ссылается на отсутствующее требование `REQ-FUN.API.templates-import`: восстановить требование или снять ссылку. | `.ai-factory/RESEARCH.md` (Active Summary) | `ADR-DES.INFRA.ai-orchestration-service-strategy` | domain-architect | `open` |
| `TBD-8a55cd23` | ADR ссылается на отсутствующее требование `REQ-FUN.API.templates-versioning`: восстановить требование или снять ссылку. | `.ai-factory/RESEARCH.md` (Active Summary) | `ADR-DES.INFRA.ai-orchestration-service-strategy` | domain-architect | `open` |
| `TBD-req1` | Легаси-требование ссылается на атомарный идентификатор, которого нет в реестре миграции (9 случаев в семействах graph-navigation и sparql-gui): восстановить требование или снять ссылку. Исходные идентификаторы сохранены в JSONL-логе (`req.unknown_id`). | — | 9 `REQ-FR-*` | specs-maintainer | `open` |
| `TBD-trace` | Легаси-требование не называет источник (use case, user story или бизнес-правило): трассировочная связь не установлена и не выводится. | — | 159 `REQ-FR-*` | specs-maintainer | `open` |
| `TBD-infra6` | Механизм загрузки serving-store: neosemantics или собственный mapper? Влияет на второй Neo4j, публикацию снимков и проверку целостности. | `.ai-factory/RESEARCH.md` (Active Summary); [known-issues.md](known-issues.md#ki-001) | `VF11`, `REQ-NFR-*`, ADR публикации | platform-owner | `open` |
| `TBD-covapi1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covcross1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covdata1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covdoc1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covgeneral1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covinfra1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covintegration1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covops1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covperf1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covprocess1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covsecurity1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covstack1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covsup1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-covui1` | Покрытие P0-требований тестами в области не подтверждено: добавить `Validates:`-аннотации или закрыть разрыв. | [qa/gates.yaml](qa/gates.yaml) | P0 требования области | qa-lead | `open` |
| `TBD-icp` | Какой сегмент первичный: команды из 3–10 инженеров знаний в средних/крупных организациях или сообщество/не-IT-пользователи? От решения зависят позиционирование §1.5, приоритеты `G1–G3/G9` и roadmap. | [vision.md](vision.md) §1.1, §1.5 | `VF1–VF3`, `VF14`, `VF17`, `G1–G3`, `G9` | product-owner | `open` |
| `TBD-pricing` | Каковы цены, лимиты и юнит-экономика тиров Community/Pro/Team/Enterprise и готовность целевых покупателей платить? | [vision.md](vision.md) §2.10, §2.8 (`A13`) | `D13`, `G4`, `G6`, `§2.10` | product-owner + finance | `open` |
| `TBD-calendar` | Какая календарная дата старта и абсолютные сроки кварталов/этапов? До фиксации сроки в `G*` и roadmap относительные. | [vision.md](vision.md) §1.3, §2.6, §2.8 (`A14`) | `G1–G10`, `§2.6` | product-owner | `open` |
| `TBD-scale-1m` | Обоснован ли целевой масштаб 1 млн аксиом (~4 млн триплетов) для реальных онтологий первичного сегмента или достаточно меньшего/нужен больший? | [vision.md](vision.md) §1.3 (`G1`), §2.8 (`A10`); `REQ-NFR-perf.performance-efficiency.performance` | `G1`, `D2`, `REQ-NFR-perf.performance-efficiency.performance` | product-owner + tech-lead | `open` |
| `TBD-relational-mapping-scope` | Маппинг реляционных таблиц/БД → онтология: разовый импорт с повторным запуском или регулярная live-синхронизация? Рекомендуемый дефолт — разовый снимок без live-синхронизации. | [vision.md](vision.md) §1.2, §1.3 (`G3`), §2.7 (#13) | `G3`, `VF6`, `VF8`, `VF10` | product-owner + domain-architect | `open` |
| `TBD-mvp-pilot-threshold` | Пороги успеха пилота MVP (доля участников, доходящих до Коммита/MR без помощи; доля возвращающихся; доля фактов, принятых без правки) — фиксированные значения до пилота или оценка по итогам? | [vision.md](vision.md) §2.5 | `§2.5`, `D1`, `D11` | product-owner | `open` |
| `TBD-agent-sandbox-owner` | Кто владелец песочницы агента: service account организации, личный Проект пользователя с признаком «агентский» или отдельный Проект, создаваемый платформой? От решения зависят аудит, перенос и ответственность за черновик. | [vision.md](vision.md) §2.2 (`VF18`); `ADR-DES.API.write-path-invariant` | `VF18`, `TBD-auth4`, `BR-integrity.agent-autonomy-boundary`, `REQ-FR-agent.sandbox.create-draft` | domain-architect (auth/membership), с platform-owner | `open` |
| `TBD-agent-mcp-surface` | Какие инструменты модели для агента отдавать через MCP, а какие через REST: расширить MCP инструментами модели/версии или оставить MCP только для introspection и запросов? | [vision.md](vision.md) §2.2 (`VF10`, `VF18`); [adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md](adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md) | `VF10`, `VF18`, `ADR-DES.INTEGRATION.mcp-server-query-adoption`, `ADR-DES.INTEGRATION.agent-model-access`, `REQ-FR-agent.model.retrieve` | domain-architect | `open` |
| `TBD-formal-rule-expressiveness` | Какова выразимость формальных правил: только структурные ограничения или расширенные логические ограничения? От этого зависит покрытие проверок и зависимость от внешнего reasoner. | [vision.md](vision.md) §2.2 (`VF18`) | `VF18`, `REQ-FR-api.contract.validation-pr`, `BR-integrity.formal-rules-versioned`, `REQ-FR-agent.rules.validate` | platform-owner с онтологом | `open` |
| `TBD-agent-embedding-trigger` | Критерий возврата к эмбеддингам: считать ли провал приёмочного сценария «найди похожий класс» на метках и структуре достаточным для пересмотра? | [vision.md](vision.md) §2.2 (`VF18`) | `VF18`, `VF10`, `REQ-FR-agent.model.retrieve` | platform-owner | `open` |
| `TBD-agent-draft-responsibility` | Кто отвечает за семантику черновика до принятия в рабочий Проект: владелец песочницы, запросивший пользователь или платформа? | [vision.md](vision.md) §2.2 (`VF18`) | `VF18`, `REQ-NFR-security.security.llm-write-human-approval`, `BR-integrity.agent-autonomy-boundary`, `REQ-FR-agent.sandbox.create-draft` | platform-owner | `open` |
| `TBD-gate-policy-authority` | Кто вправе менять политику детерминированного гейта и как это ограничено: platform admin с аудитом, dual control/security или владелец песочницы? | [vision.md](vision.md) §2.2 (`VF18`) | `VF18`, `ADR-DES.API.write-path-invariant`, `ADR-DES.SECURITY.agent-autonomy-boundary`, `REQ-NFR-security.security.deterministic-gate` | platform-owner + security | `open` |
| `TBD-agent-pilot-threshold` | Порог метрики пилота «автономный черновик»: фиксированная доля черновиков, принятых без переработки структуры, до пилота или оценка по итогам пилота? | [vision.md](vision.md) §2.2 (`VF18`) | `VF18`, `BR-integrity.agent-autonomy-boundary`, `REQ-FR-agent.sandbox.create-draft` | platform-owner | `open` |
| `TBD-llm-byo-scope` | Кто настраивает LLM-провайдера (организация / проект / пользователь) и что делать пользователям без своего ключа: guided BYO, ограниченный demo-режим без биллинга или сужение `G5`? | [vision.md](vision.md) §1.5, §2.5, §2.10; `ADR-BIZ.INFRA.byo-llm-strategy` | `REQ-FR-infra.platform.byo-llm-provider`, `G5`, `VF14` | product-owner + platform-owner | `open` |
| `TBD-llm-byo-privacy` | Как меняются consent, прозрачность и DPA, если LLM-провайдера выбирает пользователь/организация, а не VEDO? | [vision.md](vision.md) §1.7, §2.8 (`A2`); `REQ-FR-api.contract.llm-policy` | `REQ-FR-infra.platform.byo-llm-provider`, `REQ-NFR-security.security.byo-llm-endpoint`, `VF14`, `VF16` | security-lead + legal | `open` |
| `TBD-llm-provider-compat` | Какие провайдеры и возможности обязательны для BYO: OpenAI-compatible `/v1/chat/completions`, Anthropic, tool calling, streaming, structured output? | [vision.md](vision.md) §2.5; `ADR-DES.API.llm-policy-router-strategy` | `REQ-FR-infra.platform.byo-llm-provider`, `VF14`, `VF16` | domain-architect + tech-lead | `open` |

Правила:

1. Вопрос формулируется как **решение, которое требуется принять**, а не как «что-то уточнить».
2. Каждый вопрос ссылается на артефакт-источник (файл и раздел).
3. Статусы: `open` → `in progress` → `closed` (с указанием артефакта-решения).
4. Закрытие вопроса обновляет исходный артефакт (убирается метка `TBD`).

## 3. Итог

Корпус может двигаться к реализации с открытыми `TBD`, если они
зарегистрированы и не блокируют P0-гейты [qa/gates.yaml](qa/gates.yaml).
Блокирующие вопросы (`TBD-api1`, `TBD-auth4`) должны быть закрыты
до публикации публичного API и включения записи ИИ-агентов.
