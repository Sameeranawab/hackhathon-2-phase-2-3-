# Spec 1: Backend Core & Data Layer - Architecture

## 1. System Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                    Client Layer                          │
│              (Browser / API Consumer)                    │
└────────────────────┬────────────────────────────────────┘
                     │ HTTP/HTTPS
                     ▼
┌─────────────────────────────────────────────────────────┐
│                   API Layer                              │
│              FastAPI Application                         │
│  ┌─────────────────────────────────────────────────┐    │
│  │              Routers (Endpoints)                 │    │
│  │  - Health Check                                  │    │
│  │  - Tasks CRUD                                    │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │              Middleware                          │    │
│  │  - CORS                                          │    │
│  │  - Error Handling                                │    │
│  └─────────────────────────────────────────────────┘    │
└────────────────────┬────────────────────────────────────┘
                     │ SQLAlchemy ORM
                     ▼
┌─────────────────────────────────────────────────────────┐
│                  Data Layer                              │
│  ┌─────────────────┐    ┌─────────────────┐            │
│  │    Models       │    │    Schemas      │            │
│  │  - User         │    │  - TaskCreate   │            │
│  │  - Task         │    │  - TaskUpdate   │            │
│  └─────────────────┘    │  - TaskResponse │            │
│                         └─────────────────┘            │
└────────────────────┬────────────────────────────────────┘
                     │ PostgreSQL Protocol (SSL)
                     ▼
┌─────────────────────────────────────────────────────────┐
│              Database Layer                              │
│         Neon Serverless PostgreSQL                       │
│  ┌─────────────────┐    ┌─────────────────┐            │
│  │    users        │    │     tasks       │            │
│  │  - id (PK)      │    │  - id (PK)      │            │
│  │  - email        │    │  - user_id (FK) │            │
│  │  - password     │    │  - title        │            │
│  │  - timestamps   │    │  - description  │            │
│  └─────────────────┘    │  - status       │            │
│                         │  - timestamps   │            │
│                         └─────────────────┘            │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Component Architecture

### 2.1 Application Structure
```
backend/
├── main.py              # FastAPI application entry point
├── config.py            # Configuration management
├── database.py          # Database connection & session
├── models.py            # SQLAlchemy ORM models
├── schemas.py           # Pydantic schemas for validation
├── routers_auth.py      # Authentication endpoints (future)
├── routers_tasks.py     # Task CRUD endpoints
├── security.py          # Security utilities (future)
├── requirements.txt     # Python dependencies
├── .env                 # Environment variables
└── .env.example         # Environment template
```

### 2.2 Core Components

#### 2.2.1 Main Application (main.py)
**Responsibilities:**
- Initialize FastAPI application
- Configure middleware (CORS, error handling)
- Include routers for different domains
- Create database tables on startup
- Define root and health endpoints

**Key Code:**
```python
app = FastAPI(title="Todo App API")
app.add_middleware(CORSMiddleware, ...)
app.include_router(tasks_router)
Base.metadata.create_all(bind=engine)
```

#### 2.2.2 Configuration (config.py)
**Responsibilities:**
- Load environment variables from .env
- Provide type-safe configuration access
- Define default values for optional settings

**Settings:**
- `DATABASE_URL`: PostgreSQL connection string
- `SECRET_KEY`: JWT signing secret (for Spec 2)
- `ALGORITHM`: JWT algorithm (for Spec 2)
- `ACCESS_TOKEN_EXPIRE_MINUTES`: Token expiry (for Spec 2)

#### 2.2.3 Database Module (database.py)
**Responsibilities:**
- Create database engine with connection pooling
- Configure session factory
- Provide dependency-injectable database session
- Handle SSL requirements for Neon

**Key Components:**
- `engine`: SQLAlchemy engine with pool settings
- `SessionLocal`: Session factory
- `Base`: Declarative base for models
- `get_db()`: Dependency for route handlers

#### 2.2.4 Models (models.py)
**Responsibilities:**
- Define database table structure
- Establish relationships between tables
- Provide ORM interface for database operations

**Models:**
- `User`: User account data
- `Task`: Task/todo items

#### 2.2.5 Schemas (schemas.py)
**Responsibilities:**
- Define request/response data structures
- Validate incoming data
- Serialize outgoing data

**Schemas:**
- `TaskCreate`: Input for creating tasks
- `TaskUpdate`: Input for updating tasks (all fields optional)
- `TaskResponse`: Output format for task data

#### 2.2.6 Routers
**tasks_router (routers_tasks.py):**
- Implements all task CRUD operations
- Uses dependency injection for database access
- Returns properly typed responses

---

## 3. Data Flow

### 3.1 Create Task Flow
```
Client Request (POST /api/tasks)
        │
        ▼
┌───────────────────┐
│  FastAPI Router   │
│  (routers_tasks)  │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Pydantic Schema  │
│  (TaskCreate)     │
│  - Validation     │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Database Session │
│  (get_db)         │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  SQLAlchemy ORM   │
│  (Task model)     │
│  - Insert query   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  PostgreSQL DB    │
│  (tasks table)    │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Response Schema  │
│  (TaskResponse)   │
│  - Serialization  │
└─────────┬─────────┘
          │
          ▼
Client Response (201 Created)
```

### 3.2 Read Tasks Flow
```
Client Request (GET /api/tasks)
        │
        ▼
┌───────────────────┐
│  FastAPI Router   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Database Session │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  SQLAlchemy ORM   │
│  (SELECT query)   │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  PostgreSQL DB    │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Response Schema  │
│  (List[TaskResp]) │
└─────────┬─────────┘
          │
          ▼
Client Response (200 OK + JSON array)
```

---

## 4. API Contracts

### 4.1 Endpoints Summary

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | / | Welcome message | No |
| GET | /health | Health check | No |
| GET | /api/tasks | List all tasks | No* |
| POST | /api/tasks | Create task | No* |
| GET | /api/tasks/{id} | Get single task | No* |
| PUT | /api/tasks/{id} | Update task | No* |
| DELETE | /api/tasks/{id} | Delete task | No* |

*Note: Authentication will be added in Spec 2

### 4.2 Request/Response Examples

#### 4.2.1 Create Task
**Request:**
```http
POST /api/tasks HTTP/1.1
Content-Type: application/json

{
  "title": "Complete project",
  "description": "Finish the todo app",
  "status": "pending"
}
```

**Response (201 Created):**
```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "user_id": "00000000-0000-0000-0000-000000000000",
  "title": "Complete project",
  "description": "Finish the todo app",
  "status": "pending",
  "created_at": "2024-02-21T10:00:00Z",
  "updated_at": "2024-02-21T10:00:00Z"
}
```

#### 4.2.2 List Tasks
**Request:**
```http
GET /api/tasks HTTP/1.1
```

**Response (200 OK):**
```json
[
  {
    "id": "550e8400-e29b-41d4-a716-446655440000",
    "user_id": "00000000-0000-0000-0000-000000000000",
    "title": "Complete project",
    "description": "Finish the todo app",
    "status": "pending",
    "created_at": "2024-02-21T10:00:00Z",
    "updated_at": "2024-02-21T10:00:00Z"
  }
]
```

#### 4.2.3 Error Response
**Response (404 Not Found):**
```json
{
  "detail": "Task not found"
}
```

---

## 5. Database Schema

### 5.1 Entity Relationship Diagram
```
┌─────────────────────────┐
│         users           │
├─────────────────────────┤
│ PK  id (UUID)           │
│     email (VARCHAR)     │
│     password_hash       │
│     created_at          │
│     updated_at          │
└───────────┬─────────────┘
            │ 1
            │
            │
            │ N
┌───────────▼─────────────┐
│         tasks           │
├─────────────────────────┤
│ PK  id (UUID)           │
│ FK  user_id (UUID)      │
│     title (VARCHAR)     │
│     description (TEXT)  │
│     status (VARCHAR)    │
│     created_at          │
│     updated_at          │
└─────────────────────────┘
```

### 5.2 Table Specifications

#### users
| Column | Type | Constraints |
|--------|------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT gen_random_uuid() |
| email | VARCHAR(255) | UNIQUE, NOT NULL |
| password_hash | VARCHAR(255) | NOT NULL |
| created_at | TIMESTAMPTZ | DEFAULT CURRENT_TIMESTAMP |
| updated_at | TIMESTAMPTZ | DEFAULT CURRENT_TIMESTAMP |

#### tasks
| Column | Type | Constraints |
|--------|------|-------------|
| id | UUID | PRIMARY KEY, DEFAULT gen_random_uuid() |
| user_id | UUID | FOREIGN KEY → users.id, ON DELETE CASCADE |
| title | VARCHAR(255) | NOT NULL |
| description | TEXT | NULLABLE |
| status | VARCHAR(50) | DEFAULT 'pending' |
| created_at | TIMESTAMPTZ | DEFAULT CURRENT_TIMESTAMP |
| updated_at | TIMESTAMPTZ | DEFAULT CURRENT_TIMESTAMP |

---

## 6. Security Considerations

### 6.1 CORS Configuration
- Allowed origins: localhost:3000 (development)
- All methods allowed (GET, POST, PUT, DELETE)
- Credentials allowed for cookie support

### 6.2 Input Validation
- All inputs validated via Pydantic schemas
- String length limits enforced
- Type coercion handled automatically

### 6.3 Database Security
- SSL required for all connections
- Connection pooling prevents exhaustion
- Cascade delete maintains referential integrity

---

## 7. Deployment Considerations

### 7.1 Environment Variables
```bash
DATABASE_URL=postgresql://user:pass@host/neondb?sslmode=require
SECRET_KEY=change-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=10080
```

### 7.2 Production Checklist
- [ ] Update SECRET_KEY with secure random value
- [ ] Configure CORS for production domain
- [ ] Enable HTTPS
- [ ] Set up logging
- [ ] Configure rate limiting (future)
- [ ] Set up monitoring

---

## 8. Future Enhancements (Spec 2+)

### 8.1 Authentication Layer
- JWT token generation and validation
- User registration and login endpoints
- Password hashing with bcrypt

### 8.2 Authorization
- Protected routes
- User-specific task filtering
- Role-based access control

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial architecture |
