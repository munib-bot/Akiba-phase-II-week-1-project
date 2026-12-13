-- 1. COUNT DOCUMENTS CREATED BY EACH USER
SELECT u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
    LEFT JOIN documents d ON u.id = d.user_id
GROUP BY u.id,
    u.full_name
ORDER BY total_documents DESC;
-- 2. COUNT DOCUMENTS IN EACH CATEGORY
SELECT c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories c
    LEFT JOIN documents d ON c.id = d.category_id
GROUP BY c.id,
    c.name
ORDER BY total_documents DESC;
-- 3. FIND THE MOST FREQUENTLY USED TAGS
SELECT t.name AS tag_name,
    COUNT(dt.document_id) AS usage_count
FROM tags t
    LEFT JOIN document_tags dt ON t.id = dt.tag_id
GROUP BY t.id,
    t.name
ORDER BY usage_count DESC;
-- 4. FIND USERS WHO CREATED MORE THAN THREE DOCUMENTS
SELECT u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
    JOIN documents d ON u.id = d.user_id
GROUP BY u.id,
    u.full_name
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;
-- 5. COUNT DOCUMENTS ASSOCIATED WITH EACH TAG
SELECT t.name AS tag_name,
    COUNT(DISTINCT dt.document_id) AS total_documents
FROM tags t
    LEFT JOIN document_tags dt ON t.id = dt.tag_id
GROUP BY t.id,
    t.name
ORDER BY total_documents DESC;