# language: ru
# Роль: Пользователь
# Ценность: Участие в community-форуме
# Приоритет: P2
# Канал: GUI
# Ключевая функция: VF12
# Анализ-UC: UC-support.community.participate-in-community-forum
# Класс: to be
# События: не заданы

@US-support.community.forum @UC-support.community.participate-in-community-forum @P2 @support @community

Функция: US-support.community.forum Участие в community-форуме

  Предыстория:
    Дано пользователь имеет доступ к community-форуму

  Сценарий: Пользователь создает тему и получает ответ
    Когда пользователь создает тему с вопросом по моделированию онтологии
    Тогда тема появляется в форуме
    Когда другой пользователь или инженер поддержки публикует ответ
    Тогда ответ отображается в той же теме
