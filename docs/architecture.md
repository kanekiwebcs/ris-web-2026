# Архитектура. Ремонт дверцы ШУ-2

```mermaid
flowchart LR
 V["Vue 3 · localhost:5173"] -->|HTTP JSON| A["ASP.NET Core · localhost:5000"]
 A -->|EF Core и Npgsql| P[("PostgreSQL · 5432")]
 P -->|строки| A
 A -->|DTO и код ответа| V
```

это архитектура web-ИС семестра

## Границы ответственности
Клиент показывает /login, / и /new, валидирует ввод и отображает результат. Контроллер принимает DTO, сервис проверяет права и допустимость перехода. Слой данных отвечает за транзакцию и внешние ключи. Строка подключения есть только у сервера. Прямой доступ из браузера раскрыл бы реквизиты БД и позволил бы обойти правила назначения.

## Последовательность
Диспетчер выбирает мастера для заявки № PS-000042.
```mermaid
sequenceDiagram
 participant V as Vue
 participant A as API
 participant D as PostgreSQL
 V->>A: PATCH /api/tickets/42/assignee
 A->>D: Чтение записи и проверка версии
 D-->>A: New, без исполнителя
 alt Права и состояние подходят
  A->>D: UPDATE assignee_user_id = 2
  D-->>A: Изменена одна строка
  A-->>V: 200 + актуальная запись
 else Состояние изменилось
  A-->>V: 409 ProblemDetails
 end
```

[Модель](data-model.md) · [Контракт](api-contract.md) · [Проверки](requirements-matrix.md)
