# ЛР7. Каркас сервера

АО «Сетевая компания» · Журнал ремонтов

**Цель** — получить сведения о работе API через служебные маршруты.

**Инструменты** — .NET SDK 10.0.405 и ASP.NET Core 10.

**Файлы** · [Program.cs](../../backend/Program.cs) · [backend.csproj](../../backend/backend.csproj) · [launchSettings.json](../../backend/Properties/launchSettings.json) · [InfoController.cs](../../backend/Controllers/InfoController.cs) · [InfoService.cs](../../backend/Services/InfoService.cs)

## Ход работы и проверка

После dotnet restore и сборки на localhost:5000 получены HTTP 200 по /health, /info, /swagger/index.html и /swagger/v1/swagger.json. Сервис возвращает АО «Сетевая компания» и среду Development.

## Контрольные вопросы

**Чем .NET SDK отличается от ASP.NET Core?**

SDK содержит инструменты сборки, шаблоны и команды dotnet. ASP.NET Core предоставляет средства для обработки запросов в веб-приложении.

**В чём роль контроллера, сервиса и DI?**

Контроллер отвечает за HTTP, сервис формирует данные, а контейнер DI создаёт и передаёт сервис контроллеру.

**Почему успешный /health ещё не доказывает создание записи?**

Маршрут проверяет доступность процесса. Для подтверждения создания нужен POST с кодом 201 и последующее чтение записи по id.

## К устной защите

C# — язык, ASP.NET Core организует обработку HTTP. Контейнер DI создаёт зависимости и управляет временем их жизни. Ответ /health подтверждает работу процесса. На этапе каркаса ещё нет контроллера создания.

[К перечню работ](README.md) · [Первый коммит этапа · 077146b](https://github.com/kanekiwebcs/ris-web-2026/commit/077146b2ea8102000ee43371ae8abfe35c56b684)
