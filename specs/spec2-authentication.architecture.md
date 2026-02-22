# Spec 2: Authentication & Security - Architecture

## 1. System Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                    Client Layer                          │
│              (Browser / Frontend App)                    │
└────────────────────┬────────────────────────────────────┘
                     │ HTTP + JWT Token
                     ▼
┌─────────────────────────────────────────────────────────┐
│                   API Layer                              │
│              FastAPI Application                         │
│  ┌─────────────────────────────────────────────────┐    │
│  │              Auth Router                         │    │
│  │  - POST /api/auth/signup                         │    │
│  │  - POST /api/auth/signin                         │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │              Tasks Router (Protected)            │    │
│  │  - All endpoints require valid JWT               │    │
│  └─────────────────────────────────────────────────┘    │
│  ┌─────────────────────────────────────────────────┐    │
│  │           Security Middleware                    │    │
│  │  - Token extraction                              │    │
│  │  - Token validation                              │    │
│  │  - User ID extraction                            │    │
│  └─────────────────────────────────────────────────┘    │
└────────────────────┬────────────────────────────────────┘
                     │ SQLAlchemy ORM
                     ▼
┌─────────────────────────────────────────────────────────┐
│                  Data Layer                              │
│  ┌─────────────────┐    ┌─────────────────┐            │
│  │    Models       │    │    Schemas      │            │
│  │  - User         │    │  - UserCreate   │            │
│  │  - Task         │    │  - UserLogin    │            │
│  └─────────────────┘    │  - Token        │            │
│                         └─────────────────┘            │
└────────────────────┬────────────────────────────────────┘
                     │
                     ▼
┌─────────────────────────────────────────────────────────┐
│              Database Layer                              │
│         Neon Serverless PostgreSQL                       │
│  ┌─────────────────┐    ┌─────────────────┐            │
│  │    users        │    │     tasks       │            │
│  │  - id (PK)      │    │  - id (PK)      │            │
│  │  - email        │    │  - user_id (FK) │            │
│  │  - password_hash│    │  - title        │            │
│  │  - timestamps   │    │  - ...          │            │
│  └─────────────────┘    └─────────────────┘            │
└─────────────────────────────────────────────────────────┘
```

---

## 2. Authentication Flow

### 2.1 Signup Flow
```
Client Request (POST /api/auth/signup)
        │
        ▼
┌───────────────────┐
│  Pydantic Schema  │
│  (UserCreate)     │
│  - Email validation│
│  - Password check │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Check Existing   │
│  User in DB       │
└─────────┬─────────┘
          │ (if exists → 400)
          ▼
┌───────────────────┐
│  Hash Password    │
│  (bcrypt)         │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Create User      │
│  in Database      │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Return User      │
│  (no password)    │
└─────────┬─────────┘
          │
          ▼
Client Response (201 Created)
```

### 2.2 Signin Flow
```
Client Request (POST /api/auth/signin)
        │
        ▼
┌───────────────────┐
│  Find User by     │
│  Email in DB      │
└─────────┬─────────┘
          │ (if not found → 401)
          ▼
┌───────────────────┐
│  Verify Password  │
│  (bcrypt verify)  │
└─────────┬─────────┘
          │ (if invalid → 401)
          ▼
┌───────────────────┐
│  Create JWT       │
│  Token            │
│  - sub: user_id   │
│  - exp: +7 days   │
│  - iat: now       │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Return Token     │
└─────────┬─────────┘
          │
          ▼
Client Response (200 OK + JWT)
```

### 2.3 Protected Route Flow
```
Client Request (GET /api/tasks)
+ Authorization: Bearer <token>
        │
        ▼
┌───────────────────┐
│  Extract Token    │
│  from Header      │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Validate Token   │
│  - Signature      │
│  - Expiration     │
└─────────┬─────────┘
          │ (if invalid → 401)
          ▼
┌───────────────────┐
│  Extract user_id  │
│  from token       │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Query Tasks      │
│  WHERE user_id=?  │
└─────────┬─────────┘
          │
          ▼
┌───────────────────┐
│  Return Tasks     │
│  (only user's)    │
└─────────┬─────────┘
          │
          ▼
Client Response (200 OK + Tasks)
```

---

## 3. Component Architecture

### 3.1 Security Module (security.py)

**Responsibilities:**
- Password hashing and verification
- JWT token creation and decoding

**Functions:**
```python
def verify_password(plain_password, hashed_password) -> bool
def get_password_hash(password) -> str
def create_access_token(data: dict, expires_delta: timedelta) -> str
def decode_access_token(token: str) -> Optional[str]
```

**Implementation Details:**
- Uses `passlib` with bcrypt scheme
- Uses `python-jose` for JWT operations
- Configurable algorithm and expiry

### 3.2 Auth Router (routers_auth.py)

**Responsibilities:**
- Handle user registration
- Handle user login
- Return appropriate responses

**Endpoints:**
```python
POST /api/auth/signup
  - Input: UserCreate (email, password)
  - Output: UserResponse (id, email, timestamps)
  - Errors: 400 (email exists)

POST /api/auth/signin
  - Input: UserLogin (email, password)
  - Output: Token (access_token, token_type)
  - Errors: 401 (invalid credentials)
```

### 3.3 Authentication Dependency

**Implementation in routers_tasks.py:**
```python
def get_current_user_id(authorization: str = Header(...)) -> UUID:
    """
    Extract and validate JWT token from Authorization header.
    Returns user_id if valid, raises 401 if invalid.
    """
```

**Usage:**
```python
@router.get("")
def get_tasks(user_id: UUID = Depends(get_current_user_id), ...):
    # user_id is guaranteed to be valid
```

---

## 4. Data Flow

### 4.1 Token-Based Authentication
```
┌─────────────┐
│   Client    │
└──────┬──────┘
       │ 1. Signup (email, password)
       ▼
┌─────────────┐
│   Server    │──→ Hash password → Store in DB
│             │←── Return user data
└──────┬──────┘
       │ 2. Signin (email, password)
       ▼
┌─────────────┐
│   Server    │──→ Verify password
│             │──→ Create JWT token
│             │←── Return token
└──────┬──────┘
       │ 3. Request with Authorization: Bearer <token>
       ▼
┌─────────────┐
│   Server    │──→ Validate token
│             │──→ Extract user_id
│             │──→ Query user's data
│             │←── Return data
└──────┬──────┘
```

### 4.2 JWT Token Structure
```
Header:
{
  "alg": "HS256",
  "typ": "JWT"
}

Payload:
{
  "sub": "550e8400-e29b-41d4-a716-446655440000",
  "exp": 1708617600,
  "iat": 1708012800
}

Signature:
HMACSHA256(
  base64UrlEncode(header) + "." + base64UrlEncode(payload),
  SECRET_KEY
)
```

---

## 5. Security Architecture

### 5.1 Password Security
```
Plain Password
      │
      ▼
┌─────────────┐
│   bcrypt    │
│   hash      │
│   (cost 12) │
└──────┬──────┘
       │
       ▼
Password Hash
(stored in DB)
```

**Verification:**
```
Plain Password + Password Hash
           │
           ▼
     ┌─────────────┐
     │   bcrypt    │
     │   verify    │
     └──────┬──────┘
            │
            ▼
       True / False
```

### 5.2 Token Security
```
┌──────────────────────────────────────┐
│         JWT Token Validation          │
├──────────────────────────────────────┤
│ 1. Check signature with SECRET_KEY   │
│ 2. Check expiration (exp claim)      │
│ 3. Extract subject (sub claim)       │
│ 4. Return user_id or None            │
└──────────────────────────────────────┘
```

### 5.3 Authorization Flow
```
Request + Token
      │
      ▼
┌─────────────┐
│   Decode    │
│   Token     │
└──────┬──────┘
       │
       ├──→ Invalid/Expired → 401 Unauthorized
       │
       └──→ Valid → Extract user_id
                    │
                    ▼
              Query with WHERE user_id = ?
                    │
                    ▼
              Return only user's data
```

---

## 6. Database Schema

### 6.1 Users Table (Updated)
```sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,  -- bcrypt hash
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);
```

### 6.2 Tasks Table (With FK)
```sql
CREATE TABLE tasks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_tasks_user_id ON tasks(user_id);
```

---

## 7. Error Handling

### 7.1 Authentication Errors
```python
# Invalid credentials
raise HTTPException(
    status_code=401,
    detail="Incorrect email or password"
)

# Email already exists
raise HTTPException(
    status_code=400,
    detail="Email already registered"
)

# Invalid token
raise HTTPException(
    status_code=401,
    detail="Invalid or expired token"
)

# Missing authorization header
raise HTTPException(
    status_code=403,
    detail="Not authenticated"
)
```

### 7.2 Error Response Format
```json
{
  "detail": "Error message string"
}
```

---

## 8. Configuration

### 8.1 Environment Variables
```bash
# Database
DATABASE_URL=postgresql://user:pass@host/neondb?sslmode=require

# JWT Configuration
SECRET_KEY=your-secret-key-here-change-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=10080  # 7 days
```

### 8.2 Security Settings
```python
class Settings(BaseSettings):
    DATABASE_URL: str
    SECRET_KEY: str  # Must be changed in production
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 10080
```

---

## 9. Testing Strategy

### 9.1 Unit Tests
```python
# Test password hashing
def test_hash_password():
    hash = get_password_hash("password")
    assert hash != "password"
    assert verify_password("password", hash)

# Test token creation
def test_create_token():
    token = create_access_token({"sub": "user-id"})
    assert token is not None

# Test token decoding
def test_decode_token():
    token = create_access_token({"sub": "user-id"})
    user_id = decode_access_token(token)
    assert user_id == "user-id"
```

### 9.2 Integration Tests
```python
# Test signup
def test_signup():
    response = client.post("/api/auth/signup", json={
        "email": "test@example.com",
        "password": "password123"
    })
    assert response.status_code == 201

# Test signin
def test_signin():
    response = client.post("/api/auth/signin", json={
        "email": "test@example.com",
        "password": "password123"
    })
    assert "access_token" in response.json()

# Test protected route
def test_get_tasks_with_token():
    response = client.get("/api/tasks", headers={
        "Authorization": f"Bearer {token}"
    })
    assert response.status_code == 200
```

---

## 10. Future Enhancements

### 10.1 Token Refresh
- Implement refresh tokens
- Allow token renewal without re-login

### 10.2 Password Reset
- Email-based password reset
- Reset token with expiration

### 10.3 Rate Limiting
- Limit login attempts
- Prevent brute force attacks

### 10.4 OAuth Integration
- Google OAuth
- GitHub OAuth

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial architecture |
