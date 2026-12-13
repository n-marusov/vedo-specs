# language: ru
# Роль: Пользователь
# Ценность: Экспорт онтологии в DOCX
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF8
# Анализ-UC: UC-io.export.export-ontology-to-docx
# Класс: to be
# События: OntologyExported

@US-io.export.docx @UC-io.export.export-ontology-to-docx @P2 @io @export

Функция: US-io.export.docx Экспорт онтологии в DOCX

  Предыстория:
    Дано открыта онтология "TestOntology"

  Сценарий: Пользователь формирует документ DOCX по онтологии
    Когда пользователь выбирает экспорт в формат DOCX
    И выбирает включение разделов классов и свойств
    Тогда система формирует DOCX-документ
    И документ доступен для скачивания
