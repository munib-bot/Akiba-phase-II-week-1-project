-- 1. INSERT USERS 
INSERT INTO users (full_name, email, password_hash)
VALUES (
        'bonsa abamecha',
        'bonsa@example.com',
        'DEMO_HASH_001'
    ),
    (
        'Abdi Hassan',
        'abdi@example.com',
        'DEMO_HASH_002'
    ),
    (
        'Sara Ahmed',
        'sara@example.com',
        'DEMO_HASH_003'
    ),
    (
        'Mohammed Ali',
        'mohammed@example.com',
        'DEMO_HASH_004'
    ),
    (
        'Fatima Omar',
        'fatima@example.com',
        'DEMO_HASH_005'
    );
-- 2. INSERT CATEGORIES (5 CATEGORIES)
INSERT INTO categories (name, description)
VALUES (
        'Python Programming',
        'Guides about Python programming'
    ),
    (
        'Web Development',
        'Guides about web development and Django'
    ),
    (
        'Database Management',
        'Database design and PostgreSQL tutorials'
    ),
    (
        'API Development',
        'Guides about REST APIs and backend development'
    ),
    (
        'Software Engineering',
        'Software development and testing guides'
    );
-- 3. INSERT TAGS (10 TAGS)
INSERT INTO tags (name)
VALUES ('Python'),
    ('Django'),
    ('PostgreSQL'),
    ('SQL'),
    ('REST API'),
    ('Authentication'),
    ('Testing'),
    ('Backend'),
    ('Database Design'),
    ('Programming');
-- 4. INSERT DOCUMENTS (20 DOCUMENTS)
INSERT INTO documents (title, content, user_id, category_id)
SELECT d.title,
    d.content,
    u.id,
    c.id
FROM (
        VALUES (
                'Introduction to Python',
                'Python is a beginner-friendly programming language used for web development, automation and data analysis.',
                'bonsa@example.com',
                'Python Programming'
            ),
            (
                'Python Variables',
                'Variables are used to store data values. Python supports strings, integers, floats and Boolean values.',
                'abdi@example.com',
                'Python Programming'
            ),
            (
                'Python Functions',
                'Functions are reusable blocks of code that perform specific tasks. They help organize Python programs.',
                'sara@example.com',
                'Python Programming'
            ),
            (
                'Python Loops',
                'Python provides for loops and while loops to repeat instructions.',
                'mohammed@example.com',
                'Python Programming'
            ),
            (
                'Python Classes',
                'Classes are used to create objects and organize programs using object-oriented programming.',
                'fatima@example.com',
                'Python Programming'
            ),
            (
                'Introduction to Django',
                'Django is a Python web framework used to build secure and maintainable web applications.',
                'bonsa@example.com',
                'Web Development'
            ),
            (
                'Django Models',
                'Django models define the structure of database tables using Python classes.',
                'abdi@example.com',
                'Web Development'
            ),
            (
                'Django Views',
                'Django views process user requests and return responses to the browser.',
                'sara@example.com',
                'Web Development'
            ),
            (
                'Django URL Routing',
                'URL routing connects application URLs to the appropriate Django views.',
                'mohammed@example.com',
                'Web Development'
            ),
            (
                'HTML and CSS Basics',
                'HTML structures web pages while CSS controls their visual appearance.',
                'fatima@example.com',
                'Web Development'
            ),
            (
                'Introduction to PostgreSQL',
                'PostgreSQL is an open-source relational database management system.',
                'bonsa@example.com',
                'Database Management'
            ),
            (
                'SQL Basics',
                'SQL is used to create, retrieve, update and delete data in relational databases.',
                'abdi@example.com',
                'Database Management'
            ),
            (
                'Database Normalization',
                'Normalization organizes database tables to reduce duplication and improve data integrity.',
                'sara@example.com',
                'Database Management'
            ),
            (
                'Primary and Foreign Keys',
                'Primary keys uniquely identify records while foreign keys establish relationships between tables.',
                'mohammed@example.com',
                'Database Management'
            ),
            (
                'Database Relationships',
                'Relational databases support one-to-one, one-to-many and many-to-many relationships.',
                'fatima@example.com',
                'Database Management'
            ),
            (
                'Introduction to REST API',
                'REST APIs allow applications to communicate using HTTP methods and resources.',
                'bonsa@example.com',
                'API Development'
            ),
            (
                'HTTP Methods',
                'GET retrieves data, POST creates data, PUT updates data and DELETE removes data.',
                'abdi@example.com',
                'API Development'
            ),
            (
                'API Authentication',
                'API authentication verifies the identity of users before allowing access to protected resources.',
                'sara@example.com',
                'API Development'
            ),
            (
                'Software Testing',
                'Software testing helps identify errors and verify that applications work correctly.',
                'mohammed@example.com',
                'Software Engineering'
            ),
            (
                'Software Development Life Cycle',
                'The software development life cycle includes planning, analysis, design, development, testing and maintenance.',
                'fatima@example.com',
                'Software Engineering'
            )
    ) AS d(title, content, email, category_name)
    JOIN users u ON u.email = d.email
    JOIN categories c ON c.name = d.category_name;
-- 5. INSERT DOCUMENT-TAG RELATIONSHIPS (40 RELATIONSHIPS)
INSERT INTO document_tags (document_id, tag_id)
SELECT d.id,
    t.id
FROM (
        VALUES ('Introduction to Python', 'Python'),
            ('Introduction to Python', 'Programming'),
            ('Python Variables', 'Python'),
            ('Python Variables', 'Programming'),
            ('Python Functions', 'Python'),
            ('Python Functions', 'Programming'),
            ('Python Loops', 'Python'),
            ('Python Loops', 'Programming'),
            ('Python Classes', 'Python'),
            ('Python Classes', 'Programming'),
            ('Introduction to Django', 'Django'),
            ('Introduction to Django', 'Backend'),
            ('Django Models', 'Django'),
            ('Django Models', 'Database Design'),
            ('Django Views', 'Django'),
            ('Django Views', 'Backend'),
            ('Django URL Routing', 'Django'),
            ('Django URL Routing', 'Backend'),
            ('HTML and CSS Basics', 'Programming'),
            ('HTML and CSS Basics', 'Backend'),
            ('Introduction to PostgreSQL', 'PostgreSQL'),
            ('Introduction to PostgreSQL', 'Database Design'),
            ('SQL Basics', 'SQL'),
            ('SQL Basics', 'PostgreSQL'),
            ('Database Normalization', 'Database Design'),
            ('Database Normalization', 'SQL'),
            ('Primary and Foreign Keys', 'Database Design'),
            ('Primary and Foreign Keys', 'SQL'),
            ('Database Relationships', 'Database Design'),
            ('Database Relationships', 'PostgreSQL'),
            ('Introduction to REST API', 'REST API'),
            ('Introduction to REST API', 'Backend'),
            ('HTTP Methods', 'REST API'),
            ('HTTP Methods', 'Backend'),
            ('API Authentication', 'Authentication'),
            ('API Authentication', 'REST API'),
            ('Software Testing', 'Testing'),
            ('Software Testing', 'Programming'),
            ('Software Development Life Cycle', 'Programming'),
            ('Software Development Life Cycle', 'Testing')
    ) AS dt(document_title, tag_name)
    JOIN documents d ON d.title = dt.document_title
    JOIN tags t ON t.name = dt.tag_name;