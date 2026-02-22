# Backend Core Skill

## Purpose
Provides instructions for building FastAPI backend with proper structure and best practices.

## Instructions

### Project Structure
```
backend/
├── main.py              # FastAPI app entry point
├── config.py            # Configuration settings
├── database.py          # Database connection
├── models/              # SQLAlchemy models
│   ├── __init__.py
│   ├── user.py
│   └── task.py
├── schemas/             # Pydantic schemas
│   ├── __init__.py
│   ├── user.py
│   └── task.py
├── routers/             # API routers
│   ├── __init__.py
│   ├── auth.py
│   └── tasks.py
├── services/            # Business logic
│   ├── __init__.py
│   ├── auth_service.py
│   └── task_service.py
└── utils/               # Utilities
    ├── __init__.py
    └── security.py
```

### API Endpoint Standards
- Use RESTful conventions
- Return proper HTTP status codes
- Implement consistent error responses
- Use async/await for all endpoints

### Request/Response Schemas

#### User Schemas
```python
class UserCreate(BaseModel):
    email: EmailStr
    password: str

class UserLogin(BaseModel):
    email: EmailStr
    password: str

class UserResponse(BaseModel):
    id: str
    email: str
    created_at: datetime
```

#### Task Schemas
```python
class TaskCreate(BaseModel):
    title: str
    description: Optional[str] = None
    status: str = "pending"

class TaskUpdate(BaseModel):
    title: Optional[str] = None
    description: Optional[str] = None
    status: Optional[str] = None

class TaskResponse(BaseModel):
    id: str
    user_id: str
    title: str
    description: Optional[str]
    status: str
    created_at: datetime
    updated_at: datetime
```

### Authentication Middleware
- Extract JWT token from Authorization header
- Validate token signature and expiry
- Add user_id to request state
- Return 401 for invalid/missing tokens

### Error Handling
- Use custom exception handlers
- Return consistent error format
- Log errors for debugging
- Don't expose internal errors to client

### CORS Configuration
- Allow frontend origin
- Allow credentials
- Allow necessary methods (GET, POST, PUT, DELETE)
