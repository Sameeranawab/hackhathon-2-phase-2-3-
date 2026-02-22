# Spec 1: Backend Core & Data Layer - Tasks

## Implementation Tasks

### Task ID: SP1-T001 - Project Setup
**Title:** Initialize Backend Project Structure  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** None  

**Description:**
Create the basic project structure for the FastAPI backend.

**Subtasks:**
- [x] Create backend directory
- [x] Create requirements.txt with all dependencies
- [x] Create .env.example template
- [x] Create .gitignore for Python project

**Acceptance Criteria:**
- All required Python packages listed in requirements.txt
- Environment template includes all necessary variables
- .gitignore excludes venv, .env, __pycache__, .db files

---

### Task ID: SP1-T002 - Configuration Module
**Title:** Create Configuration Management  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T001  

**Description:**
Implement configuration management using pydantic-settings.

**Subtasks:**
- [x] Create config.py with Settings class
- [x] Define DATABASE_URL setting
- [x] Define SECRET_KEY setting
- [x] Define JWT settings (for future use)
- [x] Load settings from .env file

**Acceptance Criteria:**
- Settings class loads from .env file
- Type validation works correctly
- Default values provided for optional settings
- Import works: `from config import settings`

---

### Task ID: SP1-T003 - Database Connection
**Title:** Setup Database Connection & Session  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T002  

**Description:**
Configure SQLAlchemy engine and session management.

**Subtasks:**
- [x] Create database.py module
- [x] Configure SQLAlchemy engine with connection pooling
- [x] Set up SSL for Neon PostgreSQL
- [x] Create SessionLocal session factory
- [x] Create declarative Base
- [x] Implement get_db() dependency function

**Acceptance Criteria:**
- Database engine connects successfully
- Connection pooling configured (pool_size=5)
- SSL enabled for PostgreSQL connection
- get_db() yields session and closes properly
- Base class ready for model definitions

---

### Task ID: SP1-T004 - User Model
**Title:** Create User Database Model  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T003  

**Description:**
Define the User ORM model for authentication.

**Subtasks:**
- [x] Create models.py
- [x] Define User class with SQLAlchemy
- [x] Add fields: id, email, password_hash, created_at, updated_at
- [x] Configure UUID primary key
- [x] Add unique constraint on email
- [x] Add relationship to Task model

**Acceptance Criteria:**
- User model inherits from Base
- All fields have correct types
- Email is unique and indexed
- Timestamps auto-populate
- Relationship to Task defined

---

### Task ID: SP1-T005 - Task Model
**Title:** Create Task Database Model  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T003, SP1-T004  

**Description:**
Define the Task ORM model for todo items.

**Subtasks:**
- [x] Define Task class with SQLAlchemy
- [x] Add fields: id, user_id, title, description, status, created_at, updated_at
- [x] Configure foreign key to User
- [x] Set cascade delete behavior
- [x] Add default status value
- [x] Add indexes for performance

**Acceptance Criteria:**
- Task model inherits from Base
- Foreign key references User.id
- Cascade delete removes tasks when user deleted
- Default status is 'pending'
- user_id is indexed for fast lookups

---

### Task ID: SP1-T006 - Pydantic Schemas
**Title:** Create Request/Response Schemas  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T004, SP1-T005  

**Description:**
Define Pydantic schemas for API validation.

**Subtasks:**
- [x] Create schemas.py
- [x] Define TaskCreate schema
- [x] Define TaskUpdate schema (all fields optional)
- [x] Define TaskResponse schema
- [x] Define UserCreate schema (for Spec 2)
- [x] Define UserLogin schema (for Spec 2)
- [x] Define UserResponse schema
- [x] Configure from_attributes for ORM mode

**Acceptance Criteria:**
- All schemas defined in schemas.py
- Validation rules applied (min_length, max_length, EmailStr)
- Response schemas use from_attributes=True
- Optional fields marked correctly

---

### Task ID: SP1-T007 - FastAPI Application
**Title:** Create Main Application File  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T003, SP1-T004, SP1-T005  

**Description:**
Initialize the FastAPI application with middleware.

**Subtasks:**
- [x] Create main.py
- [x] Initialize FastAPI app with metadata
- [x] Add CORS middleware
- [x] Configure allowed origins
- [x] Create database tables on startup
- [x] Define root endpoint
- [x] Define health endpoint

**Acceptance Criteria:**
- App starts without errors
- CORS configured for localhost:3000
- Tables created on startup
- Root endpoint returns welcome message
- Health endpoint returns 200 OK
- API docs available at /docs

---

### Task ID: SP1-T008 - Task Router
**Title:** Implement Task CRUD Endpoints  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T003, SP1-T005, SP1-T006, SP1-T007  

**Description:**
Create the task router with all CRUD operations.

**Subtasks:**
- [x] Create routers_tasks.py
- [x] Define APIRouter with prefix /api/tasks
- [x] Implement GET / (list all tasks)
- [x] Implement POST / (create task)
- [x] Implement GET /{task_id} (get single task)
- [x] Implement PUT /{task_id} (update task)
- [x] Implement DELETE /{task_id} (delete task)
- [x] Add proper error handling
- [x] Add status codes

**Acceptance Criteria:**
- All 5 CRUD endpoints functional
- Proper HTTP status codes returned
- 404 returned for non-existent tasks
- Validation errors return 422
- Response matches TaskResponse schema
- Endpoints visible in /docs

---

### Task ID: SP1-T009 - Database Testing
**Title:** Test Database Operations  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T008  

**Description:**
Verify all database operations work correctly.

**Subtasks:**
- [x] Start backend server
- [x] Navigate to /docs
- [x] Test POST /api/tasks - create task
- [x] Test GET /api/tasks - list tasks
- [x] Test GET /api/tasks/{id} - get single task
- [x] Test PUT /api/tasks/{id} - update task
- [x] Test DELETE /api/tasks/{id} - delete task
- [x] Verify data persists in database

**Acceptance Criteria:**
- All endpoints return expected responses
- Data persists across requests
- Updates modify correct records
- Deletes remove records permanently
- No console errors

---

### Task ID: SP1-T010 - Documentation
**Title:** Update Project Documentation  
**Priority:** Medium  
**Status:** ✅ Completed  
**Dependencies:** SP1-T008  

**Description:**
Create comprehensive documentation for Spec 1.

**Subtasks:**
- [x] Update README.md with backend info
- [x] Update QUICKSTART.md with setup steps
- [x] Create spec1.requirements.md
- [x] Create spec1.architecture.md
- [x] Create spec1.tasks.md (this file)
- [x] Document all API endpoints
- [x] Add environment variable examples

**Acceptance Criteria:**
- README.md contains project overview
- QUICKSTART.md has step-by-step setup
- All spec documents created
- API endpoints documented
- .env.example is complete

---

## Summary

### Completed Tasks: 10/10 ✅
- SP1-T001: Project Setup ✅
- SP1-T002: Configuration Module ✅
- SP1-T003: Database Connection ✅
- SP1-T004: User Model ✅
- SP1-T005: Task Model ✅
- SP1-T006: Pydantic Schemas ✅
- SP1-T007: FastAPI Application ✅
- SP1-T008: Task Router ✅
- SP1-T009: Database Testing ✅
- SP1-T010: Documentation ✅

### Total Effort: ~8-12 hours

### Next Steps
After completing Spec 1, proceed to **Spec 2: Authentication & Security** which will add:
- User registration and login
- JWT token generation
- Protected routes
- User-specific task filtering

---

## Testing Checklist

### Manual Testing
- [ ] Server starts successfully
- [ ] /docs shows all endpoints
- [ ] /health returns 200
- [ ] Can create tasks via /docs
- [ ] Can read tasks via /docs
- [ ] Can update tasks via /docs
- [ ] Can delete tasks via /docs
- [ ] Data persists in database

### API Documentation
- [ ] All endpoints have descriptions
- [ ] Request/response schemas visible
- [ ] Example values provided
- [ ] Error responses documented

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial tasks |
