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
`TBD-process3` и `TBD-auth4` блокируют публичную публикацию API и модель прав.

| Категория | Кол-во | Блокирует MVP |
|-----------|--------|---------------|
| API и контракты | 2 | да |
| Процесс и HITL | 1 | да |
| Безопасность и capability-модель | 1 | да |
| Публичный просмотр | 1 | нет |
| Инфраструктура serving-store | 1 | нет |

## 2. Реестр вопросов

| ID | Вопрос | Источник | Затрагивает | Владелец | Статус |
|----|--------|----------|-------------|----------|--------|
| `TBD-api1` | Убрать `/api/v1/ontologies/{id}` из публичной поверхности и оставить только project-scoped пути? Решение определяет, является ли плоский ontology-путь поддерживаемым контрактом или удаляется до релиза. | `.ai-factory/RESEARCH.md` (Active Summary); [known-issues.md](known-issues.md#ki-002) | `VF6`, `VF16`, `REQ-FR-*` | domain-architect | `open` |
| `TBD-api2` | Перейти в GraphQL с `ontology_id` на `project_id` + `branch`, добавить cursor-пагинацию и DataLoader? Без решения схема остаётся привязанной к старой модели 1:1. | `.ai-factory/RESEARCH.md` (Active Summary); [vision.md](vision.md) §2.2 (`VF16`) | `VF16`, `REQ-FR-*`, GraphQL-контракт | domain-architect | `open` |
| `TBD-process3` | Оставить HITL (человеческое утверждение) для ИИ-записей или заменить детерминированными гейтами? Решение меняет жизненный цикл коммита и требования к аудиту. | `.ai-factory/RESEARCH.md` (Active Summary); [vision.md](vision.md) §2.7 | `VF3`, `VF14`, `BR-*`, E2E HITL-сценарии | platform-owner | `open` |
| `TBD-auth4` | Модель capability: отдельный bot-пользователь или `principal_type` в membership? Решение определяет форму membership, аудит и ограничения сервисных токенов. | `.ai-factory/RESEARCH.md` (Active Summary); [known-issues.md](known-issues.md#ki-004) | `VF17`, `BR-*`, требования к membership | domain-architect | `open` |
| `TBD-public5` | Форма публичного API: плоский `/public/snapshots/{id}` или вложенный `/public/projects/{pid}/releases/{id}`? Влияет на публичный просмотр и кэширование. | `.ai-factory/RESEARCH.md` (Active Summary); [vision.md](vision.md) §2.2 (`VF11`) | `VF11`, публичные контракты, `public-browse-api` | domain-architect | `open` |
| `TBD-adr1` | Для ADR о принятии MCP-сервера не указан источник-требование: определить, какое требование он реализует. | [adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md](adr/ADR-DES.INTEGRATION.mcp-server-query-adoption.md) | `ADR-DES.INTEGRATION.mcp-server-query-adoption` | specs-maintainer | `open` |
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

Правила:

1. Вопрос формулируется как **решение, которое требуется принять**, а не как «что-то уточнить».
2. Каждый вопрос ссылается на артефакт-источник (файл и раздел).
3. Статусы: `open` → `in progress` → `closed` (с указанием артефакта-решения).
4. Закрытие вопроса обновляет исходный артефакт (убирается метка `TBD`).

## 3. Итог

Корпус может двигаться к реализации с открытыми `TBD`, если они
зарегистрированы и не блокируют P0-гейты [qa/gates.yaml](qa/gates.yaml).
Блокирующие вопросы (`TBD-api1`, `TBD-process3`, `TBD-auth4`) должны быть закрыты
до публикации публичного API и включения записи ИИ-агентов.
