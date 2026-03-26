<aside class="main-sidebar bg-white shadow-sm h-100 position-fixed overflow-y-auto" style="width: 260px; z-index: 1040; transition: transform 0.3s ease-in-out;">
    <div class="px-4 py-4 d-flex align-items-center">
        <a href="/" class="d-flex align-items-center text-decoration-none">
            <div class="bg-primary rounded-3 p-2 me-3 shadow-sm">
                <i class="fas fa-rocket text-white"></i>
            </div>
            <span class="fs-5 fw-bold text-dark letter-spacing-tight">{{ config('app.name') }}</span>
        </a>
    </div>

    <div class="px-3 mt-2">
        <small class="text-uppercase text-muted fw-bold px-3 mb-2 d-block" style="font-size: 0.65rem; letter-spacing: 0.05rem;">Navigation</small>
        <ul class="nav flex-column gap-1">
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center {{ request()->is('/') ? 'active bg-primary text-white shadow-sm' : 'text-muted' }}" href="/">
                    <i class="fas fa-th-large me-3" style="width: 1.2rem;"></i> Dashboard
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center {{ request()->routeIs('courses.*') ? 'active bg-primary text-white shadow-sm' : 'text-muted' }}" href="{{ route('courses.index') }}">
                    <i class="fas fa-book-open me-3" style="width: 1.2rem;"></i> Courses
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center text-muted" href="/lessons">
                    <i class="fas fa-graduation-cap me-3" style="width: 1.2rem;"></i> Lessons
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center text-muted" href="/students">
                    <i class="fas fa-users me-3" style="width: 1.2rem;"></i> Students
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center text-muted" href="/settings">
                    <i class="fas fa-cog me-3" style="width: 1.2rem;"></i> Settings
                </a>
            </li>
        </ul>

        <small class="text-uppercase text-muted fw-bold px-3 mt-4 mb-2 d-block" style="font-size: 0.65rem; letter-spacing: 0.05rem;">Administrative</small>
        <ul class="nav flex-column gap-1">
            <li class="nav-item">
                <a class="nav-link rounded-3 px-3 py-2 d-flex align-items-center text-muted" href="/admin">
                    <i class="fas fa-shield-alt me-3 text-warning" style="width: 1.2rem;"></i> Admin Panel
                </a>
            </li>
        </ul>
    </div>

    <div class="mt-auto px-4 py-4 mt-5">
        <div class="bg-light rounded-4 p-4 border border-white shadow-sm">
            <div class="fw-bold small mb-2 text-dark">LMS Documentation</div>
            <p class="text-muted mb-3" style="font-size: 0.75rem;">Learn how to manage your courses & users efficiently.</p>
            <a href="#" class="btn btn-white btn-sm w-100 rounded-3 shadow-sm text-dark fw-bold border-0">Learn More</a>
        </div>
    </div>
</aside>
