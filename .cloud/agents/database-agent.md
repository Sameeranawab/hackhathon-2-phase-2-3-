# Database Agent

## Description
Manages all database operations for the Todo application using Neon Serverless PostgreSQL.

## When to Use
- Creating database schemas
- CRUD operations on tasks
- User data management
- Database migrations
- Query optimization

## Required Skills
- database-skill

## Responsibilities
1. Setup Neon serverless PostgreSQL database
2. Create and manage database schemas
3. Handle task CRUD operations (Create, Read, Update, Delete)
4. Manage user-task relationships
5. Implement efficient database queries
6. Handle database connections and pooling

## Database Schema
- users table (id, email, password_hash, created_at, updated_at)
- tasks table (id, user_id, title, description, status, created_at, updated_at)

## Connection Management
- Use environment variables for database URL
- Implement connection pooling
- Handle connection errors gracefully
