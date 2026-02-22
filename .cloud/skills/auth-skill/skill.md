# Auth Skill

## Purpose
Provides instructions for implementing secure user authentication with BetterAuth and JWT.

## Instructions

### Sign Up Flow
1. Receive user email and password
2. Validate email format and password strength
3. Hash password using bcrypt (12 rounds)
4. Check if user already exists
5. Create new user in database
6. Generate JWT token
7. Return user data + token

### Sign In Flow
1. Receive user email and password
2. Find user in database
3. Verify password hash
4. Generate JWT token
5. Return user data + token

### Password Hashing
- Use bcrypt with salt rounds = 12
- Never store plain text passwords
- Minimum password length: 8 characters

### JWT Token Management
- Token expiry: 7 days for access token
- Store JWT secret in environment variables
- Include user_id in token payload
- Sign token with HS256 algorithm

### BetterAuth Integration
- Initialize BetterAuth with JWT strategy
- Configure auth middleware
- Implement auth guards for protected routes
- Handle token refresh logic

### Security Requirements
- Implement rate limiting (5 requests/minute for auth endpoints)
- Use HTTPS in production
- Sanitize all user inputs
- Implement CSRF protection
