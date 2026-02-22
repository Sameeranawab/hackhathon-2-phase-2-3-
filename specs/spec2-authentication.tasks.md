# Spec 2: Authentication & Security - Tasks

## Implementation Tasks

### Task ID: SP2-T001 - Security Dependencies
**Title:** Install Security Packages  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T001  

**Description:**
Install required packages for authentication and security.

**Subtasks:**
- [x] Add python-jose[cryptography] to requirements.txt
- [x] Add passlib[bcrypt] to requirements.txt
- [x] Add bcrypt to requirements.txt
- [x] Run pip install -r requirements.txt

**Acceptance Criteria:**
- All security packages installed
- No import errors
- Packages listed in requirements.txt

---

### Task ID: SP2-T002 - Security Module
**Title:** Create Security Utilities Module  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T001, SP1-T002  

**Description:**
Implement password hashing and JWT token functions.

**Subtasks:**
- [x] Create security.py module
- [x] Implement get_password_hash() function
- [x] Implement verify_password() function
- [x] Implement create_access_token() function
- [x] Implement decode_access_token() function
- [x] Configure pwd_context with bcrypt
- [x] Handle JWT errors gracefully

**Acceptance Criteria:**
- Password hashing works correctly
- Password verification returns true/false
- Token creation includes sub, exp, iat claims
- Token decoding returns user_id or None
- Expired tokens return None

**Code Location:** `backend/security.py`

---

### Task ID: SP2-T003 - Auth Schemas
**Title:** Create Authentication Schemas  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T006  

**Description:**
Extend schemas.py with authentication-related schemas.

**Subtasks:**
- [x] Add UserCreate schema (email, password)
- [x] Add UserLogin schema (email, password)
- [x] Add Token schema (access_token, token_type)
- [x] Add TokenData schema (user_id)
- [x] Add password validation (min_length=8)
- [x] Add email validation (EmailStr)

**Acceptance Criteria:**
- All auth schemas defined
- Email validation works
- Password minimum length enforced
- Token schema matches JWT response

**Code Location:** `backend/schemas.py`

---

### Task ID: SP2-T004 - Auth Router
**Title:** Create Authentication Router  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T002, SP2-T003, SP1-T004  

**Description:**
Implement signup and signin endpoints.

**Subtasks:**
- [x] Create routers_auth.py
- [x] Define APIRouter with prefix /api/auth
- [x] Implement POST /signup endpoint
- [x] Implement POST /signin endpoint
- [x] Add duplicate email check
- [x] Add password hashing on signup
- [x] Add credential verification on signin
- [x] Return proper response types
- [x] Add error handling

**Acceptance Criteria:**
- Signup creates user with hashed password
- Duplicate emails rejected with 400
- Signin returns JWT token
- Invalid credentials return 401
- Endpoints visible in /docs

**Code Location:** `backend/routers_auth.py`

---

### Task ID: SP2-T005 - Auth Dependency
**Title:** Create Authentication Dependency  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T002  

**Description:**
Create dependency function to extract and validate JWT tokens.

**Subtasks:**
- [x] Implement get_current_user_id() function
- [x] Extract token from Authorization header
- [x] Validate Bearer prefix
- [x] Decode and validate token
- [x] Return user_id as UUID
- [x] Raise 401 for invalid tokens
- [x] Raise 403 for missing auth header

**Acceptance Criteria:**
- Valid token returns user_id
- Invalid token raises 401
- Missing header raises 403
- Works as FastAPI dependency

**Code Location:** `backend/routers_tasks.py` (or separate auth module)

---

### Task ID: SP2-T006 - Protect Task Routes
**Title:** Add Authentication to Task Endpoints  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T005, SP1-T008  

**Description:**
Update all task endpoints to require authentication.

**Subtasks:**
- [x] Add Depends(get_current_user_id) to GET /
- [x] Add Depends(get_current_user_id) to POST /
- [x] Add Depends(get_current_user_id) to GET /{id}
- [x] Add Depends(get_current_user_id) to PUT /{id}
- [x] Add Depends(get_current_user_id) to DELETE /{id}
- [x] Filter queries by user_id
- [x] Update error messages

**Acceptance Criteria:**
- All endpoints require authentication
- Unauthenticated requests return 401
- Users only see their own tasks
- User isolation enforced at database level

**Code Location:** `backend/routers_tasks.py`

---

### Task ID: SP2-T007 - Update Main App
**Title:** Include Auth Router in Application  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T004, SP1-T007  

**Description:**
Update main.py to include authentication router.

**Subtasks:**
- [x] Import auth_router from routers_auth
- [x] Add app.include_router(auth_router)
- [x] Update API documentation title/description
- [x] Test that auth endpoints appear in /docs

**Acceptance Criteria:**
- Auth endpoints accessible
- Auth endpoints visible in /docs
- No import errors
- Server starts successfully

**Code Location:** `backend/main.py`

---

### Task ID: SP2-T008 - Environment Configuration
**Title:** Update Environment Variables  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP1-T002  

**Description:**
Configure JWT-related environment variables.

**Subtasks:**
- [x] Add SECRET_KEY to .env
- [x] Add ALGORITHM to .env
- [x] Add ACCESS_TOKEN_EXPIRE_MINUTES to .env
- [x] Update .env.example with all variables
- [x] Update config.py to load new variables
- [x] Generate secure SECRET_KEY

**Acceptance Criteria:**
- All JWT settings configurable
- .env.example is complete template
- Settings load without errors
- Default values provided

**Code Location:** `backend/.env`, `backend/config.py`

---

### Task ID: SP2-T009 - Authentication Testing
**Title:** Test Authentication Flow  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T004, SP2-T006  

**Description:**
Manually test the complete authentication flow.

**Subtasks:**
- [x] Test signup via /docs
- [x] Verify user created in database
- [x] Verify password is hashed
- [x] Test signin via /docs
- [x] Verify JWT token received
- [x] Decode token to verify claims
- [x] Test task creation with token
- [x] Test task retrieval with token
- [x] Test without token (should fail)
- [x] Test with invalid token (should fail)
- [x] Test with expired token (should fail)

**Acceptance Criteria:**
- Complete auth flow works
- Tokens are valid JWT
- Protected routes reject invalid tokens
- User isolation works correctly

---

### Task ID: SP2-T010 - User Isolation Testing
**Title:** Test User Data Isolation  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T009  

**Description:**
Verify users can only access their own data.

**Subtasks:**
- [x] Create user A
- [x] Create user B
- [x] Create tasks for user A
- [x] Create tasks for user B
- [x] Login as user A
- [x] Verify user A sees only A's tasks
- [x] Try to access user B's task with A's token
- [x] Verify 404 returned
- [x] Repeat for user B

**Acceptance Criteria:**
- Users see only their own tasks
- Cross-user access returns 404
- Cascade delete works (delete user → tasks deleted)

---

### Task ID: SP2-T011 - Security Testing
**Title:** Test Security Features  
**Priority:** High  
**Status:** ✅ Completed  
**Dependencies:** SP2-T009  

**Description:**
Test security features and edge cases.

**Subtasks:**
- [x] Test password is not returned in responses
- [x] Test password hash in database
- [x] Test duplicate email rejection
- [x] Test weak password rejection
- [x] Test malformed token handling
- [x] Test missing authorization header
- [x] Test Bearer prefix validation

**Acceptance Criteria:**
- Passwords never exposed
- Invalid input handled safely
- Error messages don't leak information
- System doesn't crash on bad input

---

### Task ID: SP2-T012 - Documentation Update
**Title:** Update Documentation for Spec 2  
**Priority:** Medium  
**Status:** ✅ Completed  
**Dependencies:** SP2-T004, SP2-T006  

**Description:**
Create comprehensive documentation for Spec 2.

**Subtasks:**
- [x] Create spec2.requirements.md
- [x] Create spec2.architecture.md
- [x] Create spec2.tasks.md (this file)
- [x] Update README.md with auth info
- [x] Update API documentation
- [x] Add auth examples to QUICKSTART.md

**Acceptance Criteria:**
- All spec documents created
- README includes auth endpoints
- Authentication flow documented
- Examples provided

---

## Summary

### Completed Tasks: 12/12 ✅
- SP2-T001: Security Dependencies ✅
- SP2-T002: Security Module ✅
- SP2-T003: Auth Schemas ✅
- SP2-T004: Auth Router ✅
- SP2-T005: Auth Dependency ✅
- SP2-T006: Protect Task Routes ✅
- SP2-T007: Update Main App ✅
- SP2-T008: Environment Configuration ✅
- SP2-T009: Authentication Testing ✅
- SP2-T010: User Isolation Testing ✅
- SP2-T011: Security Testing ✅
- SP2-T012: Documentation ✅

### Total Effort: ~6-10 hours

### Next Steps
After completing Spec 2, proceed to **Spec 3: Frontend Application & Full Stack Integration** which will add:
- Next.js frontend application
- Authentication UI (signup, signin pages)
- Dashboard with task management
- API integration with Axios
- Token management in localStorage

---

## Testing Checklist

### Authentication Flow
- [ ] Signup creates user
- [ ] Password is hashed
- [ ] Signin returns token
- [ ] Token is valid JWT
- [ ] Token contains user_id

### Protected Routes
- [ ] Tasks require authentication
- [ ] Invalid token rejected
- [ ] Expired token rejected
- [ ] Missing header rejected
- [ ] Valid token accepted

### User Isolation
- [ ] User A sees only A's tasks
- [ ] User B sees only B's tasks
- [ ] Cross-user access returns 404
- [ ] Cascade delete works

### Security
- [ ] Passwords not in responses
- [ ] Passwords hashed in DB
- [ ] Duplicate emails rejected
- [ ] Weak passwords rejected
- [ ] Malformed tokens handled

---

## Version History
| Version | Date | Author | Changes |
|---------|------|--------|---------|
| 1.0 | 2024-02-21 | Team | Initial tasks |
