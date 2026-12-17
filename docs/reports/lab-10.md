# ЛР10. Журнал ремонтов

Миграция InitialCreate применена в новой базе ps_app. POST 201, оба PATCH 200. После остановки и запуска API GET /api/tickets/1 вернул 200. SQL после перезапуска совпал с ответом.

```json
[[{"id":1,"number":"PS-000001","status":"InProgress","assignee_user_id":2}]]
```
