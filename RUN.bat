@echo off
title Church ERP Professional
color 0B

echo.
echo  ========================================
echo        Church ERP Professional
echo  ========================================
echo.
echo Starting Church ERP...
echo Opening browser...
start http://127.0.0.1:8000
echo.
echo Server starting at http://127.0.0.1:8000
echo Press Ctrl+C to stop the server
echo.
python manage.py runserver 127.0.0.1:8000
