# Матрица проверок

[Критерии ЛР1](lab-01-requirements.md) · [Тела запросов](api-contract.md)

|Критерий|Экран и действие|Поля модели|HTTP|Ожидаемый результат|
|---|---|---|---|---|
|К1|/new, «Ремонт дверцы ШУ-2»|title, site_id, description, created_by_user_id|POST /api/tickets|201, id 42 в примере, PS-000042, New, assigneeUserId null|
|К2|/, выбор исполнителя № 2|assignee_user_id, status|PATCH /api/tickets/42/assignee|200, 2, New|
|К3|/, мастер начинает работу|id, assignee_user_id, status|PATCH /api/tickets/42/status|200, 2, InProgress|
|Контроль|Обновление списка|id, number, status|GET /api/tickets/42|200, тот же номер и InProgress|

Негативный пример — попытка назначить другого мастера после начала ремонта даёт 409. После отказа повторное чтение должно показать неизменённые данные.
