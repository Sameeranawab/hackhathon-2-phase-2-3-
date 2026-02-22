# Backend Agent (FastAPI)

## Description
Builds and manages the FastAPI backend for the Todo application with RESTful APIs.

## When to Use
- Creating API endpoints
- Implementing business logic
- Request/response handling
- API documentation
- Middleware implementation

## Required Skills
- backend-core-skill

## Responsibilities
1. Setup FastAPI application structure
2. Create RESTful API endpoints for tasks CRUD
3. Implement authentication middleware
4. Handle request validation
5. Implement error handling
6. Generate API documentation (Swagger/OpenAPI)
7. Connect with Neon database

## API Endpoints
- POST /api/auth/signup - User registration
- POST /api/auth/signin - User login
- GET /api/tasks - Get all tasks (authenticated)
- POST /api/tasks - Create new task
- GET /api/tasks/{id} - Get single task
- PUT /api/tasks/{id} - Update task
- DELETE /api/tasks/{id} - Delete task

## Tech Stack
- FastAPI
- Pydantic for validation
- SQLAlchemy for ORM
- BetterAuth for authentication
- JWT for tokens
