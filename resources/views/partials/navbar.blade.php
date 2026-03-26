<nav class="main-navbar d-flex align-items-center justify-content-between px-4">
    <div class="d-flex align-items-center gap-3">
        <button id="sidebar-toggle" class="btn btn-light rounded-circle border-0 d-md-none bg-alice-blue text-primary shadow-sm">
            <i class="fas fa-bars"></i>
        </button>
        <span class="fs-4 fw-bold text-dark d-none d-lg-block">@yield('page-title', 'Dashboard Overview')</span>
    </div>

    <div class="d-flex align-items-center gap-4">
        <!-- Search Bar -->
        <div class="search-bar d-none d-md-flex align-items-center bg-light rounded-pill px-3 py-2 shadow-sm border" style="width: 300px;">
            <i class="fas fa-search text-muted me-2"></i>
            <input type="text" class="form-control border-0 bg-transparent shadow-none small" placeholder="Search data points...">
        </div>

        <div class="d-flex align-items-center gap-3">
            <button class="btn btn-light rounded-circle border-0 position-relative shadow-sm bg-white">
                <i class="far fa-bell text-muted"></i>
                <span class="position-absolute top-0 start-100 translate-middle p-1 bg-danger border border-light rounded-circle"></span>
            </button>

            <!-- Profile Dropdown -->
            <div class="dropdown">
                <div class="d-flex align-items-center cursor-pointer gap-2" data-bs-toggle="dropdown">
                    @auth
                        <div class="text-end d-none d-md-block">
                            <div class="fw-bold small lh-1 text-dark">{{ Auth::user()->name }}</div>
                            <div class="text-muted small" style="font-size: 0.65rem;">{{ Auth::user()->email }}</div>
                        </div>
                        @php
                            $avatarUrl = Auth::user()->avatar ? asset('storage/' . Auth::user()->avatar) : 'https://ui-avatars.com/api/?name=' . urlencode(Auth::user()->name) . '&background=4f46e5&color=fff';
                        @endphp
                        <img src="{{ $avatarUrl }}" class="rounded-circle shadow-sm border border-2 border-white" width="40" height="40" style="object-fit: cover;">
                    @else
                        <div class="text-end d-none d-md-block">
                            <div class="fw-bold small lh-1 text-primary">Guest User</div>
                            <a href="{{ route('login') }}" class="text-muted small" style="font-size: 0.65rem;">Click to Login</a>
                        </div>
                        <img src="https://ui-avatars.com/api/?name=Guest&background=e2e8f0&color=64748b" class="rounded-circle shadow-sm border border-2 border-white" width="40" height="40">
                    @endauth
                </div>
                
                @auth
                <ul class="dropdown-menu dropdown-menu-end shadow border-0 rounded-4 mt-3 py-2 animate__animated animate__fadeIn" style="min-width: 220px;">
                    <li class="px-3 py-2 border-bottom mb-2">
                        <div class="fw-bold text-dark">{{ Auth::user()->name }}</div>
                        <div class="text-muted small">{{ Auth::user()->email }}</div>
                    </li>
                    <li><a class="dropdown-item py-2 px-3 rounded-2 fw-600" href="{{ route('profile') }}"><i class="far fa-user me-2"></i> My Profile</a></li>
                    <li><a class="dropdown-item py-2 px-3 rounded-2 fw-600" href="#"><i class="fas fa-certificate me-2"></i> Certificates</a></li>
                    <li><a class="dropdown-item py-2 px-3 rounded-2 fw-600" href="#"><i class="fas fa-cog me-2"></i> Account Settings</a></li>
                    <li><hr class="dropdown-divider mx-3"></li>
                    <li>
                        <a class="dropdown-item py-2 px-3 rounded-2 text-danger fw-600 hover-danger" href="{{ route('logout') }}" onclick="event.preventDefault(); document.getElementById('logout-form').submit();">
                            <i class="fas fa-sign-out-alt me-2"></i> {{ __('Logout') }}
                        </a>
                    </li>
                </ul>
                @endauth
            </div>
        </div>
    </div>
</nav>
