-- Выборки предметной области
SELECT number,title FROM tickets WHERE status IN ('New','InProgress') ORDER BY created_at DESC,id DESC;
SELECT t.number,s.name,u.display_name FROM tickets t JOIN sites s ON t.site_id=s.id LEFT JOIN users u ON u.id=t.assignee_user_id ORDER BY t.id;
SELECT s.name,count(t.id) AS repairs FROM sites s LEFT JOIN tickets t ON s.id=t.site_id GROUP BY s.id ORDER BY s.id;

-- ЛР9. Новые записи, справочник, число записей каждого статуса
SELECT number, title, status, created_at
FROM tickets
WHERE status = 'New'
ORDER BY created_at DESC;

SELECT t.number, t.title, s.name AS site_name, t.status
FROM tickets AS t
JOIN sites AS s ON s.id = t.site_id
ORDER BY t.created_at DESC;

SELECT status, COUNT(*) AS count
FROM tickets
GROUP BY status
ORDER BY status;
