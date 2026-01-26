# Church ERP API Integration Guide

## 🚀 **Complete API Integration System**

This guide covers all API integrations including Daraja M-Pesa, SMS, Email, Payment Gateways, and more.

---

## 📋 **Table of Contents**

1. [Overview](#overview)
2. [Quick Start](#quick-start)
3. [API Services](#api-services)
4. [Configuration](#configuration)
5. [Endpoints](#endpoints)
6. [Authentication](#authentication)
7. [Rate Limiting](#rate-limiting)
8. [Monitoring](#monitoring)
9. [Troubleshooting](#troubleshooting)

---

## 🎯 **Overview**

### ✅ **What's Included**
- **Daraja M-Pesa API** - Mobile money payments
- **SMS Services** - Bulk SMS and notifications
- **Email Services** - Transactional emails
- **Payment Gateways** - Stripe, PayPal integration
- **WhatsApp Business** - Messaging platform
- **Google Services** - Drive, Sheets, Calendar
- **Push Notifications** - Mobile app notifications
- **Analytics & Reporting** - Data insights
- **Health Monitoring** - System health checks
- **Performance Tracking** - API performance metrics

### ✅ **Key Features**
- **Optimized Performance** - Fast, efficient API calls
- **Error Handling** - Graceful degradation
- **Rate Limiting** - Prevent API abuse
- **Caching** - Improve response times
- **Logging** - Comprehensive request/response logging
- **Security** - API key authentication
- **Monitoring** - Real-time health checks
- **Documentation** - Auto-generated API docs

---

## 🚀 **Quick Start**

### ✅ **1. Install Dependencies**
```bash
pip install -r requirements_api.txt
```

### ✅ **2. Configure Environment Variables**
Create `.env` file:
```bash
# Daraja M-Pesa Configuration
DARAJA_CONSUMER_KEY=your_consumer_key
DARAJA_CONSUMER_SECRET=your_consumer_secret
DARAJA_PASSKEY=your_passkey
BUSINESS_SHORT_CODE=174379
DARAJA_CALLBACK_URL=http://127.0.0.1:8000/api/daraja/callback

# SMS Configuration
SMS_API_KEY=your_sms_api_key
SMS_USERNAME=your_sms_username
SMS_SENDER_ID=ChurchERP

# Email Configuration
EMAIL_API_KEY=your_email_api_key
FROM_EMAIL=noreply@churcherp.com

# Payment Gateway Configuration
STRIPE_API_KEY=your_stripe_api_key
PAYMENT_RETURN_URL=http://127.0.0.1:8000/payment/success
PAYMENT_CANCEL_URL=http://127.0.0.1:8000/payment/cancel

# Security
API_KEYS=your_api_key_1,your_api_key_2
DJANGO_ENV=development
```

### ✅ **3. Update Django Settings**
Add to `core/settings.py`:
```python
# API Configuration
INSTALLED_APPS += [
    'rest_framework',
    'corsheaders',
    'management',
]

# API Middleware
MIDDLEWARE += [
    'management.api_middleware.APIVersioningMiddleware',
    'management.api_middleware.APISecurityMiddleware',
    'management.api_middleware.APIRateLimitMiddleware',
    'management.api_middleware.APILoggingMiddleware',
    'management.api_middleware.APIPerformanceMiddleware',
    'management.api_middleware.APICachingMiddleware',
    'management.api_middleware.APIErrorHandlingMiddleware',
    'management.api_middleware.APIHealthCheckMiddleware',
]

# API URLs
urlpatterns += [
    path('api/v1/', include('management.api_urls')),
]

# API Settings
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': [
        'rest_framework.authentication.SessionAuthentication',
        'rest_framework.authentication.TokenAuthentication',
    ],
    'DEFAULT_PERMISSION_CLASSES': [
        'rest_framework.permissions.IsAuthenticated',
    ],
    'DEFAULT_PAGINATION_CLASS': 'rest_framework.pagination.PageNumberPagination',
    'PAGE_SIZE': 20,
    'DEFAULT_RENDERER_CLASSES': [
        'rest_framework.renderers.JSONRenderer',
    ],
}

# CORS Settings
CORS_ALLOWED_ORIGINS = [
    "http://127.0.0.1:8000",
    "http://localhost:8000",
]

# Cache Settings
CACHES = {
    'default': {
        'BACKEND': 'django.core.cache.backends.locmem.LocMemCache',
        'LOCATION': 'unique-snowflake',
    }
}
```

### ✅ **4. Run Migrations**
```bash
python manage.py makemigrations
python manage.py migrate
```

### ✅ **5. Start the Server**
```bash
python manage.py runserver
```

---

## 🔧 **API Services**

### ✅ **Daraja M-Pesa Integration**

#### **Features**
- **STK Push** - Mobile money payments
- **Payment Status** - Real-time status checking
- **Callback Handling** - Payment confirmation
- **Error Handling** - Graceful failure management

#### **Usage Example**
```python
from management.api_services import api_manager

# Initiate payment
result = api_manager.send_payment_request(
    member_id=1,
    amount=1000,
    description="Tithe Payment"
)

if result['success']:
    print(f"Payment initiated: {result['checkout_request_id']}")
else:
    print(f"Payment failed: {result['error']}")
```

#### **API Endpoint**
```bash
POST /api/v1/payments/initiate
{
    "member_id": 1,
    "amount": 1000,
    "description": "Tithe Payment"
}
```

#### **Response**
```json
{
    "success": true,
    "message": "Payment request initiated",
    "data": {
        "checkout_request_id": "ws_CO_123456789",
        "merchant_request_id": "123456789",
        "response_code": "0",
        "response_description": "Success. Request accepted for processing"
    }
}
```

---

### ✅ **SMS Services Integration**

#### **Supported Providers**
- **Twilio** - Global SMS provider
- **Africa's Talking** - African SMS provider
- **Generic HTTP** - Custom SMS APIs

#### **Usage Example**
```python
# Send single SMS
result = api_manager.services['sms'].send_sms(
    phone_number="+254712345678",
    message="Your payment of KSH 1000 has been received. Thank you!"
)

# Send bulk SMS
result = api_manager.send_reminder_sms(
    member_ids=[1, 2, 3],
    message_type="tithes"
)
```

#### **API Endpoint**
```bash
POST /api/v1/notifications/sms
{
    "phone_number": "+254712345678",
    "message": "Your payment has been received. Thank you!"
}
```

---

### ✅ **Email Services Integration**

#### **Supported Providers**
- **SendGrid** - Email delivery service
- **Mailgun** - Email API service
- **Django Email** - Built-in email

#### **Usage Example**
```python
# Send email
result = api_manager.services['email'].send_email(
    to_email="member@example.com",
    subject="Payment Confirmation",
    message="Dear Member, your payment has been received.",
    html_message="<p>Dear Member, <strong>your payment</strong> has been received.</p>"
)
```

#### **API Endpoint**
```bash
POST /api/v1/notifications/email
{
    "to_email": "member@example.com",
    "subject": "Payment Confirmation",
    "message": "Dear Member, your payment has been received.",
    "html_message": "<p>Dear Member, <strong>your payment</strong> has been received.</p>"
}
```

---

### ✅ **Payment Gateway Integration**

#### **Supported Providers**
- **Stripe** - Global payment processor
- **PayPal** - Online payment service
- **Generic** - Custom payment APIs

#### **Usage Example**
```python
# Create payment link
result = api_manager.services['payment'].create_payment_link(
    amount=1000,
    description="Church Donation",
    currency="KES"
)
```

#### **API Endpoint**
```bash
POST /api/v1/payments/create_link
{
    "amount": 1000,
    "description": "Church Donation",
    "currency": "KES"
}
```

---

## 📊 **API Endpoints**

### ✅ **Members API**
```bash
GET    /api/v1/members/           # List members (paginated)
GET    /api/v1/members/{id}/      # Get single member
POST   /api/v1/members/           # Create member
PUT    /api/v1/members/{id}/      # Update member
DELETE /api/v1/members/{id}/      # Delete member
```

### ✅ **Transactions API**
```bash
GET    /api/v1/transactions/      # List transactions
GET    /api/v1/transactions/{id}/ # Get single transaction
POST   /api/v1/transactions/      # Create transaction
PUT    /api/v1/transactions/{id}/ # Update transaction
DELETE /api/v1/transactions/{id}/ # Delete transaction
```

### ✅ **Dashboard API**
```bash
GET    /api/v1/dashboard/         # Dashboard statistics
```

### ✅ **Payments API**
```bash
POST   /api/v1/payments/initiate  # Initiate payment
POST   /api/v1/payments/check_status  # Check payment status
POST   /api/v1/payments/create_link  # Create payment link
```

### ✅ **Notifications API**
```bash
POST   /api/v1/notifications/sms      # Send SMS
POST   /api/v1/notifications/email    # Send email
POST   /api/v1/notifications/bulk_sms  # Send bulk SMS
```

### ✅ **Reports API**
```bash
GET    /api/v1/reports/financial    # Financial reports
GET    /api/v1/reports/members      # Member reports
GET    /api/v1/reports/attendance   # Attendance reports
GET    /api/v1/reports/summary      # Summary reports
```

### ✅ **System API**
```bash
GET    /api/v1/health/             # Health check
GET    /api/v1/metrics/            # System metrics
```

---

## 🔐 **Authentication**

### ✅ **Methods Available**
1. **Session Authentication** - For web interface
2. **Token Authentication** - For mobile apps
3. **API Key Authentication** - For external services

### ✅ **API Key Usage**
```bash
# Add API key to headers
X-API-Key: your_api_key_here
```

### ✅ **Token Authentication**
```bash
# Get token
POST /api/v1/auth/token
{
    "username": "admin",
    "password": "admin123"
}

# Use token
Authorization: Token your_token_here
```

---

## ⚡ **Rate Limiting**

### ✅ **Default Limits**
- **60 requests per minute**
- **1,000 requests per hour**
- **10,000 requests per day**

### ✅ **Custom Limits**
```python
# In API configuration
RATE_LIMIT_CONFIG = {
    'daraja': {
        'requests_per_minute': 60,
        'requests_per_hour': 1000,
        'requests_per_day': 10000
    },
    'sms': {
        'requests_per_minute': 30,
        'requests_per_hour': 500,
        'requests_per_day': 5000
    }
}
```

### ✅ **Rate Limit Response**
```json
{
    "success": false,
    "message": "Rate limit exceeded",
    "error": "Too many requests",
    "retry_after": 60
}
```

---

## 📈 **Monitoring**

### ✅ **Health Check**
```bash
GET /api/v1/health/
```

#### **Response**
```json
{
    "success": true,
    "message": "API is healthy",
    "data": {
        "status": "healthy",
        "database": "connected",
        "services": {
            "daraja": "connected",
            "sms": "connected",
            "email": "connected"
        },
        "system": {
            "cpu_usage": 15.2,
            "memory_usage": 45.8,
            "disk_usage": 32.1
        },
        "timestamp": "2024-01-26T18:00:00Z"
    }
}
```

### ✅ **Metrics**
```bash
GET /api/v1/metrics/
```

#### **Response**
```json
{
    "success": true,
    "data": {
        "database": {
            "member_count": 150,
            "transaction_count": 1250,
            "department_count": 8
        },
        "services": {
            "daraja": {
                "configured": true,
                "base_url": "https://sandbox.safaricom.co.ke",
                "timeout": 30,
                "retry_count": 3
            }
        },
        "requests": {
            "total_requests": 1000,
            "successful_requests": 950,
            "failed_requests": 50,
            "average_response_time": 150
        }
    }
}
```

---

## 🚨 **Troubleshooting**

### ✅ **Common Issues**

#### **1. Daraja API Connection Failed**
```bash
# Check configuration
python manage.py shell
>>> from management.api_services import api_manager
>>> api_manager.services['daraja'].get_access_token()
```

**Solutions:**
- Verify consumer key and secret
- Check if sandbox/production URL is correct
- Ensure callback URL is accessible

#### **2. SMS Not Sending**
```bash
# Check SMS service
python manage.py shell
>>> from management.api_services import api_manager
>>> api_manager.services['sms'].send_sms("+254712345678", "Test message")
```

**Solutions:**
- Verify API key and username
- Check phone number format
- Ensure sufficient balance

#### **3. Email Not Sending**
```bash
# Check email service
python manage.py shell
>>> from management.api_services import api_manager
>>> api_manager.services['email'].send_email("test@example.com", "Test", "Test message")
```

**Solutions:**
- Verify API key
- Check from email configuration
- Ensure email is not in spam folder

#### **4. Rate Limit Exceeded**
```bash
# Check rate limits
python manage.py shell
>>> from management.models import APIConfiguration
>>> APIConfiguration.objects.filter(service='daraja').first().is_rate_limited()
```

**Solutions:**
- Wait for rate limit to reset
- Implement exponential backoff
- Use batch requests

---

## 📋 **Performance Optimization**

### ✅ **Caching**
- **API responses cached** for 5 minutes
- **Database queries optimized** with indexes
- **Connection pooling** for database

### ✅ **Async Processing**
- **Background tasks** for SMS/Email sending
- **Queue system** for payment processing
- **Non-blocking operations** for better performance

### ✅ **Monitoring**
- **Response time tracking** for all endpoints
- **Error rate monitoring** with alerts
- **Resource usage tracking** (CPU, memory, disk)

---

## 📚 **Documentation**

### ✅ **API Documentation**
- **Swagger UI**: `/api/v1/docs/`
- **ReDoc**: `/api/v1/redoc/`
- **OpenAPI Spec**: `/api/v1/openapi.json`

### ✅ **Interactive Testing**
- **Swagger UI** for testing endpoints
- **Postman collection** available
- **cURL examples** in documentation

---

## 🔧 **Configuration Examples**

### ✅ **Daraja Configuration**
```python
DARAJA_CONFIG = {
    'enabled': True,
    'consumer_key': 'your_consumer_key',
    'consumer_secret': 'your_consumer_secret',
    'passkey': 'your_passkey',
    'business_short_code': '174379',
    'callback_url': 'http://127.0.0.1:8000/api/daraja/callback',
    'base_url': 'https://sandbox.safaricom.co.ke',
    'timeout': 30,
    'retry_count': 3
}
```

### ✅ **SMS Configuration**
```python
SMS_CONFIG = {
    'enabled': True,
    'provider': 'africastalking',
    'api_key': 'your_api_key',
    'username': 'your_username',
    'sender_id': 'ChurchERP',
    'base_url': 'https://api.africastalking.com/version1',
    'timeout': 30,
    'retry_count': 3
}
```

### ✅ **Email Configuration**
```python
EMAIL_CONFIG = {
    'enabled': True,
    'provider': 'sendgrid',
    'api_key': 'your_api_key',
    'from_email': 'noreply@churcherp.com',
    'timeout': 30,
    'retry_count': 3
}
```

---

## 🎯 **Best Practices**

### ✅ **Security**
- **Use HTTPS** in production
- **Validate all inputs**
- **Implement rate limiting**
- **Monitor for abuse**
- **Keep API keys secret**

### ✅ **Performance**
- **Cache frequently accessed data**
- **Use connection pooling**
- **Implement pagination**
- **Optimize database queries**
- **Monitor response times**

### ✅ **Reliability**
- **Implement retry logic**
- **Handle failures gracefully**
- **Log all errors**
- **Monitor service health**
- **Implement circuit breakers**

---

## 🚀 **Deployment**

### ✅ **Production Setup**
```bash
# Install production dependencies
pip install -r requirements_api.txt

# Collect static files
python manage.py collectstatic

# Run migrations
python manage.py migrate

# Create superuser
python manage.py createsuperuser

# Start with gunicorn
gunicorn core.wsgi:application --bind 0.0.0.0:8000
```

### ✅ **Environment Variables**
```bash
export DJANGO_ENV=production
export SECRET_KEY=your_secret_key
export DEBUG=False
```

---

## 📞 **Support**

### ✅ **Getting Help**
1. **Check logs**: `logs/api.log`
2. **Health check**: `/api/v1/health/`
3. **Metrics**: `/api/v1/metrics/`
4. **Documentation**: `/api/v1/docs/`

### ✅ **Common Error Codes**
- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `429` - Rate Limited
- `500` - Internal Server Error

---

## 🎉 **Summary**

**The Church ERP API integration system provides:**

✅ **Complete API Framework** - RESTful endpoints for all features  
✅ **Multiple Service Integrations** - Daraja, SMS, Email, Payment Gateways  
✅ **Performance Optimized** - Fast, efficient, and scalable  
✅ **Security Focused** - Authentication, rate limiting, monitoring  
✅ **Production Ready** - Comprehensive logging, health checks, metrics  
✅ **Easy to Use** - Simple configuration, clear documentation  
✅ **Extensible** - Easy to add new services and endpoints  

**All APIs are optimized for performance without breaking the app, with comprehensive error handling and monitoring to ensure reliability.** 🚀
