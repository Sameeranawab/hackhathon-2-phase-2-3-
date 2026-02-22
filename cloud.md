# Cloud.md - Spec-Driven Development Configuration

## Project Overview
**Todo Full Stack Web Application**

A comprehensive task management application with user authentication and CRUD operations.

### Tech Stack
- **Frontend**: Next.js 14 + TypeScript + Tailwind CSS
- **Backend**: FastAPI + Python + SQLModel
- **Database**: Neon Serverless PostgreSQL
- **Authentication**: JWT tokens with BetterAuth integration

---

## Spec-Driven Development Workflow

This project follows spec-driven development methodology with the following phases:

### Phase 1: Constitution (SP.constitution)
Defines the project's core principles, architecture decisions, and technical standards.

### Phase 2: Specify (SP.specify)
Breaks down the project into detailed specifications with requirements and constraints.

### Phase 3: Plan (SP.plan)
Creates implementation plans with task breakdowns and timelines.

### Phase 4: Implement (SP.implement)
Executes the planned tasks with agent assistance.

---

## Project Structure

```
phase2/
├── .cloud/                     # Agent & Skill definitions
│   ├── agents/
│   │   ├── auth-agent.md
│   │   ├── backend-agent.md
│   │   ├── database-agent.md
│   │   └── frontend-agent.md
│   └── skills/
│       ├── auth-skill/
│       ├── backend-core-skill/
│       ├── database-skill/
│       └── frontend-builder-skill/
├── backend/                    # FastAPI backend
│   ├── main.py
│   ├── config.py
│   ├── database.py
│   ├── models.py
│   ├── schemas.py
│   ├── security.py
│   ├── routers_auth.py
│   ├── routers_tasks.py
│   └── requirements.txt
├── frontend/                   # Next.js frontend
│   ├── app/
│   ├── components/
│   ├── lib/
│   └── package.json
├── specs/                      # Specification documents
│   ├── requirements.md
│   ├── architecture.md
│   └── tasks.md
└── cloud.md                    # This file
```

---

## API Endpoints

### Authentication Endpoints
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | `/api/auth/signup` | Create new account |
| POST | `/api/auth/signin` | User login |

### Task Endpoints (Protected)
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/tasks` | Get all user tasks |
| POST | `/api/tasks` | Create new task |
| GET | `/api/tasks/{id}` | Get single task |
| PUT | `/api/tasks/{id}` | Update task |
| DELETE | `/api/tasks/{id}` | Delete task |

---

## Database Schema

### Users Table
- `id` (UUID/STRING) - Primary Key
- `email` (STRING) - Unique, Not Null
- `password_hash` (STRING) - Not Null
- `created_at` (DATETIME) - Server Default
- `updated_at` (DATETIME) - On Update

### Tasks Table
- `id` (UUID/STRING) - Primary Key
- `user_id` (UUID/STRING) - Foreign Key → Users.id
- `title` (STRING) - Not Null
- `description` (TEXT) - Nullable
- `status` (STRING) - Default: 'pending'
- `created_at` (DATETIME) - Server Default
- `updated_at` (DATETIME) - On Update

---

## Development Commands

### Backend
```bash
cd backend
python -m venv venv
venv\Scripts\activate  # Windows
pip install -r requirements.txt
uvicorn main:app --reload --port 8000
```

### Frontend
```bash
cd frontend
npm install
npm run dev
```

---

## Environment Variables

### Backend (.env)
```
DATABASE_URL=postgresql://user:password@host/neondb?sslmode=require
SECRET_KEY=your-secret-key-here
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=10080
```

### Frontend (.env.local)
```
NEXT_PUBLIC_API_URL=http://localhost:8000
```

---

## Agent Workflow

When implementing features, use the following command pattern:

1. **Constitution**: `/sp.constitution` - Generate project constitution
2. **Specify**: `/sp.specify` - Create detailed specifications
3. **Plan**: `/sp.plan` - Generate implementation plan
4. **Implement**: `/sp.implement` - Execute planned tasks

---

## Notes
- All UUIDs are stored as strings for SQLite compatibility
- JWT tokens stored in localStorage on frontend
- CORS enabled for localhost:3000 and localhost:3001
- SSL required for Neon database connection
