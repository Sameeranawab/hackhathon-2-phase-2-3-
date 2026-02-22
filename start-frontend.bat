@echo off
echo ========================================
echo  Starting Todo App Frontend
echo ========================================
echo.

cd /d "%~dp0frontend"

echo Checking node_modules...
if not exist "node_modules" (
    echo Installing dependencies...
    call npm install
)

echo.
echo Starting Next.js development server...
echo Frontend will be available at: http://localhost:3000
echo.

call npm run dev
