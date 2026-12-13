          AKIBA PHASE 2 - WEEK 1 PROJECT

A relational database project developed using PostgreSQL, SQL, and Python to organize and manage knowledge base documents, users, categories, and tags.

## 1. Project Overview

For this project, I designed and implemented a relational database for a Knowledge Base / Support Docs API.
The main purpose of this project is to provide an organized way to store, manage, and retrieve support documents. The database allows documents to be associated with users, categories, and tags.
I used PostgreSQL as the database management system and Python to establish a connection with the database and execute SQL queries.
Throughout this project, I applied database design principles, SQL operations, relational database concepts, query optimization, and Python database connectivity.

## 2. Project Objectives

The main objectives of my project are:

- Design a relational database for a knowledge base system.
- Identify entities, attributes, and relationships.
- Implement primary keys and foreign keys.
- Apply database constraints to maintain data integrity.
- Insert sample records into the database.
- Develop analytical SQL queries.
- Analyze query performance using PostgreSQL EXPLAIN.
- Create indexes to improve query performance where appropriate.
- Connect Python to PostgreSQL.
- Retrieve and display database records using Python.

## Installation

1. Install Python.
2. Install PostgreSQL.
3. Install project dependencies:

pip install -r requirements.txt

## 3. Technologies and Tools Used

I used the following technologies and tools to develop this project:

| Technology      | Purpose                                   |
| --------------- | ----------------------------------------- |
| PostgreSQL      | Database management                       |
| pgAdmin 4       | Database administration and SQL execution |
| Python          | Database connectivity                     |
| SQL             | Database creation and manipulation        |
| psycopg2-binary | Connecting Python to PostgreSQL           |
| python-dotenv   | Managing environment variables            |
| Git             | Version control                           |
| GitHub          | Project repository and submission         |

## 4. Database Design

I designed the database using five main tables.

### 4.1 Users Table

This table stores information about users, including:

- User ID
- Full name
- Email
- Password hash
- Creation date

### 4.2 Documents Table

This table stores the knowledge base documents, including:

- Document ID
- Title
- Content
- User ID
- Category ID
- Creation date
- Updated date

### 4.3 Categories Table

This table stores document categories used to organize the knowledge base.

### 4.4 Tags Table

This table stores tags used to classify and identify documents.

### 4.5 Document_Tags Table

I created this junction table to establish a many-to-many relationship between documents and tags.

### 4.6 Database Relationships

I implemented the following relationships:

- Users and Documents: One-to-Many.
- Categories and Documents: One-to-Many.
- Documents and Tags: Many-to-Many through document_tags.

### 4.7 Database Constraints

To maintain data integrity, I applied the following constraints:

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK

I also used appropriate SQL data types, including INTEGER, VARCHAR, TEXT, BOOLEAN, and TIMESTAMP.
The database structure was designed to follow the principles of Third Normal Form (3NF).

## 5. Entity Relationship Diagram (ERD)

I created an Entity Relationship Diagram to represent the database structure and relationships between the five tables.
The ERD illustrates:

- Entities and their attributes.
- Primary keys.
- Foreign keys.
- One-to-Many relationships.
- Many-to-Many relationships.

## 6. Project Folder Structure

I organized my project into separate folders to make the files easier to understand, maintain, and manage.

```text
week-1-knowledge-base/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
│
├── scripts/
│   └── connect_db.py
│
├── docs/
│   ├── erd.png
│   └── .env.example
│
├── .gitignore
├── requirements.txt
└── README.md
```

### Folder Descriptions

- database – Contains SQL files for creating tables, inserting sample data, analytical queries, and indexes.
- scripts – Contains the Python script used to connect to PostgreSQL.
- docs/ – Contains the ERD image and example environment configuration.
- .gitignore – Prevents unnecessary and sensitive files from being uploaded to GitHub.
- requirements.txt – Lists the Python packages required by the project.
- README.md – Documents the project, implementation, and execution procedures.

## 7. Database Implementation

### 7.1 Database Creation

I created a PostgreSQL database named:
`week1_db`
I used pgAdmin 4 to create and manage the database.

### 7.2 Database Schema

I created the `schema.sql` file inside the database folder.
This file contains SQL statements for creating the five tables, including their columns, primary keys, foreign keys, and constraints.

### 7.3 Sample Data Insertion

I created the `seed.sql` file to populate the database with sample records.
The sample data includes:

- At least 5 users.
- At least 5 categories.
- At least 10 tags.
- At least 20 documents.
- Document-tag relationships.

### 7.4 Analytical SQL Queries

I created the `queries.sql` file to analyze the information stored in the database.
The analytical queries cover:

1. Documents created by each user.
2. Documents belonging to each category.
3. Most frequently used tags.
4. Users who have created more than three documents.
5. Documents associated with each tag.
   I used JOIN, GROUP BY, aggregate functions, and HAVING to retrieve and analyze the data.

## 8. Query Optimization and Indexing

I performed query analysis using PostgreSQL's EXPLAIN command to understand how PostgreSQL executes SQL queries.

### 8.1 Query Selected for Analysis

I selected the following query:

```sql
EXPLAIN
SELECT *
FROM documents
WHERE category_id = 1;
```

I selected this query because it searches documents using the category_id column.

### 8.2 Performance Improvement

After examining the initial execution plan, I identified an index on category_id as a possible performance improvement.

### 8.3 Index Implementation

I created the following index in `database/indexes.sql`:

```sql
CREATE INDEX idx_documents_category_id
ON documents(category_id);
```

### 8.4 Before-and-After Execution Plan

Before creating the index:

I executed the query using EXPLAIN and recorded the initial execution plan.

[Insert my actual before-index EXPLAIN output here.]

After creating the index:

I executed the same query again using EXPLAIN to observe whether PostgreSQL selected the new index.
[Insert my actual after-index EXPLAIN output here.]

### 8.5 Comparison and Conclusion

I compared the two execution plans to understand how the index affected query execution.
The comparison focuses on:

- The scan method selected by PostgreSQL.
- Whether the new index was used.
- The estimated execution cost.
  The actual performance improvement depends on the table size, data distribution, and execution plan selected by PostgreSQL.

## 9. Python and PostgreSQL Connectivity

I developed a Python script named `connect_db.py` inside the scripts folder.
The purpose of this script is to connect my Python application to the PostgreSQL database and execute SQL queries.

### 9.1 Database Configuration

I used environment variables to separate database credentials from the Python source code.
The example configuration is stored in:

`docs/.env.example`

I created my own `.env` file in the project root using the example configuration.
The configuration contains:

```env
DB_NAME=week1_db
DB_USER=postgres
DB_PASSWORD=your_password
DB_HOST=localhost
DB_PORT=5432
```

### 9.2 Python Implementation

My `connect_db.py` script performs the following operations:

1. Loads database configuration from `.env`.
2. Establishes a connection to PostgreSQL.
3. Creates a database cursor.
4. Executes SQL queries.
5. Retrieves records using fetchall().
6. Displays the results in the terminal.
7. Handles database connection and query errors.
8. Closes the cursor and database connection.

### 9.3 Running the Python Script

I used a Python virtual environment to manage project dependencies.
After activating the environment and installing the required packages, I executed:

```bash
python scripts/connect_db.py
```

The script connects to PostgreSQL, executes the query, and displays the retrieved records.

## 10. Python Dependencies

I used the following Python packages:

| Package         | Description                             |
| --------------- | --------------------------------------- |
| psycopg2-binary | PostgreSQL database connectivity        |
| python-dotenv   | Reading environment variables from .env |

The required packages are documented in `requirements.txt`.
They can be installed using:

```bash
pip install -r requirements.txt
```

## 11. Security and Environment Configuration

I separated sensitive database credentials from the application source code by using environment variables.
I also configured `.gitignore` to prevent sensitive and unnecessary files from being uploaded to GitHub.

The following files and folders are excluded:

```gitignore
venv/
.env
__pycache__/
*.pyc
```

I included `.env.example` in the repository so that another developer can configure their own database credentials.

## 12. How to Run the Project

The following steps describe how I organized the project execution process.

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### Step 2: Enter the Project Directory

```bash
cd week-1-knowledge-base
```

### Step 3: Create and Activate Virtual Environment

```bash
python -m venv venv
```

On Windows:

```powershell
.\venv\Scripts\Activate.ps1
```

### Step 4: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 5: Configure the Database

Create a PostgreSQL database named `week1_db` and configure your local `.env` file using `docs/.env.example` as a reference.

### Step 6: Create the Database Tables

Execute:

`database/schema.sql`

### Step 7: Insert Sample Records

Execute:

`database/seed.sql`

### Step 8: Execute Analytical Queries

Execute:

`database/queries.sql`

### Step 9: Create the Index

Execute:

`database/indexes.sql`

### Step 10: Connect Python to PostgreSQL

Run:

```bash
python scripts/connect_db.py
```

## 13. Project Conclusion

Through this project, I gained practical experience in relational database design, PostgreSQL, SQL query development, data relationships, database constraints, query optimization, and Python database connectivity.

I also learned how to organize database project files, manage dependencies using a virtual environment, protect database credentials, and document a project for other developers.
This project strengthened my understanding of how relational databases and Python applications work together to manage and retrieve structured data.

Program: Akiba Phase 2  
Project Week: Week 1  
Database Management System: PostgreSQL  
Programming Language: Python
