# Phase 2 - Full Stack Todo App

## 📋 Project Overview
A full-stack Todo application built with:
- **Frontend**: Next.js 14 + TypeScript + Tailwind CSS
- **Backend**: FastAPI + Python
- **Database**: Neon Serverless PostgreSQL
- **Authentication**: JWT tokens

## 🏗️ Project Structure
```
phase2/
├── .cloud/                 # Agent & Skill definitions
│   ├── agents/
│   │   ├── auth-agent.md
│   │   ├── database-agent.md
│   │   ├── backend-agent.md
│   │   └── frontend-agent.md
│   └── skills/
│       ├── auth-skill/
│       ├── database-skill/
│       ├── backend-core-skill/
│       └── frontend-builder-skill/
├── backend/                # FastAPI backend
│   ├── main.py
│   ├── config.py
│   ├── database.py
│   ├── models.py
│   ├── schemas.py
│   ├── security.py
│   ├── routers_auth.py
│   ├── routers_tasks.py
│   └── requirements.txt
└── frontend/               # Next.js frontend
    ├── app/
    │   ├── page.tsx
    │   ├── signup/
    │   ├── signin/
    │   └── dashboard/
    ├── components/
    ├── lib/
    └── package.json
```

## 🚀 Getting Started

### 1. Setup Database (Neon PostgreSQL)
1. Go to [Neon](https://neon.tech)
2. Create a new project
3. Copy the connection string
4. Update `backend/.env` with your DATABASE_URL

### 2. Setup Backend
```bash
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate
# Linux/Mac:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Update .env file with your database URL
# Run the server
uvicorn main:app --reload --host 0.0.0.0 --port 8000
```

Backend will be available at: `http://localhost:8000`
API Docs: `http://localhost:8000/docs`

### 3. Setup Frontend
```bash
cd frontend

# Install dependencies
npm install

# Update .env.local if needed
# Start development server
npm run dev
```

Frontend will be available at: `http://localhost:3000`

## 📝 API Endpoints

### Authentication
- `POST /api/auth/signup` - Create new account
- `POST /api/auth/signin` - Login

### Tasks
- `GET /api/tasks` - Get all tasks (authenticated)
- `POST /api/tasks` - Create new task
- `GET /api/tasks/{id}` - Get single task
- `PUT /api/tasks/{id}` - Update task
- `DELETE /api/tasks/{id}` - Delete task

## 🔐 Authentication
- JWT tokens for authentication
- Tokens stored in localStorage
- Token auto-refresh on expiry
- Protected routes redirect to signin

## 🛠️ Tech Stack

### Backend
- FastAPI - Web framework
- SQLAlchemy - ORM
- Pydantic - Data validation
- Passlib - Password hashing
- Python-Jose - JWT handling

### Frontend
- Next.js 14 (App Router)
- TypeScript
- Tailwind CSS
- Axios - HTTP client

### Database
- Neon Serverless PostgreSQL
- Automatic connection pooling
- SSL enabled by default

## 📌 Environment Variables

### Backend (.env)
```
DATABASE_URL=postgresql://...
SECRET_KEY=your-secret-key
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=10080
```

### Frontend (.env.local)
```
NEXT_PUBLIC_API_URL=http://localhost:8000
```

## 🧪 Testing
1. Create an account at `/signup`
2. Login at `/signin`
3. Create, update, delete tasks from dashboard
4. Logout and login again to verify persistence

## 📄 License
MIT
