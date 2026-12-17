# Контракт HTTP

Базовый адрес http://localhost:5000. Тела запросов и ответов — JSON. Примеры ниже описывают ожидаемые ответы до реализации API.

|Метод и путь|Вход|Результат|Ошибки|
|---|---|---|---|
|GET /api/tickets|нет|200, массив TicketDto или []|401|
|GET /api/tickets/42|id|200, TicketDto|401, 404|
|POST /api/tickets|CreateTicketDto|201, TicketDto, Location /api/tickets/42|400, 401, 403|
|PATCH /api/tickets/42/assignee|AssignDto|200, TicketDto|400, 401, 403, 404, 409|
|PATCH /api/tickets/42/status|StatusDto|200, TicketDto|400, 401, 403, 404, 409|

## Создание
```json
{
  "title": "Ремонт дверцы ШУ-2",
  "siteId": 1,
  "description": "При обходе обнаружено повреждение дверцы шкафа ШУ-2."
}
```
Ожидаемое тело ответа 201:
```json
{
  "id": 42,
  "number": "PS-000042",
  "title": "Ремонт дверцы ШУ-2",
  "siteId": 1,
  "description": "При обходе обнаружено повреждение дверцы шкафа ШУ-2.",
  "status": "New",
  "createdAt": "2026-12-17T09:00:00Z",
  "createdByUserId": 1,
  "assigneeUserId": null
}
```
## Назначение и работа
Диспетчер передаёт объект назначения. Сервер проверяет, что пользователь № 2 — мастер. Меняется только assigneeUserId.
```json
{"assigneeUserId":2}
```
Исполнитель № 2 отправляет отдельный запрос.
```json
{"status":"InProgress"}
```
В ответе остаются id 42 и номер PS-000042. Из InProgress допустимы Closed и Cancelled. Из New также допускается отмена назначенным сотрудником. Из конечных состояний переходов нет. DELETE отсутствует.

## Отказы
400 — некорректные данные или неизвестный siteId. 401 — нет входа. 403 — чужая запись или недопустимая роль. 404 — отсутствует заявка. 409 — конфликт состояния. Для ошибок используется ProblemDetails.
```json
{"title":"Исполнитель не назначен","status":409,"instance":"/api/tickets/42/status"}
```
