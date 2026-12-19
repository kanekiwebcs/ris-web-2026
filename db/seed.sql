BEGIN;
INSERT INTO roles(code, name) VALUES
    ('Dispatcher', 'Диспетчер'),
    ('Engineer', 'Мастер'),
    ('Manager', 'Руководитель');
INSERT INTO statuses(code, name) VALUES
    ('New', 'Новая'),
    ('InProgress', 'В ремонте'),
    ('Closed', 'Закрыта'),
    ('Cancelled', 'Отменена');

INSERT INTO sites(name) VALUES ('ПС Речная');
INSERT INTO sites(name) VALUES ('ПС Южная');
INSERT INTO sites(name) VALUES ('ПС Сосновая');
INSERT INTO users(login,display_name,role,password_hash) VALUES ('desk','Диспетчер','Dispatcher','!disabled');
INSERT INTO users(login,display_name,role,password_hash) VALUES ('field','Мастер смены А','Engineer','!disabled');
INSERT INTO users(login,display_name,role,password_hash) VALUES ('second','Мастер смены Б','Engineer','!disabled');
INSERT INTO users(login,display_name,role,password_hash) VALUES ('lead','Начальник района','Manager','!disabled');
INSERT INTO tickets(number,title,description,site_id,status,created_by_user_id,assignee_user_id) VALUES ('PS-000001','Ремонт дверцы ШУ-2','Журнал ремонтов. Учебная запись 1.',1,'New',1,NULL);
INSERT INTO tickets(number,title,description,site_id,status,created_by_user_id,assignee_user_id) VALUES ('PS-000002','Замена замка шкафа','Журнал ремонтов. Учебная запись 2.',2,'InProgress',1,2);
INSERT INTO tickets(number,title,description,site_id,status,created_by_user_id,assignee_user_id) VALUES ('PS-000003','Крепление таблички','Журнал ремонтов. Учебная запись 3.',1,'Closed',1,3);
INSERT INTO tickets(number,title,description,site_id,status,created_by_user_id,assignee_user_id) VALUES ('PS-000004','Осмотр кожуха','Журнал ремонтов. Учебная запись 4.',3,'Cancelled',1,2);
COMMIT;
