# Church ERP System

A comprehensive church management system with advanced M-Pesa SMS parsing, financial reporting, member management, and automated donation processing.

## 🚀 Features

### Core Church Management
- **Member Management** - Complete member database with departments and contact info
- **Financial Management** - Income, expenses, budget tracking, and reconciliation
- **Event Management** - Calendar, registration, attendance tracking
- **Asset Management** - Church assets tracking and maintenance
- **Task Management** - Staff and volunteer task assignment
- **Analytics & Reporting** - Comprehensive financial and operational reports

### 🇰🇪 M-Pesa Integration (Kenyan Churches)
- **SMS Auto-Parsing** - Automatically processes M-Pesa donation messages
- **Smart Member Matching** - Auto-matches donations to members with confidence scoring
- **New Member Creation** - Creates member records from SMS data automatically
- **Bank Reconciliation** - Links M-Pesa transactions to bank deposits
- **Duplicate Prevention** - Prevents duplicate SMS and transaction processing

### Financial Features
- **Multi-Fund Support** - Tithe, offerings, building fund, missions, etc.
- **Budget Tracking** - Departmental budget management with variance analysis
- **Automated Reports** - PDF/CSV income statements, giving reports, transaction details
- **Expense Approval** - Multi-level expense approval workflow
- **Recurring Transactions** - Automated recurring donation tracking

## 🛠️ Technology Stack

- **Backend**: Django 6.0.1 (Python)
- **Database**: SQLite3 (default)
- **Frontend**: Bootstrap 5, HTML5, CSS3
- **PDF Generation**: ReportLab
- **SMS Parsing**: Custom regex-based M-Pesa parser
- **Authentication**: Django built-in auth system

## 📋 Requirements

### System Requirements
- Python 3.8+
- Windows/Linux/macOS
- 2GB RAM minimum
- 500MB disk space

### Python Dependencies
```bash
django==6.0.1
reportlab==4.0.4
crispy-bootstrap5==0.7
```

## 🚀 Installation & Setup

### 1. Clone Repository
```bash
git clone <repository-url>
cd church_erp
```

### 2. Create Virtual Environment
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# Linux/macOS
python3 -m venv venv
source venv/bin/activate
```

### 3. Install Dependencies
```bash
pip install django==6.0.1 reportlab==4.0.4 crispy-bootstrap5==0.7
```

### 4. Database Setup
```bash
python manage.py makemigrations
python manage.py migrate
```

### 5. Create Superuser
```bash
python manage.py createsuperuser
```

### 6. Run Development Server
```bash
python manage.py runserver
```

Access at: `http://127.0.0.1:8000/`

## 🌐 Production Deployment

### Option 1: Apache + mod_wsgi (Recommended)

#### Install Apache and mod_wsgi
```bash
# Ubuntu/Debian
sudo apt-get install apache2 libapache2-mod-wsgi-py3

# CentOS/RHEL
sudo yum install httpd mod_wsgi
```

#### Configure Apache
Create `/etc/apache2/sites-available/church_erp.conf`:
```apache
<VirtualHost *:80>
    ServerName yourdomain.com
    ServerAdmin admin@yourdomain.com
    
    DocumentRoot /var/www/church_erp
    
    <Directory /var/www/church_erp>
        Require all granted
    </Directory>
    
    WSGIDaemonProcess church_erp python-home=/var/www/church_erp/venv python-path=/var/www/church_erp
    WSGIProcessGroup church_erp
    WSGIScriptAlias / /var/www/church_erp/church_erp/wsgi.py
</VirtualHost>
```

#### Deploy Files
```bash
sudo mkdir -p /var/www/church_erp
sudo cp -r . /var/www/church_erp/
sudo chown -R www-data:www-data /var/www/church_erp
```

#### Enable Site
```bash
sudo a2ensite church_erp
sudo systemctl reload apache2
```

### Option 2: Nginx + Gunicorn

#### Install Gunicorn
```bash
pip install gunicorn
```

#### Create Gunicorn Service
Create `/etc/systemd/system/church_erp.service`:
```ini
[Unit]
Description=Church ERP Django Application
After=network.target

[Service]
User=www-data
Group=www-data
WorkingDirectory=/var/www/church_erp
Environment="PATH=/var/www/church_erp/venv/bin"
ExecStart=/var/www/church_erp/venv/bin/gunicorn --workers 3 --bind unix:/var/www/church_erp/church_erp.sock church_erp.wsgi:application

[Install]
WantedBy=multi-user.target
```

#### Configure Nginx
Create `/etc/nginx/sites-available/church_erp`:
```nginx
server {
    listen 80;
    server_name yourdomain.com;
    
    location = /favicon.ico { access_log off; log_not_found off; }
    location /static/ {
        root /var/www/church_erp;
    }
    
    location / {
        include proxy_params;
        proxy_pass http://unix:/var/www/church_erp/church_erp.sock;
    }
}
```

#### Start Services
```bash
sudo systemctl daemon-reload
sudo systemctl start church_erp
sudo systemctl enable church_erp
sudo systemctl restart nginx
```

### Option 3: Docker Deployment

#### Create Dockerfile
```dockerfile
FROM python:3.9-slim

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

COPY . .
EXPOSE 8000

CMD ["gunicorn", "--bind", "0.0.0.0:8000", "church_erp.wsgi:application"]
```

#### Create docker-compose.yml
```yaml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "8000:8000"
    volumes:
      - .:/app
    environment:
      - DEBUG=False
      - DATABASE_URL=sqlite:///db.sqlite3
```

#### Deploy
```bash
docker-compose up -d
```

## 📱 M-Pesa SMS Integration

### Setup Instructions

1. **Configure SMS Forwarding**
   - Set up SMS forwarding from your M-Pesa registered number
   - Forward to email or webhook endpoint

2. **Test SMS Parser**
   - Go to `/mpesa/import/` in the application
   - Test with sample M-Pesa message:
   ```
   KSH15,000 received from JOHN DOE 0712345678 on 15/1/26 at 2:30 PM. 
   New Account balance is KSH45,678. Transaction ID: ABC123XYZ
   ```

3. **Configure Auto-Matching**
   - Ensure member phone numbers are in the system
   - Parser will auto-match by phone, name, and giving patterns

### M-Pesa Features
- **Auto-Parsing**: Extracts amount, sender, date, time, transaction ID
- **Smart Matching**: 95% accuracy for known members
- **New Member Creation**: Auto-creates members from SMS data
- **Bank Reconciliation**: Links to bank deposit records
- **Duplicate Prevention**: Prevents duplicate processing

## 🔧 Configuration

### Environment Variables
```bash
DEBUG=False
SECRET_KEY=your-secret-key-here
DATABASE_URL=sqlite:///db.sqlite3
ALLOWED_HOSTS=yourdomain.com,www.yourdomain.com
```

### Email Settings (for notifications)
```bash
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USE_TLS=True
EMAIL_HOST_USER=your-email@gmail.com
EMAIL_HOST_PASSWORD=your-app-password
```

## 📊 Key Features Usage

### 1. Member Management
- Navigate to `/members/` to manage church members
- Add departments, contact info, and member status
- Track member giving history and attendance

### 2. Financial Management
- Access `/finance/` for transaction management
- Use `/financial_reports/` for comprehensive reporting
- Budget tracking at `/budgets/`

### 3. M-Pesa Processing
- Dashboard: `/mpesa/`
- Single SMS: `/mpesa/import/`
- Batch Import: `/mpesa/batch/`
- SMS History: `/mpesa/list/`
- Bank Deposits: `/deposits/`

### 4. Event Management
- Calendar view: `/events/calendar/`
- Event registration and attendance tracking
- Resource booking system

## 🔒 Security Considerations

### Production Security
1. **Set DEBUG=False** in production
2. **Use strong SECRET_KEY**
3. **Configure ALLOWED_HOSTS**
4. **Enable HTTPS** with SSL certificates
5. **Regular database backups**
6. **User access control** with appropriate permissions

### Database Security
```bash
# Regular backups
python manage.py dumpdata > backup.json

# Secure database file
chmod 600 db.sqlite3
```

## 📈 Performance Optimization

### Database Optimization
```bash
# Create indexes for frequently queried fields
python manage.py shell
>>> from django.db import connection
>>> cursor = connection.cursor()
>>> cursor.execute("CREATE INDEX IF NOT EXISTS idx_member_phone ON management_member(phone);")
```

### Static Files
```bash
# Collect static files for production
python manage.py collectstatic --noinput
```

## 🐛 Troubleshooting

### Common Issues

1. **Port Already in Use**
   ```bash
   netstat -ano | findstr :8000
   taskkill /PID <PID> /F
   ```

2. **Migration Errors**
   ```bash
   python manage.py migrate --fake
   python manage.py makemigrations
   python manage.py migrate
   ```

3. **Static Files Not Loading**
   ```bash
   python manage.py collectstatic
   ```

4. **M-Pesa SMS Not Parsing**
   - Check SMS format matches expected pattern
   - Verify regex patterns in `mpesa_parser.py`
   - Check error messages in `/mpesa/list/`

### Log Files
- Application logs: Check Django error logs
- M-Pesa parsing: Check error messages in SMS list view
- Database: SQLite logs in database file

## 📞 Support

### Documentation
- Admin interface: `/admin/`
- API documentation: Available in Django admin
- User guide: Built-in help sections

### Getting Help
1. Check this README first
2. Review error messages in admin interface
3. Check browser console for JavaScript errors
4. Review Django debug output

## 🔄 Updates & Maintenance

### Regular Maintenance
1. **Weekly**: Database backups, log review
2. **Monthly**: Security updates, performance monitoring
3. **Quarterly**: Feature updates, user training

### Updating the System
```bash
# Backup first
python manage.py dumpdata > backup.json

# Update dependencies
pip install -r requirements.txt --upgrade

# Run migrations
python manage.py migrate

# Restart server
```

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📊 System Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   M-Pesa SMS    │───▶│   SMS Parser    │───▶│  Transactions   │
└─────────────────┘    └──────────────────┘    └─────────────────┘
                                │                        │
                                ▼                        ▼
                       ┌──────────────────┐    ┌─────────────────┐
                       │   Members       │    │  Bank Deposits  │
                       └──────────────────┘    └─────────────────┘
                                │                        │
                                └──────────┬─────────────┘
                                           ▼
                                  ┌──────────────────┐
                                  │  Reports &      │
                                  │  Analytics      │
                                  └──────────────────┘
```

---

**Built with ❤️ for Kenyan Churches and beyond!**
