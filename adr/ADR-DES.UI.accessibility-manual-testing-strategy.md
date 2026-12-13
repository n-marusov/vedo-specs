# ADR-DES.UI.accessibility-manual-testing-strategy

**Дата:** 2026-05-13
**Статус:** ПРИНЯТО
**Домен:** platform
**Поддомен:** architecture
**Область (AREA):** UI
**Требования-источники:**

```text
REQ-NFR-ui.usability.accessibility
```

**Решение (кратко):** Для каждого релиза ввести закрытый перечень accessibility critical user scenarios a1–a12 с соответствующими пользовательскими историями a11y. (a11y.navigation.tree-reader, a11y.navigation.graph-fallback, a11y.search.fulltext-keyboard-key…
**Ключевые ограничения:** Доступность получает воспроизводимые release gates.; P0-сценарии нельзя пропустить без блокировки релиза.; Пользовательские истории напрямую трассируют accessibility coverage.

## Контекст

WCAG 2.1 AA нельзя доказать только automated scan. FTC/accessiBe lessons показывают, что overlay-виджеты и автоматические проверки не подтверждают доступность реальных пользовательских сценариев.

## Требование-источник
- `accessibility.md`
- `user-stories.md`

## Решение

Для каждого релиза ввести закрытый перечень accessibility critical user scenarios a1–a12 с соответствующими пользовательскими историями a11y.* (a11y.navigation.tree-reader, a11y.navigation.graph-fallback, a11y.search.fulltext-keyboard-keyboard, a11y.classes.create-reader, a11y.properties.create-object, a11y.individuals.edit-dynamic, a11y.comments.view-add, a11y.versioning.commit-history, a11y.i18n.switch-language, US-browse.public.view-accessible, a11y.account.close-confirm, a11y.auth.authentication), покрывающими навигацию, редактирование, комментарии, историю, переключение языка, публичный просмотр, закрытие аккаунта и OAuth.

Ручная проверка каждого сценария через screen reader (NVDA/VoiceOver) и keyboard-only доказывает WCAG 2.1 AA в реальных пользовательских сценариях, а time-to-task ≤ 3× норматива обычного пользователя даёт измеримый критерий успеха — в отличие от automated scan, который не проверяет контекст и динамические компоненты онтологического редактора.

a1–a3: навигация по дереву и графу через табличный запасной вариант; a4–a6: создание класса, ObjectProperty, редактирование индивида; a7–a12: комментарии, diff, переключение языка, публичный просмотр, закрытие аккаунта, OAuth.

## Рассмотренные альтернативы

| Альтернатива | Причина отклонения |
|--------------|--------------------|
| Только axe/Lighthouse | Не проверяет реальную навигацию, контекст и динамические компоненты |
| Наложенный accessibility widget | Не заменяет нативную доступность компонентов |
| Общий перечень сценариев без ID | Невоспроизводимо и не даёт измеримого coverage |
| Проверять только 3 сценария | Недостаточно для онтологического редактора с графом, diff, OAuth и destructive flows |

## Последствия

**Положительные последствия:**
- Доступность получает воспроизводимые release gates.
- P0-сценарии нельзя пропустить без блокировки релиза.
- Пользовательские истории напрямую трассируют accessibility coverage.

**Отрицательные последствия:**
- Ручной аудит увеличивает стоимость релиза.
- Нужно поддерживать screen reader compatibility для сложных UI-компонентов.

**Меры снижения рисков:**
- Automated scan остаётся вспомогательным быстрым gate.
- 3D-граф имеет табличный запасной вариант вместо попытки сделать canvas основным доступным интерфейсом.

---
