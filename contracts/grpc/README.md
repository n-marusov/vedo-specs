# gRPC-контракты VEDO Core

## Контракты каталога

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Протокол выборки: [`../../AGENTS.md`](../../AGENTS.md); машинный индекс: [`../../index/README.md`](../../index/README.md).
- Шаблон: [`_template.proto`](_template.proto); артефакты регистрируются в [`../INDEX.yaml`](../INDEX.yaml).

Каталог gRPC-контрактов в формате **Protocol Buffers (proto3)** (EKAS: RPC →
Protocol Buffers). Авторитетные proto-файлы находятся в этом репозитории —
`apps/shared/proto/<service>/<version>/*.proto`; в `specs/contracts/grpc/`
они не дублируются. Каталог ведёт регистрацию контрактов в
[`../INDEX.yaml`](../INDEX.yaml) (`type: grpc`, `format: proto`, `spec_path` от
корня репозитория), их версии и правила эволюции. Общие типы всех сервисов —
`apps/shared/proto/common/v1/common.proto` (`vedo.common.v1`).

## Зарегистрированные контракты

| id | Proto / сервис | Стороны (from → to) | Версия | Трассировка |
|---|---|---|---|---|
| `contract-grpc-ontology` | `apps/shared/proto/ontology/v1/ontology.proto` — `OntologyService` | `api-gateway`, `document-extractor` → `ontology-service` | 1.0.0 | `VF2` |
| `contract-grpc-versioning` | `apps/shared/proto/versioning/v1/versioning.proto` — `VersioningService` | `api-gateway` → `versioning-service` | 1.0.0 | `VF3` |
| `contract-grpc-auth` | `apps/shared/proto/auth/v1/auth.proto` — `AuthService` | `api-gateway` → `auth-service` | 1.1.0 | `VF17` |
| `contract-grpc-org` | `apps/shared/proto/auth/v1/org.proto` — `OrgService` | `api-gateway` → `auth-service` | 1.0.0 | `VF17` |
| `contract-grpc-commenting` | `apps/shared/proto/commenting/v1/commenting.proto` — `CommentingService` | `api-gateway` → `commenting-service` | 1.0.0 | `VF5` |
| `contract-grpc-ai-orchestration` | `apps/shared/proto/ai-orchestration/v1/ai_orchestration.proto` — `AIOrchestrationService` | `api-gateway`, `document-extractor` → `ai-orchestration-service` | 1.0.0 | `VF14` |
| `contract-grpc-publisher` | `apps/shared/proto/publisher/v1/publisher.proto` — `PublisherService` | `api-gateway` → `publisher-service` | 1.1.0 | `VF11` |
| `contract-grpc-public-browse` | `apps/shared/proto/public_browse/v1/public_browse.proto` — `PublicBrowseService` | `api-gateway` → `public-browse-api` | 1.0.0 | `VF11` |

`document-extractor` вызывает `OntologyService.ApplySequence` и
`AIOrchestrationService.CheckPolicy` / `LogLLMUsage`. `AuthService` содержит
machine principal и capability scopes (`GetMachinePrincipal`,
`GrantCapabilityScope`, `CheckCapability`), `OrgService` — группы, проекты,
участников, видимость, политики, `ForkProject` и `MoveProject`,
`PublisherService` — проектные релизы и DOI (`ListProjectReleases`,
`CreateProjectRelease`, `GetProjectRelease`, `GetProjectReleaseDiff`,
`RegisterReleaseDoi`).

## Для человека

- Рабочий контракт — `.proto` в `apps/shared/proto/`; в этом каталоге ведётся
  регистрация, версия и правила эволюции.
- Форма контракта и правила эволюции — [`_template.proto`](_template.proto).
- Реестр и стороны — в [`../INDEX.yaml`](../INDEX.yaml); политика версий —
  [`../VERSIONING.md`](../VERSIONING.md); тип — `grpc`, формат — `proto`.
- Проверки: `make proto-lint`, `make proto-breaking`, `make proto-generate`;
  после правки реестра — `python scripts/ci/validate_contracts.py` и
  перегенерация `specs/manifest.json` / `specs/index/`.

## Для AI-агента

- **Читать до записи:** [`../README.md`](../README.md), [`../VERSIONING.md`](../VERSIONING.md),
  [`../INDEX.yaml`](../INDEX.yaml), [`_template.proto`](_template.proto) и
  связанную доменную модель.
- **Куда писать:** изменение proto — в `apps/shared/proto/<service>/<version>/`
  (вне `specs/`); регистрацию, версию и стороны — в `../INDEX.yaml`;
  `_template.proto` — только образец, не рабочий контракт.
- **Инварианты:** номера полей не переиспользуются; удалённые номера
  резервируются (`reserved`); новые поля — опциональные новые номера;
  аддитивные изменения — minor-версия, breaking changes — только в новой
  major-версии пакета (`v2`) после депрекации.
- **Не дублировать** рабочие `.proto` в `specs/contracts/grpc/` и не выдумывать
  сервисы/поля, отсутствующие в `apps/shared/proto/`.
- **После изменения** обновите версию и связи в `INDEX.yaml`, перегенерируйте
  stubs (`make proto-generate`) и индекс (`sdd-mcp --root . --reindex` или
  `python scripts/ci/build_manifest.py` + `python scripts/ci/build_index.py`),
  затем прогоните `python tools/scripts/specs-validate.sh --fast`.

---

- [Каталог контрактов](../README.md) · [Общие схемы](../schemas/README.md) · [REST-контракты](../rest/README.md) · [Protocol Buffers-референс](../../../.ai-factory/references/protocol-buffers.md)
