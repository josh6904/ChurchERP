@echo off
title Church ERP Installer
color 0B

echo Church ERP Professional Installer
echo ================================

echo.
echo Step 1: Checking Python...
python --version
if errorlevel 1 (
    echo Python not found. Please install Python from python.org
    echo Then run this installer again.
    pause
    exit
)

echo.
echo Step 2: Installing dependencies...
python -m pip install django==6.0.1 pillow reportlab openpyxl
python -m pip install requests django-filter django-crispy-forms crispy-bootstrap5

echo.
echo Step 3: Setting up database...
python manage.py migrate

echo.
echo Step 4: Creating admin account...
echo from django.contrib.auth.models import User; User.objects.create_superuser('admin', 'admin@churcherp.com', 'admin123') if not User.objects.filter(username='admin').exists() else None | python manage.py shell

echo.
echo Step 5: Creating launcher...
echo @echo off > start.bat
echo title Church ERP >> start.bat
echo echo Starting Church ERP... >> start.bat
echo start http://127.0.0.1:8000 >> start.bat
echo python manage.py runserver 127.0.0.1:8000 >> start.bat

echo.
echo ================================
echo Installation Complete!
echo ================================
echo.
echo To start Church ERP:
echo - Double-click start.bat
echo - Or run: python manage.py runserver
echo.
echo Login: admin / admin123
echo.

set /p choice="Start Church ERP now? (Y/N): "
if /i "%choice%"=="Y" (
    start http://127.0.0.1:8000
    python manage.py runserver 127.0.0.1:8000
) else (
    echo You can start it anytime with start.bat
    pause
)
