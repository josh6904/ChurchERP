@echo off
title Church ERP Professional

echo Starting Church ERP...
start http://127.0.0.1:8000
python manage.py runserver 127.0.0.1:8000
