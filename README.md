Objective: Move data from a legacy database to a new normalized structure using SQL
scripts.
Changes Made :
    Tool Used : SQL Server Management Studio 21
    Decomposition : Split one table into four to eliminate redundancy.
    Method : INSERT INTO ... SELECT with joins and deduplication.
    Data Mapping : Used joins to map legacy values to normalized foreign keys.
    Integrity Checks :  Used DISTINCT to avoid duplicate inserts.
    Validation : post-migration row counts and relationship checks

SQL Migration Summary :
  1. Create Legacy table and insert sample data
  2. Create Normalized tables (Students, Courses, Instructors, Enrollments)
  3. Insert Unique records into Dimension tables
  4. Insert Mapped records into Enrollments using JOINS
  5. Run validation queries to confirm Migration Success

All scripts are commented for clarity and traceability.

Data integrity validation:
  Post migration checks include:
  1. matcching student count between legacy and students
  2. matching enrollment count between legacy and enrollments
  3. matching course count between legacy and courses
  4. matching instructor count between legacy and instructors
  5. referential integrity between foreign keys

