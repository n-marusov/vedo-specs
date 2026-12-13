# Безопасность — <Название проекта>

## Контракты каталога

- Контракт родительского каталога: [`../_contract.yaml`](../_contract.yaml).
- Протокол выборки: [`../../AGENTS.md`](../../AGENTS.md); машинный индекс: [`../../index/README.md`](../../index/README.md).
- Шаблон: [`_template.threat-model.yaml`](_template.threat-model.yaml); проверяется `validate_yaml.py` и гейтом `GATE-SECURITY`.

Каталог моделей угроз и проверок безопасности (EKAS: Security → STRIDE +
structured YAML + diagrams). Модель угроз связывает активы, границы доверия,
компоненты C4, требования и проверки.

## Для человека

- Модель угроз: `<scope>.threat-model.yaml`; шаблон — [`_template.threat-model.yaml`](_template.threat-model.yaml).
- Метод — STRIDE; критичные угрозы становятся требованиями (`REQ-NFR-*`) и
  проверками (`TC-*`), а не остаются текстом.
- Модель пересматривается при изменении границ доверия, интерфейсов и потоков
  данных.

## Для AI-агента

- **Читать до записи:** [`../README.md`](../README.md), этот README,
  [`_template.threat-model.yaml`](_template.threat-model.yaml), C4-модель,
  NFR безопасности и контракты.
- **Куда писать:** `<scope>.threat-model.yaml`; ID угроз — `T-<NNN>`.
- **Инварианты:** каждая угроза имеет категорию STRIDE, актив, компонент,
  likelihood/impact, меры, связанные требования и проверки; статус —
  `open`/`mitigated`/`accepted`/`transferred`.
- **Не дублировать** требования и меры: ссылайтесь на `REQ-NFR-*` и `TC-*`.
  Не описывайте внутренние детали внешних систем.
- **После изменения** обновите связи с C4/NFR и отметьте критичные угрозы в
  [`../gates.yaml`](../gates.yaml).

---

- [Контроль качества](../README.md) · [C4-модель](../../c4/README.md) · [NFR](../../nonfun-req/README.md) · [YAML-референс](../../../.ai-factory/references/yaml.md)
