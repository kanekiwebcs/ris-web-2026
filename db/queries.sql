SELECT number,title FROM tickets WHERE status IN ('New','InProgress') ORDER BY created_at DESC,id DESC;
SELECT t.number,s.name,u.display_name FROM tickets t JOIN sites s ON t.site_id=s.id LEFT JOIN users u ON u.id=t.assignee_user_id ORDER BY t.id;
SELECT s.name,count(t.id) AS repairs FROM sites s LEFT JOIN tickets t ON s.id=t.site_id GROUP BY s.id ORDER BY s.id;
