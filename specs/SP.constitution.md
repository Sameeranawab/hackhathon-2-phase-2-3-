# SP.constitution - Project Constitution Prompt

## Task
Generate a comprehensive constitution file for the Todo Full Stack Web Application project.

## Project Details

### Overview
Build a full-stack Todo web application with user authentication, task management, and persistent storage.

### Technology Stack
- **Frontend**: Next.js 14 (App Router), TypeScript, Tailwind CSS
- **Backend**: FastAPI, Python, SQLModel (ORM)
- **Database**: Neon Serverless PostgreSQL
- **Authentication**: JWT tokens with BetterAuth-style integration

### Core Requirements

#### Backend Requirements
1. FastAPI application with proper structure
2. RESTful API endpoints for authentication and tasks
3. SQLModel/SQLAlchemy ORM models
4. Neon Serverless PostgreSQL integration with SSL
5. JWT token-based authentication
6. Password hashing with bcrypt
7. CORS configuration for frontend access
8. Request/response validation with Pydantic
9. Proper error handling and HTTP status codes
10. Auto-generated API documentation (Swagger/OpenAPI)

#### Frontend Requirements
1. Next.js 14 with App Router
2. TypeScript for type safety
3. Tailwind CSS for styling
4. Authentication flow (signup, signin, logout)
5. Protected dashboard route
6. Task CRUD operations
7. Responsive design
8. API integration with Axios
9. Token management (localStorage)
10. Auto-redirect on token expiry

#### Database Requirements
1. Users table with email uniqueness
2. Tasks table with user foreign key
3. Cascade delete for user tasks
4. Timestamps (created_at, updated_at)
5. SSL-enabled connections
6. Connection pooling

### API Endpoints Specification

#### Authentication
- `POST /api/auth/signup` - Create new user account
  - Request: { email: string, password: string }
  - Response: { id: string, email: string, created_at: datetime }
  - Status: 201 Created

- `POST /api/auth/signin` - User login
  - Request: { email: string, password: string }
  - Response: { access_token: string, token_type: "bearer" }
  - Status: 200 OK

#### Tasks (Protected - Requires JWT)
- `GET /api/tasks` - Get all tasks for authenticated user
  - Response: TaskResponse[]
  - Status: 200 OK

- `POST /api/tasks` - Create new task
  - Request: { title: string, description?: string, status?: string }
  - Response: TaskResponse
  - Status: 201 Created

- `GET /api/tasks/{id}` - Get single task
  - Response: TaskResponse
  - Status: 200 OK

- `PUT /api/tasks/{id}` - Update task
  - Request: { title?: string, description?: string, status?: string }
  - Response: TaskResponse
  - Status: 200 OK

- `DELETE /api/tasks/{id}` - Delete task
  - Status: 204 No Content

### Database Schema

#### Users Table
```
- id: UUID/STRING (primary key, auto-generated)
- email: STRING(255) (unique, not null)
- password_hash: STRING(255) (not null)
- created_at: DATETIME (server default now)
- updated_at: DATETIME (on update now)
```

#### Tasks Table
```
- id: UUID/STRING (primary key, auto-generated)
- user_id: UUID/STRING (foreign key → users.id, cascade delete)
- title: STRING(255) (not null)
- description: TEXT (nullable)
- status: STRING(50) (default: 'pending')
- created_at: DATETIME (server default now)
- updated_at: DATETIME (on update now)
```

### Security Requirements
1. Password hashing with bcrypt
2. JWT tokens with configurable expiry
3. Protected routes require valid token
4. CORS restricted to frontend origins
5. SQL injection prevention via ORM
6. Input validation with Pydantic

### Project Structure Standards

#### Backend Structure
```
backend/
├── main.py              # FastAPI app entry
├── config.py            # Settings from .env
├── database.py          # DB connection & session
├── models.py            # SQLAlchemy models
├── schemas.py           # Pydantic schemas
├── security.py          # Auth utilities
├── routers_auth.py      # Auth endpoints
├── routers_tasks.py     # Task endpoints
├── requirements.txt     # Python dependencies
└── .env                 # Environment variables
```

#### Frontend Structure
```
frontend/
├── app/
│   ├── page.tsx         # Landing page
│   ├── signup/
│   ├── signin/
│   └── dashboard/
├── components/          # Reusable components
├── lib/                 # Utilities (axios, auth)
├── package.json
└── .env.local           # Frontend env vars
```

### Development Workflow
1. Use spec-driven development approach
2. Divide project into 3 specs:
   - Spec 1: Backend Core & Data Layer
   - Spec 2: Authentication & Security
   - Spec 3: Frontend & Full Stack Integration
3. Create prompts for constitution, specify, and plan phases
4. Implement with agent assistance
5. Test each spec before moving to next

### Quality Standards
1. Type safety (TypeScript frontend, Python type hints backend)
2. Consistent error handling
3. Proper HTTP status codes
4. API documentation auto-generated
5. Clean code with separation of concerns
6. Environment variables for configuration
7. Git-friendly structure

---

## Output Format
Generate a constitution file that includes:
1. Project overview and goals
2. Technology decisions with rationale
3. Architecture diagram/description
4. API specification
5. Database schema
6. Security approach
7. Development workflow
8. Quality standards

This constitution will guide all subsequent development phases.
