# SP.specify - Project Specification Prompt

## Task
Generate detailed specifications for the Todo Full Stack Web Application divided into 3 specs.

## Project Context
Building a full-stack Todo application with:
- Next.js 14 frontend
- FastAPI backend
- Neon Serverless PostgreSQL database
- JWT authentication

---

## Spec Division Strategy

Divide the project into **3 comprehensive specs**:

### Spec 1: Backend Core & Data Layer
**Focus**: FastAPI setup, database models, basic CRUD endpoints

**Components**:
1. FastAPI application structure
2. Database connection (Neon PostgreSQL)
3. SQLModel/SQLAlchemy models (User, Task)
4. Pydantic schemas for validation
5. Basic CRUD endpoints for tasks
6. Database session management
7. Configuration management

**Deliverables**:
- Working FastAPI server
- Database tables created
- Task CRUD operations functional
- API documentation available at /docs

**Endpoints**:
- GET /health - Health check
- GET /api/tasks - List tasks (no auth initially)
- POST /api/tasks - Create task
- GET /api/tasks/{id} - Get task
- PUT /api/tasks/{id} - Update task
- DELETE /api/tasks/{id} - Delete task

---

### Spec 2: Authentication & Security Integration
**Focus**: JWT authentication, user management, protected routes

**Components**:
1. User registration (signup)
2. User login (signin)
3. JWT token generation
4. Password hashing with bcrypt
5. Token verification middleware
6. Protected route decorators
7. User-specific task filtering
8. Security best practices

**Deliverables**:
- User signup endpoint
- User signin with JWT token
- Protected task endpoints
- User isolation (users see only their tasks)
- Token expiry handling

**Endpoints**:
- POST /api/auth/signup - User registration
- POST /api/auth/signin - User login
- All task endpoints now protected with JWT

**Security Features**:
- Password hashing (bcrypt)
- JWT tokens with configurable expiry
- Authorization header parsing
- 401/403 error responses

---

### Spec 3: Frontend Application & Full Stack Integration
**Focus**: Next.js frontend, API integration, complete user experience

**Components**:
1. Next.js 14 app setup
2. TypeScript configuration
3. Tailwind CSS styling
4. Authentication pages (signup, signin)
5. Dashboard with task list
6. Task creation/editing UI
7. API integration with Axios
8. Token management (localStorage)
9. Protected routes
10. Responsive design

**Deliverables**:
- Landing page
- Signup page with form validation
- Signin page with error handling
- Dashboard showing user's tasks
- Create, edit, delete tasks from UI
- Logout functionality
- Auto-redirect on token expiry
- Responsive mobile-friendly design

**Pages**:
- `/` - Landing page
- `/signup` - User registration
- `/signin` - User login
- `/dashboard` - Task management (protected)

**Integration Points**:
- Frontend calls backend API
- Token stored in localStorage
- Axios interceptors for auth headers
- Error handling for API failures
- Loading states

---

## Specification Requirements

For each spec, include:

### 1. Requirements.md
- Functional requirements
- Non-functional requirements
- Technical constraints
- Dependencies

### 2. Architecture.md
- Component diagram
- Data flow
- API contracts
- Database schema

### 3. Tasks.md
- Implementation tasks with IDs
- Task dependencies
- Acceptance criteria
- Testing requirements

---

## Detailed Specifications

### Spec 1: Backend Core - Detailed Requirements

#### Database Configuration
```
DATABASE_URL: postgresql://user:pass@host/neondb?sslmode=require
Connection pooling: Enabled
SSL: Required
```

#### Models
```python
User:
  - id: UUID/STRING (PK)
  - email: STRING (unique)
  - password_hash: STRING
  - created_at: DATETIME
  - updated_at: DATETIME

Task:
  - id: UUID/STRING (PK)
  - user_id: UUID/STRING (FK)
  - title: STRING
  - description: TEXT (optional)
  - status: STRING (pending/active/completed)
  - created_at: DATETIME
  - updated_at: DATETIME
```

#### Schemas
```python
TaskCreate: title, description?, status?
TaskUpdate: title?, description?, status?
TaskResponse: id, user_id, title, description, status, timestamps
```

#### Configuration
```python
Settings:
  - DATABASE_URL from .env
  - SECRET_KEY from .env
  - ALGORITHM: HS256
  - ACCESS_TOKEN_EXPIRE_MINUTES: 10080
```

---

### Spec 2: Authentication - Detailed Requirements

#### Token Structure
```python
JWT Payload:
  - sub: user_id
  - exp: expiration timestamp
  - iat: issued at timestamp
```

#### Security Functions
```python
- get_password_hash(password) -> hashed_password
- verify_password(plain, hashed) -> bool
- create_access_token(data, expires_delta) -> token
- decode_access_token(token) -> user_id or None
```

#### Auth Middleware
```python
- Extract token from "Authorization: Bearer <token>"
- Validate token signature
- Check expiration
- Get user from database
- Add user_id to request state
```

#### Error Responses
```json
401 Unauthorized:
{ "detail": "Invalid credentials" }

403 Forbidden:
{ "detail": "Not authenticated" }
```

---

### Spec 3: Frontend - Detailed Requirements

#### Page Components
```
Landing Page:
  - App title and description
  - "Get Started" button → /signup

Signup Page:
  - Email input
  - Password input (min 8 chars)
  - Submit button
  - Link to signin
  - Error display

Signin Page:
  - Email input
  - Password input
  - Submit button
  - Link to signup
  - Error display

Dashboard:
  - Welcome message
  - Logout button
  - Task list (title, description, status)
  - Add task button/modal
  - Edit/Delete actions per task
  - Filter by status
```

#### API Integration
```typescript
axios instance:
  - baseURL: http://localhost:8000
  - headers: { Authorization: `Bearer ${token}` }
  - interceptors: auto-attach token

Auth API:
  - signup(email, password)
  - signin(email, password)

Task API:
  - getTasks()
  - createTask(data)
  - updateTask(id, data)
  - deleteTask(id)
```

#### State Management
```typescript
localStorage:
  - token: JWT access token
  - user: { id, email }

Auth Context:
  - isAuthenticated: boolean
  - user: User | null
  - login(token, user)
  - logout()
```

---

## Testing Requirements

### Spec 1 Tests
- [ ] Database connection successful
- [ ] Models create tables correctly
- [ ] CRUD endpoints return correct data
- [ ] Validation rejects invalid input

### Spec 2 Tests
- [ ] Signup creates user with hashed password
- [ ] Signin returns valid JWT
- [ ] Protected endpoints reject unauthenticated requests
- [ ] Users can only access their own tasks

### Spec 3 Tests
- [ ] All pages render correctly
- [ ] Forms validate input
- [ ] API calls succeed with valid token
- [ ] Token expiry redirects to signin
- [ ] Responsive on mobile devices

---

## Output Format

Generate specification documents for each of the 3 specs:

1. **requirements.md** - Detailed requirements for the spec
2. **architecture.md** - Architecture and design for the spec
3. **tasks.md** - Implementation tasks with IDs

Each spec builds on the previous one. Spec 1 must be complete before Spec 2, and Spec 2 before Spec 3.

---

## Success Criteria

### Spec 1 Complete When:
- Backend server runs on port 8000
- Database tables exist
- All CRUD endpoints work via /docs
- Health endpoint returns 200

### Spec 2 Complete When:
- Users can signup/signin
- JWT tokens are valid
- Task endpoints require authentication
- User data is isolated

### Spec 3 Complete When:
- All pages accessible
- Full CRUD from UI
- Authentication flow works
- Responsive design
- No console errors

---

## Notes
- Use UUID as string for compatibility
- Enable CORS for localhost:3000
- Use environment variables for all config
- Implement proper error handling
- Generate OpenAPI documentation
- Follow RESTful conventions
