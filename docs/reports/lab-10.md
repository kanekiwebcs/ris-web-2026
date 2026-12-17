# ЛР10. Миграции

АО «Сетевая компания» · Журнал ремонтов

**Цель** — проверить сохранность ремонта при перезапуске API.

**Инструменты** — .NET 10, EF Core 10 и PostgreSQL 19.0.

**Файлы** · [AppDbContext.cs](../../backend/Data/AppDbContext.cs) · [Migrations](../../backend/Migrations) · [Ticket.cs](../../backend/Models/Ticket.cs) · [Program.cs](../../backend/Program.cs)

## Ход работы и проверка

Миграция InitialCreate применена в новой базе ps_app. POST 201, оба PATCH 200. После остановки и запуска API GET /api/tickets/1 вернул 200. SQL после перезапуска совпал с ответом.

```json
[[{"id":1,"number":"PS-000001","status":"InProgress","assignee_user_id":2}]]
```

В проекте задан UserSecretsId. На повторной проверке API запущен с ConnectionStrings:Default из User Secrets. Строка подключения в Git не хранится.

## Контрольные вопросы

**Чем DbContext отличается от таблицы в БД?**

Таблица хранит строки. DbContext связывает сущности приложения с несколькими таблицами, отслеживает изменения и сохраняет их в транзакции.

**Зачем нужны миграции?**

Миграции описывают переходы схемы между версиями. InitialCreate создаёт одинаковые ключи и ограничения в новой базе.

**Где безопаснее хранить строку подключения?**

Для локальной работы подходит переменная ConnectionStrings__Default или user-secrets. Секреты исключаются из Git и из снимков.

[К перечню работ](README.md) · [Первый коммит этапа · e1f04a7](https://github.com/kanekiwebcs/ris-web-2026/commit/e1f04a76653dd932e1cf37bcc3523ec09d2128cd)
