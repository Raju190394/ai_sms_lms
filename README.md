# AI Learning Management System (LMS)

A full-stack, industry-level LMS built with Laravel (API) and Vue.js (SPA).

## Tech Stack:
- **Backend**: Laravel 12+, MySQL, Laravel Sanctum, Spatie Permission
- **Frontend**: Vue.js 3+, Pinia, Vue Router, Tailwind CSS, Lucide Icons, Chart.js

## Features:
- **RBAC**: Admin, Instructor, Student roles
- **Course Management**: CRUD for courses and lessons
- **Enrollment**: Student enrollment and progress tracking
- **Premium UI**: Modern, mobile-first design with dark/light modes
- **Payment Stubs**: Ready for Stripe/Razorpay integration

## Installation:

### Prerequisites:
- PHP 8.2+
- Composer
- Node.js & NPM
- MySQL

### Backend Setup:
1. Clone the repository and navigate to the directory.
2. Install PHP dependencies:
   ```bash
   composer install
   ```
3. Copy `.env.example` to `.env` and configure your database:
   ```bash
   cp .env.example .env
   # Update DB_DATABASE, DB_USERNAME, DB_PASSWORD
   ```
4. Generate application key:
   ```bash
   php artisan key:generate
   ```
5. Run migrations and seed the database:
   ```bash
   php artisan migrate --seed
   ```
6. Start the Laravel dev server:
   ```bash
   php artisan serve
   ```

### Frontend Setup:
1. Navigate to the `frontend` directory:
   ```bash
   cd frontend
   ```
2. Install NPM dependencies:
   ```bash
   npm install
   ```
3. Start the Vite dev server:
   ```bash
   npm run dev
   ```

## Default Users (Password: `password`):
- **Admin**: `admin@lms.com`
- **Instructor**: `instructor@lms.com`
- **Student**: `student@lms.com`

## Folder Structure:
- `app/Services`: Business logic layer
- `app/Repositories`: Data access layer
- `app/Http/Controllers/Api/v1`: API versioning
- `frontend/src/layouts`: Premium layout components
- `frontend/src/views`: Modern SPA views

## Security:
- Sanctum for token-based authentication
- RBAC with Spatie Permission
- Modern frontend guards with Vue Router
