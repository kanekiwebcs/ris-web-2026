# ЛР4. Маршруты

АО «Сетевая компания» · Журнал ремонтов

**Цель** — открывать форму по прямой ссылке, сохраняя общую шапку.

**Инструменты** — Node.js 26.13.1, Vue 3.5.47 и Vite 8.4.2.

**Файлы** · [router.js](../../frontend/src/router.js) · [ticketsStore.js](../../frontend/src/ticketsStore.js) · [AppHeader.vue](../../frontend/src/components/AppHeader.vue) · [TicketTable.vue](../../frontend/src/components/TicketTable.vue) · [TicketList.vue](../../frontend/src/pages/TicketList.vue) · [TicketNew.vue](../../frontend/src/pages/TicketNew.vue) · [Login.vue](../../frontend/src/pages/Login.vue)

## Ход работы и проверка

Маршруты /, /login и /new заданы в src/router.js. AppHeader общий. TicketTable получает строки через props. Прямой вход на /login показал форму входа.

```text
App.vue
├── AppHeader
└── main → router-view
    ├── /      → TicketList → TicketTable
    ├── /new   → TicketNew
    └── /login → Login

frontend/src/
├── App.vue, main.js, router.js, ticketsStore.js, domain.js
├── components/AppHeader.vue, TicketTable.vue
└── pages/TicketList.vue, TicketNew.vue, Login.vue
```

В текущей версии свойство называется items. Правило передачи данных — «таблица получает массив через props, источник — ticketsStore.js».

**Прямой переход на /new. Адрес получен из window.location.href**

![Прямой переход на /new. Адрес получен из window.location.href](images/04-1.png)

## Контрольные вопросы

**Чем компонент отличается от страницы?**

Страница связана с маршрутом и собирает содержимое экрана. Компонент может быть частью нескольких страниц, например шапка журнала.

**Для чего нужен router-view?**

RouterView указывает, куда подставить компонент текущего маршрута. При переходе между формой и журналом шапка остаётся снаружи.

**Почему props нельзя использовать как локальное изменяемое хранилище?**

Владельцем массива является родитель или хранилище. Изменение вложенной строки из таблицы даст побочный эффект, который трудно отследить.

## К устной защите

Маршрут /new открывает страницу в браузере. POST создаёт запись на сервере. Данные принадлежат хранилищу. Таблица получает их через props. При смене страницы заменяется только содержимое RouterView, поэтому шапка остаётся.

[К перечню работ](README.md) · [Первый коммит этапа · 31824f5](https://github.com/kanekiwebcs/ris-web-2026/commit/31824f5da5e4084239102cebfa4be78f89920c97)
