# nyaya_lite

A new Flutter project.

## Getting Started

  🏗 Architecture & Tech Stack
Mobile (Flutter)

Architecture: MVC pattern utilizing GetX for reactive state management and dependency injection.
Security:

JWT-based session management with secure token storage.
"Mandatory Guard" UI pattern: Upload actions are cryptographically blocked until the user accepts the legal declaration checkbox.


Features:

JWT-based authentication with login screen
Case-centric task dashboard with status and priority indicators
Evidence capture module (Camera/Gallery integration)
Legal declaration enforcement before document upload


lib/
  ├── controllers/   (Logic & State)
  ├── models/        (Data Structure)
  ├── views/         (UI Screens)
  ├── services/      (API Calls)
  └── main.dart

  
🚀 Setup & Installation
Prerequisites

Node.js v18+
Flutter SDK v3.x+
MySQL 8.0

1. Database Setup
Import the provided nyaya_lite.sql file into your MySQL instance:
bashmysql -u root -p < nyaya_lite.sql
2. Backend Setup
bashcd backend
npm install
cp .env.example .env
# Edit .env with your database credentials
npm run dev
3. Mobile Setup
bashcd mobile
flutter pub get
# Update API base URL in lib/config/api_config.dart
flutter run
```

---

## 📊 Database Schema Highlights

**Key Tables:**
* `firms` - Root entity, data custodian
* `users` - Role-based (Junior/Senior), belongs to firm
* `cases` - Central entity, all data links here
* `tasks` - Assigned to cases, visible per role
* `documents` - Evidence vault, requires case binding
* `audit_logs` - Immutable compliance trail

**Foreign Key Cascade:**
Firm → User → Case → Task → Document
                   ↓
               Audit_Log
