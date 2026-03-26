<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>@yield('title', config('app.name', 'Laravel'))</title>

    <!-- Fonts & Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Open Admin Style Assets (Refined Paths) -->
    <link rel="stylesheet" href="{{ asset('vendor/open-admin/open-admin/css/styles.css') }}">
    
    <!-- Icons (Loaded after generic styles to prevent override) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        :root {
            --primary: #4f46e5;
            --primary-hover: #4338ca;
            --bg-color: #f8fafc;
            --sidebar-bg: #1e293b;
            --sidebar-hover: #334155;
            --card-bg: ivory;
            --text-main: #1e293b;
            --text-muted: #64748b;
        }

        body {
            background-color: var(--bg-color);
            color: var(--text-main);
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
            overflow-x: hidden;
        }

        .main-sidebar {
            background-color: var(--sidebar-bg);
            color: #fff;
            min-height: 100vh;
            width: 260px;
            position: fixed;
            left: 0;
            top: 0;
            z-index: 1100;
            transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 4px 0 10px rgba(0,0,0,0.1);
        }

        .main-sidebar.collapsed {
            transform: translateX(-260px);
        }

        .main-sidebar .brand-link {
            padding: 1.5rem;
            display: flex;
            align-items: center;
            font-weight: 700;
            font-size: 1.25rem;
            letter-spacing: -0.025em;
            text-decoration: none;
            color: #fff;
            background: rgba(255,255,255,0.05);
            margin-bottom: 1rem;
        }

        .sidebar-menu {
            list-style: none;
            padding: 0 0.75rem;
            margin: 0;
        }

        .sidebar-menu .nav-link {
            padding: 0.75rem 1rem;
            margin-bottom: 0.25rem;
            color: #94a3b8;
            display: flex;
            align-items: center;
            text-decoration: none;
            border-radius: 0.5rem;
            transition: all 0.2s;
            font-weight: 500;
        }

        .sidebar-menu .nav-link:hover, .sidebar-menu .nav-link.active {
            background-color: var(--sidebar-hover);
            color: #fff;
        }

        .sidebar-menu .nav-link.active {
            background-color: var(--primary);
            box-shadow: 0 4px 6px -1px rgba(79, 70, 229, 0.4);
        }

        .sidebar-menu .nav-link i {
            width: 20px;
            margin-right: 0.75rem;
            font-size: 1.1rem;
            text-align: center;
        }

        .main-content {
            margin-left: 260px;
            padding-top: 70px; /* Exact height of navbar */
            min-height: 100vh;
            transition: all 0.3s ease;
            background-color: #f8fafc;
        }

        .main-navbar {
            height: 70px;
            left: 260px;
            right: 0;
            position: fixed;
            top: 0;
            z-index: 1030;
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid #e2e8f0;
            transition: all 0.3s ease;
        }

        /* Collapsed State */
        .main-sidebar.collapsed {
            transform: translateX(-260px);
        }
        
        .main-sidebar.collapsed ~ .main-content {
            margin-left: 0;
        }
        
        .main-sidebar.collapsed ~ .main-content .main-navbar {
            left: 0;
        }

        .card {
            background: #fff;
            border: 1px solid #e2e8f0;
            border-radius: 1rem;
            box-shadow: 0 1px 3px rgba(0,0,0,0.05);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .card:hover {
            box-shadow: 0 10px 15px -3px rgba(0,0,0,0.1);
        }

        .stat-card {
            padding: 1.5rem;
        }

        .stat-card .icon-box {
            width: 48px;
            height: 48px;
            border-radius: 0.75rem;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            margin-bottom: 1rem;
        }

        .cursor-pointer { cursor: pointer; }
    </style>
    @stack('css')
</head>
<body>
    <div class="wrapper d-flex min-vh-100">
        <!-- Sidebar Partial -->
        @include('partials.sidebar')

        <!-- Main Content Area -->
        <div class="main-content flex-grow-1">
            <!-- Navbar Partial -->
            @include('partials.navbar')

            <!-- Page Body -->
            <main class="content-wrapper p-4">
                <div class="container-fluid py-2">
                    @yield('content')
                </div>
            </main>
        </div>
    </div>

    <!-- Scripts -->
    <script src="{{ asset('vendor/open-admin/bootstrap5/bootstrap.bundle.min.js') }}"></script>
    <script>
        document.getElementById('sidebar-toggle')?.addEventListener('click', function() {
            const sidebar = document.querySelector('.main-sidebar');
            const mainContent = document.querySelector('.main-content');
            const navbar = document.querySelector('.main-navbar');
            
            // Toggle sidebar visibility
            sidebar.classList.toggle('collapsed');

            // Adjust main content and navbar margin/left based on sidebar state
            if (sidebar.classList.contains('collapsed')) {
                mainContent.style.marginLeft = '0';
                navbar.style.left = '0';
            } else {
                // Only apply margin if screen is wide enough for sidebar to be beside content
                if (window.innerWidth > 768) {
                    mainContent.style.marginLeft = '260px';
                    navbar.style.left = '260px';
                }
            }
        });

        // Handle initial state and window resize for responsive layout
        function adjustLayout() {
            const sidebar = document.querySelector('.main-sidebar');
            const mainContent = document.querySelector('.main-content');
            const navbar = document.querySelector('.main-navbar');

            if (window.innerWidth <= 768) {
                // On small screens, sidebar is always collapsed visually, content takes full width
                sidebar.classList.add('collapsed');
                mainContent.style.marginLeft = '0';
                navbar.style.left = '0';
            } else {
                // On larger screens, respect the toggle state
                if (sidebar.classList.contains('collapsed')) {
                    mainContent.style.marginLeft = '0';
                    navbar.style.left = '0';
                } else {
                    mainContent.style.marginLeft = '260px';
                    navbar.style.left = '260px';
                }
            }
        }

        // Initial adjustment
        adjustLayout();
        // Adjust on resize
        window.addEventListener('resize', adjustLayout);

        // Initialize tooltips/popovers if needed
        const tooltipTriggerList = document.querySelectorAll('[data-bs-toggle="tooltip"]')
        const tooltipList = [...tooltipTriggerList].map(tooltipTriggerEl => new bootstrap.Tooltip(tooltipTriggerEl))
    </script>
    @stack('scripts')
</body>
</html>
