# language: ru
# Роль: Инженер знаний
# Ценность: Экспорт выбранных индивидов в XLSX
# Приоритет: P1
# Канал: GUI
# Ключевая функция: VF4
# Анализ-UC: UC-abox.individuals.export-individuals-to-xlsx
# Класс: to be
# События: не заданы

@US-abox.individuals.export-xlsx @UC-abox.individuals.export-individuals-to-xlsx @P1 @abox @individuals

Функция: US-abox.individuals.export-xlsx Экспорт выбранных индивидов в XLSX

  Предыстория:
    Дано пользователь аутентифицирован как "Инженер знаний"
    И открыта онтология "TestOntology"
    И в классе "PowerPlant" существуют индивиды

  Сценарий: Пользователь экспортирует выбранных индивидов с настраиваемыми колонками
    Когда пользователь выбирает индивидов класса "PowerPlant"
    И выбирает колонки "label", "region", "capacity"
    И запускает экспорт в XLSX
    Тогда система формирует XLSX-файл
    И файл содержит только выбранных индивидов и колонки
