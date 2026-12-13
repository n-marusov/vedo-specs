# ADR-DES.DATA.decommission-archive-retention-strategy

**Дата:** 2026-05-17
**Статус:** ПРИНЯТО
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** DATA
**Требования-источники:**

```text
REQ-NFR-data.reliability.decommission-archive-retention
REQ-NFR-data.functional-suitability.decommission-export
REQ-NFR-data.functional-suitability.secure-erase
```

**Решение (кратко):** Установить обязательный состав decommission archive, сроки retention по категориям артефактов, SLA отзыва доступов и критерий завершения archivecomplete=true.
**Ключевые ограничения:** **Плюсы:** воспроизводимый audit trail и формализованная передача знаний.; **Минусы:** рост требований к архивному хранилищу.; **Смягчение:** tiered storage и классификация артефактов по срокам хранения.

## Контекст

Артефакты decommission хранились без единого обязательного состава и retention-политики. Это мешало аудиту, передаче знаний и последующему compliance review.

## Требование-источник

- `decommission-archive-retention.md`
- `decommission-export.md`
- `secure-erase.md`

## Решение

Установить обязательный состав decommission archive, сроки retention по категориям артефактов, SLA отзыва доступов и критерий завершения `archive_complete=true`.

## Рассмотренные альтернативы

- Архив только export-пакета — отклонено (нет security/compliance доказательств).
- Retention без immutable storage — отклонено (риск неаудируемых изменений).

## Последствия

- **Плюсы:** воспроизводимый audit trail и формализованная передача знаний.
- **Минусы:** рост требований к архивному хранилищу.
- **Смягчение:** tiered storage и классификация артефактов по срокам хранения.

---
