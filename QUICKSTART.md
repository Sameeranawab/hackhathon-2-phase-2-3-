# 🚀 Quick Start Guide

## Step 1: Setup Neon Database
1. Go to https://neon.tech
2. Sign up/Login
3. Create a new project
4. Copy the **Connection String** (it looks like: `postgresql://user:password@ep-xxx.us-east-2.aws.neon.tech/neondb?sslmode=require`)

## Step 2: Configure Backend
1. Open `backend\.env` file
2. Replace the `DATABASE_URL` with your Neon connection string
3. Change `SECRET_KEY` to a random secure string

## Step 3: Start Backend
**Option A - Using script:**
```bash
start-backend.bat
```

**Option B - Manual:**
```bash
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
uvicorn main:app --reload
```

## Step 4: Start Frontend
Open a **NEW terminal** and run:

**Option A - Using script:**
```bash
start-frontend.bat
```

**Option B - Manual:**
```bash
cd frontend
npm install
npm run dev
```

## Step 5: Use the App
1. Open browser: http://localhost:3000
2. Click "Sign Up" to create account
3. You'll be redirected to dashboard
4. Start creating tasks!

## 🎉 Done!

### Default URLs:
- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs

---

## Troubleshooting

### Backend won't start:
- Make sure Python 3.12 is installed
- Check if `DATABASE_URL` is correct in `.env`
- Run: `pip install -r requirements.txt` manually

### Frontend won't start:
- Make sure Node.js is installed
- Run: `npm install` manually
- Check if port 3000 is available

### Can't connect to database:
- Verify Neon connection string
- Check internet connection
- Make sure SSL is enabled in connection string
