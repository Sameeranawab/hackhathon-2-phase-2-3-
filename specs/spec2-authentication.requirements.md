# Spec 2: Authentication & Security - Requirements

## Overview
This specification defines the authentication and security implementation for the Todo Full Stack Web Application, including JWT-based authentication, user management, and protected routes.

---

## 1. Functional Requirements

### 1.1 User Registration
- **FR-2.1**: System shall provide POST /api/auth/signup endpoint
- **FR-2.2**: System shall accept email and password for registration
- **FR-2.3**: System shall validate email format (valid email address)
- **FR-2.4**: System shall validate password minimum length (8 characters)
- **FR-2.5**: System shall hash passwords before storing using bcrypt
- **FR-2.6**: System shall prevent duplicate email registration
- **FR-2.7**: System shall return user data (excluding password) on success

### 1.2 User Login
- **FR-2.8**: System shall provide POST /api/auth/signin endpoint
- **FR-2.9**: System shall accept email and password for login
- **FR-2.10**: System shall verify credentials against stored data
- **FR-2.11**: System shall generate JWT access token on successful login
- **FR-2.12**: System shall return access token and token type

### 1.3 JWT Token Management
- **FR-2.13**: System shall create JWT tokens with user_id as subject
- **FR-2.14**: System shall include expiration timestamp in tokens
- **FR-2.15**: System shall include issued-at timestamp in tokens
- **FR-2.16**: System shall use HS256 algorithm for signing
- **FR-2.17**: System shall configure token expiry (default: 7 days)
- **FR-2.18**: System shall provide token verification function

### 1.4 Protected Routes
- **FR-2.19**: All task endpoints shall require authentication
- **FR-2.20**: System shall extract JWT from Authorization header
- **FR-2.21**: System shall validate token signature and expiration
- **FR-2.22**: System shall reject requests with invalid tokens (401)
- **FR-2.23**: System shall filter tasks by authenticated user

### 1.5 User Isolation
- **FR-2.24**: Users shall only see their own tasks
- **FR-2.25**: Users shall only update their own tasks
- **FR-2.26**: Users shall only delete their own tasks
- **FR-2.27**: System shall return 404 for other users' tasks

---

## 2. Non-Functional Requirements

### 2.1 Security
- **NFR-2.1**: Passwords shall never be stored in plain text
- **NFR-2.2**: Passwords shall never be returned in API responses
- **NFR-2.3**: JWT secret key shall be configurable via environment
- **NFR-2.4**: Token validation shall occur before database queries
- **NFR-2.5**: Failed authentication shall not reveal which field was wrong

### 2.2 Performance
- **NFR-2.6**: Token validation shall add < 10ms to request time
- **NFR-2.7**: Password hashing shall use appropriate cost factor (bcrypt 12)

### 2.3 Reliability
- **NFR-2.8**: System shall handle expired tokens gracefully
- **NFR-2.9**: System shall handle malformed tokens without crashing

---

## 3. Technical Constraints

### 3.1 Technology Stack
- **TC-2.1**: Password hashing must use bcrypt algorithm
- **TC-2.2**: JWT implementation must use python-jose library
- **TC-2.3**: Tokens must be passed in Authorization header as Bearer tokens
- **TC-2.4**: UUID must be used for user identifiers

### 3.2 Configuration
- **TC-2.5**: SECRET_KEY must be loaded from environment variables
- **TC-2.6**: Token expiry must be configurable

---

## 4. Dependencies

### 4.1 Python Packages (Additional)
```
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4
bcrypt==4.1.2
```

### 4.2 Prerequisites
- Spec 1: Backend Core (completed)
- User and Task models exist
- Basic CRUD endpoints exist

---

## 5. Data Models

### 5.1 JWT Token Structure
```json
{
  "sub": "user-uuid-string",
  "exp": 1708617600,
  "iat": 1708012800
}
```

### 5.2 Token Response
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

---

## 6. API Contracts

### 6.1 Signup Request
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

### 6.2 Signup Response (201 Created)
```json
{
  "id": "user-uuid",
  "email": "user@example.com",
  "created_at": "2024-02-21T10:00:00Z",
  "updated_at": "2024-02-21T10:00:00Z"
}
```

### 6.3 Signin Request
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```

### 6.4 Signin Response (200 OK)
```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

### 6.5 Error Responses
```json
// 400 Bad Request
{
  "detail": "Email already registered"
}

// 401 Unauthorized
{
  "detail": "Incorrect email or password"
}

// 401 Unauthorized (Invalid Token)
{
  "detail": "Invalid or expired token"
}

// 403 Forbidden
{
  "detail": "Not authenticated"
}
```

---

## 7. Security Features

### 7.1 Password Security
- Bcrypt hashing with cost factor 12
- Minimum password length: 8 characters
- Email validation using pydantic EmailStr

### 7.2 Token Security
- HS256 signing algorithm
- Configurable expiration (default: 7 days)
- Subject claim contains user ID
- Expiration claim enforced

### 7.3 Authorization
- Bearer token in Authorization header
- Token validated before database access
- User isolation enforced at query level

---

## 8. Acceptance Criteria

### Spec 2 Complete When:
- [ ] Users can signup with email/password
- [ ] Duplicate emails are rejected
- [ ] Users can signin and receive JWT token
- [ ] Invalid credentials return 401
- [ ] Task endpoints require authentication
- [ ] Valid token grants access to tasks
- [ ] Invalid/expired tokens are rejected
- [ ] Users can only access their own tasks
- [ ] Passwords are hashed in database

---

## 9. Testing Requirements

### 9.1 Unit Tests
- [ ] Password hashing works correctly
- [ ] Password verification works
- [ ] Token creation includes correct claims
- [ ] Token validation extracts user_id
- [ ] Expired tokens are rejected

### 9.2 Integration Tests
- [ ] Signup creates user with hashed password
- [ ] Signin returns valid JWT for correct credentials
- [ ] Signin fails for incorrect credentials
- [ ] Protected endpoints reject unauthenticated requests
- [ ] Protected endpoints accept valid tokens
- [ ] Users can only access their own tasks

### 9.3 Security Tests
- [ ] Passwords are not visible in database
- [ ] Passwords are not returned in responses
- [ ] Tokens cannot be forged without secret
- [ ] Expired tokens are rejected
- [ ] Malformed tokens are handled safely

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial specification |
