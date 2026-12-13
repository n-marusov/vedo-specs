# language: ru
# Шаблон пользовательской истории в Gherkin (EKAS: Acceptance behaviour → Gherkin).
# Контракт: specs/user-stories/_contract.yaml; README: specs/user-stories/README.md;
# протокол: specs/AGENTS.md.
# Имя файла: US-<domain>.<subdomain>.<action>.feature
# Метаданные карточки (роль, ценность, VF*, UC, класс) — в комментариях ниже
# или в парной карточке US-....md; исполняемый источник — этот .feature.
#
# Роль: <роль из vision.md §3.1>
# Ценность: <результат для пользователя>
# Ключевая функция: VF*.*
# Анализ (UC): UC-<domain>.<subdomain>.<action>
# Класс: as is | to be
# Доменные события: <DomainEventName>

@US-<domain>.<subdomain>.<action> @UC-<domain>.<subdomain>.<action> @P0 @<domain> @<subdomain>
Функция: US-<domain>.<subdomain>.<action> <Название истории>

  Как <роль>
  Я хочу <возможность>
  Чтобы <ценность>

  Предыстория:
    Дано <общие предусловия для всех сценариев>

  @smoke
  Сценарий: <основной пользовательский результат>
    Дано <контекст>
    Когда <действие пользователя или системы>
    Тогда <ожидаемый проверяемый результат>

  Сценарий: <негативный сценарий>
    Дано <контекст отклонения>
    Когда <действие>
    Тогда <обработанное отклонение>
