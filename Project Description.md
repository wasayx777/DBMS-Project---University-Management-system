# University Academic and Student Management System
A centralized relational database solution designed to digitize and streamline the academic and administrative operations of Bahria University Islamabad. The system manages the complete lifecycle of university data — from student admissions and faculty records to course offerings, enrollments, examinations, results, and transcript generation.

Built with Microsoft SQL Server (T-SQL) following industry-standard database design principles, including Enhanced Entity-Relationship (EER) modeling, supertype/subtype hierarchies, associative entities for many-to-many relationships, and normalization through Third Normal Form (3NF). The implementation enforces data integrity through primary keys, foreign keys, unique constraints, and domain-level validation rules.

Key Features
25+ entities covering students, faculty, departments, courses, classrooms, exams, results, transcripts, and academic history

Disjoint, partial specialization for Person → Student/Faculty and their subcategories

M:N resolution via associative entities (Enrollment, Teaching Assignment, Program_Course)

Comprehensive integrity constraints — entity, referential, domain, and business-rule enforcement

Full SQL implementation with DDL, constraints, and sample DML

Tech Stack
SQL Server · T-SQL · EER Modeling · Relational Schema Design · 
Normalization (1NF–3NF)

Authors: Muhammad Wasay (01-134251-112) · Muhammad Hassan (01-134251-047)
Course: Database Management Systems — BSCS 4A, Bahria University Islamabad
