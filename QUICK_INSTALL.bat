@echo off
title Church ERP Quick Install
echo Installing Church ERP...

echo Step 1: Installing packages...
python -m pip install django pillow reportlab openpyxl requests

echo Step 2: Setting up database...
python manage.py migrate

echo Step 3: Creating admin user...
python manage.py createsuperuser --username admin --noinput

echo Step 4: Creating starter...
echo start http://127.0.0.1:8000 > RUN.bat
echo python manage.py runserver >> RUN.bat

echo Done! Run RUN.bat to start Church ERP
echo Login: admin (password will be set during setup)
pause
