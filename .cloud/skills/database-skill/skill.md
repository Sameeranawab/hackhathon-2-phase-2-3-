# Database Skill

## Purpose
Provides instructions for managing Neon Serverless PostgreSQL database operations.

## Instructions

### Database Setup
1. Create Neon serverless PostgreSQL database
2. Get database connection URL
3. Store URL in environment variable (DATABASE_URL)
4. Setup connection pooling

### Schema Design

#### Users Table
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

#### Tasks Table
```sql
CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```

### CRUD Operations

#### Create Task
- Validate user_id exists
- Insert task with title, description, status
- Return created task

#### Read Tasks
- Get all tasks for a user (WHERE user_id = ?)
- Get single task by id
- Order by created_at DESC

#### Update Task
- Update title, description, or status
- Update updated_at timestamp
- Return updated task

#### Delete Task
- Delete task by id
- Ensure user owns the task
- Return success confirmation

### Connection Management
- Use environment variable for DATABASE_URL
- Implement connection pooling (max 10 connections)
- Handle connection errors gracefully
- Close connections properly

### Indexes
- CREATE INDEX idx_tasks_user_id ON tasks(user_id)
- CREATE INDEX idx_users_email ON users(email)
