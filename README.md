# Church ERP Professional

## 🏛️ Complete Church Management System

A comprehensive church management system with member tracking, financial management, and advanced analytics.

## 🚀 Quick Start

### Installation
```cmd
# Run the simple installer
QUICK_INSTALL.bat
```

### Launch the Application
```cmd
# Start the application
RUN.bat
```

### Browser Access
Open: http://127.0.0.1:8000

## 🔑 Login
- **Username:** admin
- **Password:** Set during installation

## 📱 Features

### Core Management
- Member management and communication
- Department organization
- Event scheduling and attendance
- Volunteer management

### Financial Management
- Donation and tithe tracking
- Budget vs actual analysis
- Expense management
- Financial reporting

### Advanced Analytics
- KPI dashboards
- Trend analysis
- Cash flow projections
- Risk assessment

### API Integrations
- M-Pesa payment processing
- SMS notifications
- Email communications

## 📁 Important Files

- `QUICK_INSTALL.bat` - Simple installer
- `RUN.bat` - Application launcher
- `START.bat` - Quick launcher
- `manage.py` - Django management
- `requirements.txt` - Dependencies

## 🛠️ Manual Setup

If the installer fails:
```cmd
# Install dependencies
python -m pip install django==6.0.1 pillow reportlab openpyxl requests

# Setup database
python manage.py migrate

# Create admin user
python manage.py createsuperuser

# Start application
python manage.py runserver
```

## 📞 Support

For issues:
1. Check the error messages
2. Ensure Python 3.8+ is installed
3. Verify internet connection for installation
4. Try manual setup if installer fails

---

**Church ERP Professional** - Modern church management made simple.
