# SP.plan - Implementation Plan Prompt

## Task
Generate detailed implementation plans for the Todo Full Stack Web Application divided into 3 specs with task breakdowns.

## Project Context
Building a full-stack Todo application following spec-driven development:
- Spec 1: Backend Core & Data Layer
- Spec 2: Authentication & Security Integration
- Spec 3: Frontend Application & Full Stack Integration

---

## Spec 1: Backend Core & Data Layer

### High-Level Architecture
```
┌─────────────────┐
│   FastAPI App   │
│    (main.py)    │
└────────┬────────┘
         │
    ┌────┴────┐
    │  Routers │
    └────┬────┘
         │
    ┌────┴────┐     ┌──────────────┐
    │ Models  │────▶│  Database    │
    │ Schemas │     │  (Neon PG)   │
    └─────────┘     └──────────────┘
```

### Task Breakdown - Spec 1

#### Phase 1.1: Project Setup
**Task 1.1.1**: Create backend directory structure
- Create `backend/` folder
- Create empty files: main.py, config.py, database.py, models.py, schemas.py
- Create requirements.txt with dependencies
- Create .env file with DATABASE_URL

**Dependencies**: None
**Acceptance**: Directory structure exists

**Task 1.1.2**: Install Python dependencies
- Add to requirements.txt:
  - fastapi==0.109.0
  - uvicorn[standard]==0.27.0
  - sqlmodel==0.0.14
  - psycopg2-binary==2.9.9
  - pydantic==2.5.3
  - pydantic-settings==2.1.0
  - python-dotenv==1.0.0

**Dependencies**: Task 1.1.1
**Acceptance**: pip install -r requirements.txt succeeds

---

#### Phase 1.2: Database Configuration
**Task 1.2.1**: Create config.py
- Import BaseSettings from pydantic_settings
- Create Settings class with DATABASE_URL
- Load from .env file
- Create settings instance

**Dependencies**: Task 1.1.2
**Acceptance**: Settings load correctly from .env

**Task 1.2.2**: Create database.py
- Create SQLAlchemy engine with DATABASE_URL
- Create SessionLocal sessionmaker
- Create Base declarative base
- Create get_db dependency function

**Dependencies**: Task 1.2.1
**Acceptance**: Database connection works

---

#### Phase 1.3: Database Models
**Task 1.3.1**: Create User model in models.py
- Table name: users
- Fields: id (UUID), email (String), password_hash (String), created_at, updated_at
- Relationship to tasks

**Dependencies**: Task 1.2.2
**Acceptance**: User model defined correctly

**Task 1.3.2**: Create Task model in models.py
- Table name: tasks
- Fields: id (UUID), user_id (FK), title, description, status, created_at, updated_at
- Relationship to user

**Dependencies**: Task 1.3.1
**Acceptance**: Task model defined correctly

---

#### Phase 1.4: Pydantic Schemas
**Task 1.4.1**: Create Task schemas in schemas.py
- TaskCreate: title (required), description (optional), status (default: pending)
- TaskUpdate: all fields optional
- TaskResponse: all fields including id and timestamps

**Dependencies**: Task 1.3.2
**Acceptance**: Schemas validate correctly

---

#### Phase 1.5: API Router
**Task 1.5.1**: Create routers_tasks.py
- Import FastAPI, Depends, HTTPException
- Create APIRouter with prefix /api/tasks
- Implement GET / - list all tasks
- Implement POST / - create task
- Implement GET /{id} - get single task
- Implement PUT /{id} - update task
- Implement DELETE /{id} - delete task

**Dependencies**: Task 1.4.1
**Acceptance**: All endpoints defined

---

#### Phase 1.6: Main Application
**Task 1.6.1**: Create main.py
- Create FastAPI app instance
- Add CORS middleware
- Include tasks router
- Add root endpoint GET /
- Add health endpoint GET /health
- Create tables on startup

**Dependencies**: Task 1.5.1
**Acceptance**: Server starts on port 8000

**Task 1.6.2**: Test API endpoints
- Start server with uvicorn
- Open http://localhost:8000/docs
- Test each endpoint
- Verify database operations

**Dependencies**: Task 1.6.1
**Acceptance**: All endpoints return expected responses

---

## Spec 2: Authentication & Security Integration

### Task Breakdown - Spec 2

#### Phase 2.1: Security Utilities
**Task 2.1.1**: Create security.py
- Import passlib CryptContext
- Import python-jose jwt
- Create pwd_context with bcrypt
- Implement verify_password function
- Implement get_password_hash function

**Dependencies**: Spec 1 complete
**Acceptance**: Password hashing works

**Task 2.1.2**: Implement JWT functions
- Implement create_access_token with exp claim
- Implement decode_access_token with validation
- Add config for SECRET_KEY and ALGORITHM

**Dependencies**: Task 2.1.1
**Acceptance**: Token creation/decoding works

---

#### Phase 2.2: Auth Schemas
**Task 2.2.1**: Create auth schemas in schemas.py
- UserCreate: email (EmailStr), password (min 8)
- UserLogin: email, password
- UserResponse: id, email, created_at
- Token: access_token, token_type

**Dependencies**: Task 2.1.2
**Acceptance**: Schemas validate correctly

---

#### Phase 2.3: Auth Router
**Task 2.3.1**: Create routers_auth.py
- Create APIRouter with prefix /api/auth
- Implement POST /signup
  - Check if email exists
  - Hash password
  - Create user in database
- Implement POST /signin
  - Find user by email
  - Verify password
  - Create JWT token

**Dependencies**: Task 2.2.1
**Acceptance**: Signup and signin work

---

#### Phase 2.4: Auth Middleware
**Task 2.4.1**: Create auth dependency
- Implement get_current_user function
- Extract token from Authorization header
- Decode JWT token
- Get user from database
- Return user or raise 401

**Dependencies**: Task 2.3.1
**Acceptance**: Dependency returns user for valid token

**Task 2.4.2**: Protect task endpoints
- Add get_current_user dependency to task routes
- Filter tasks by user_id
- Update task creation to set user_id
- Update responses to include user_id

**Dependencies**: Task 2.4.1
**Acceptance**: Users can only access their own tasks

---

#### Phase 2.5: Update Main App
**Task 2.5.1**: Update main.py
- Include auth router
- Update CORS origins
- Update API documentation

**Dependencies**: Task 2.4.2
**Acceptance**: /docs shows auth endpoints

**Task 2.5.2**: Test authentication flow
- Signup a new user
- Signin and get token
- Use token to access tasks
- Verify user isolation

**Dependencies**: Task 2.5.1
**Acceptance**: Full auth flow works

---

## Spec 3: Frontend Application & Full Stack Integration

### Task Breakdown - Spec 3

#### Phase 3.1: Next.js Setup
**Task 3.1.1**: Create frontend directory
- Run npx create-next-app@14 frontend
- Select TypeScript, Tailwind CSS, App Router
- Configure eslint

**Dependencies**: Spec 2 complete
**Acceptance**: Next.js app runs on port 3000

**Task 3.1.2**: Configure environment
- Create .env.local with NEXT_PUBLIC_API_URL
- Install axios for HTTP client
- Install additional dependencies

**Dependencies**: Task 3.1.1
**Acceptance**: Environment configured

---

#### Phase 3.2: API Client
**Task 3.2.1**: Create lib/axios.ts
- Create axios instance with baseURL
- Add request interceptor for auth header
- Add response interceptor for error handling

**Dependencies**: Task 3.1.2
**Acceptance**: API client configured

**Task 3.2.2**: Create lib/auth.ts
- Implement getToken function
- Implement setToken function
- Implement removeToken function
- Implement isAuthenticated check

**Dependencies**: Task 3.2.1
**Acceptance**: Token management works

---

#### Phase 3.3: Auth Context
**Task 3.3.1**: Create context/AuthContext.tsx
- Create AuthProvider component
- Implement login function
- Implement logout function
- Implement signup function
- Provide auth state to children

**Dependencies**: Task 3.2.2
**Acceptance**: Context provides auth functions

---

#### Phase 3.4: Landing Page
**Task 3.4.1**: Update app/page.tsx
- Add app title and description
- Add "Get Started" button
- Add features section
- Style with Tailwind

**Dependencies**: Task 3.3.1
**Acceptance**: Landing page renders

---

#### Phase 3.5: Signup Page
**Task 3.5.1**: Create app/signup/page.tsx
- Create signup form with email/password
- Add form validation
- Call signup API
- Redirect to dashboard on success
- Show errors on failure

**Dependencies**: Task 3.4.1
**Acceptance**: Signup works

---

#### Phase 3.6: Signin Page
**Task 3.6.1**: Create app/signin/page.tsx
- Create signin form
- Call signin API
- Store token in localStorage
- Redirect to dashboard on success
- Show errors on failure

**Dependencies**: Task 3.5.1
**Acceptance**: Signin works

---

#### Phase 3.7: Dashboard Page
**Task 3.7.1**: Create app/dashboard/page.tsx
- Protect route (redirect if not authenticated)
- Fetch and display user's tasks
- Add "Create Task" button
- Add task list with edit/delete

**Dependencies**: Task 3.6.1
**Acceptance**: Dashboard shows tasks

---

#### Phase 3.8: Task Components
**Task 3.8.1**: Create components/TaskForm.tsx
- Form for create/edit task
- Fields: title, description, status
- Validation
- Submit handler

**Dependencies**: Task 3.7.1
**Acceptance**: Form creates/updates tasks

**Task 3.8.2**: Create components/TaskItem.tsx
- Display task details
- Edit button
- Delete button
- Status badge

**Dependencies**: Task 3.8.1
**Acceptance**: Task item renders correctly

---

#### Phase 3.9: Integration Testing
**Task 3.9.1**: Test full user flow
- Signup → Dashboard → Create task → Edit → Delete → Logout
- Verify data persists after refresh
- Test token expiry redirect

**Dependencies**: Task 3.8.2
**Acceptance**: Full flow works end-to-end

**Task 3.9.2**: Responsive testing
- Test on mobile viewport
- Test on tablet viewport
- Test on desktop viewport
- Fix any layout issues

**Dependencies**: Task 3.9.1
**Acceptance**: Works on all screen sizes

---

## Task Summary

### Spec 1: 11 Tasks
- 1.1.x: Project Setup (2 tasks)
- 1.2.x: Database Config (2 tasks)
- 1.3.x: Models (2 tasks)
- 1.4.x: Schemas (1 task)
- 1.5.x: Router (1 task)
- 1.6.x: Main App (2 tasks)

### Spec 2: 7 Tasks
- 2.1.x: Security (2 tasks)
- 2.2.x: Auth Schemas (1 task)
- 2.3.x: Auth Router (1 task)
- 2.4.x: Middleware (2 tasks)
- 2.5.x: Integration (1 task)

### Spec 3: 11 Tasks
- 3.1.x: Next.js Setup (2 tasks)
- 3.2.x: API Client (2 tasks)
- 3.3.x: Auth Context (1 task)
- 3.4.x: Landing (1 task)
- 3.5.x: Signup (1 task)
- 3.6.x: Signin (1 task)
- 3.7.x: Dashboard (1 task)
- 3.8.x: Components (2 tasks)
- 3.9.x: Testing (2 tasks)

**Total: 29 Tasks**

---

## Implementation Order

1. Complete all Spec 1 tasks first
2. Then complete all Spec 2 tasks
3. Finally complete all Spec 3 tasks

Each task must pass acceptance criteria before moving to the next.

---

## Output Format

Generate task files with:
- Task ID (e.g., 1.1.1)
- Task name
- Description
- Dependencies
- Acceptance criteria
- Implementation notes

Organize tasks by spec and phase for clear progression.
