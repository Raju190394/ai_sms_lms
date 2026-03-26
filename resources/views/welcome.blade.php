@extends('layouts.main')

@section('title', 'Dashboard Overview')

@section('content')
<div class="dashboard-content animate__animated animate__fadeIn">
    <!-- Quick Stats Grid -->
    <div class="row g-4 mb-5">
        <div class="col-xl-3 col-md-6">
            <x-stat-card 
                title="Total Courses" 
                value="124" 
                change="12%" 
                icon="fas fa-book" 
                color="primary"
            />
        </div>
        <div class="col-xl-3 col-md-6">
            <x-stat-card 
                title="Total Students" 
                value="2,543" 
                change="8%" 
                icon="fas fa-user-graduate" 
                color="success"
            />
        </div>
        <div class="col-xl-3 col-md-6">
            <x-stat-card 
                title="Revenue" 
                value="$14,240" 
                change="3%" 
                changePositive="{{ false }}"
                icon="fas fa-dollar-sign" 
                color="warning"
            />
        </div>
        <div class="col-xl-3 col-md-6">
            <x-stat-card 
                title="Pending Tasks" 
                value="12" 
                subtitle="Requires attention"
                icon="fas fa-tasks" 
                color="info"
            />
        </div>
    </div>

    <div class="row g-4">
        <!-- Main Data Table Container -->
        <div class="col-lg-8">
            <div class="section-card bg-white rounded-4 shadow-sm border-0 h-100 overflow-hidden">
                <div class="p-4 border-bottom bg-light d-flex justify-content-between align-items-center">
                    <h5 class="fw-bold mb-0 text-dark">Recent Subscriptions</h5>
                    <div class="d-flex gap-2">
                        <button class="btn btn-white btn-sm border shadow-sm rounded-3"><i class="fas fa-sync-alt"></i></button>
                        <button class="btn btn-primary btn-sm rounded-3 px-3 shadow-sm"><i class="fas fa-plus me-1"></i> New Entry</button>
                    </div>
                </div>
                <div class="p-0 overflow-x-auto">
                    <table class="table table-hover align-middle mb-0 custom-table">
                        <thead class="bg-light">
                            <tr>
                                <th class="ps-4 py-3 text-muted fw-semibold small text-uppercase">ID</th>
                                <th class="py-3 text-muted fw-semibold small text-uppercase">Page Title</th>
                                <th class="py-3 text-muted fw-semibold small text-uppercase">Status.</th>
                                <th class="pe-4 py-3 text-end text-muted fw-semibold small text-uppercase">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach([['id'=>1, 'title'=>'Universal Landing Page', 'status'=>'Active'], ['id'=>2, 'title'=>'Admin Dashboard Pro', 'status'=>'Draft'], ['id'=>3, 'title'=>'Settings & Configurations', 'status'=>'Active']] as $row)
                            <tr class="border-bottom-light">
                                <td class="ps-4 py-3 small text-muted">{{ $row['id'] }}</td>
                                <td class="py-3">
                                    <div class="fw-semibold text-dark">{{ $row['title'] }}</div>
                                </td>
                                <td class="py-3">
                                    <span class="badge rounded-pill px-3 py-1 bg-{{ $row['status'] == 'Active' ? 'success' : 'warning' }}-subtle text-{{ $row['status'] == 'Active' ? 'success' : 'warning' }} small fw-bold">
                                        {{ $row['status'] }}
                                    </span>
                                </td>
                                <td class="pe-4 py-3 text-end">
                                    <button class="btn btn-light btn-sm rounded-pill text-muted px-3"><i class="fas fa-ellipsis-h"></i></button>
                                </td>
                            </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Revenue Chart Section -->
        <div class="col-lg-4">
            <div class="section-card bg-white rounded-4 shadow-sm border-0 p-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="fw-bold mb-0 text-dark">Revenue Growth</h5>
                    <div class="dropdown">
                        <i class="fas fa-ellipsis-v text-muted cursor-pointer" data-bs-toggle="dropdown"></i>
                        <ul class="dropdown-menu shadow border-0 rounded-3">
                            <li><a class="dropdown-item small py-2" href="#">Last 7 days</a></li>
                            <li><a class="dropdown-item small py-2" href="#">Last 30 days</a></li>
                        </ul>
                    </div>
                </div>
                <div style="height: 300px;">
                    <canvas id="revenueChart"></canvas>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<script>
    const ctx = document.getElementById('revenueChart').getContext('2d');
    new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun'],
            datasets: [{
                label: 'Revenue',
                data: [12000, 19000, 15000, 25000, 22000, 30000],
                borderColor: '#4f46e5',
                backgroundColor: 'rgba(79, 70, 229, 0.1)',
                fill: true,
                tension: 0.4,
                pointRadius: 4,
                pointBackgroundColor: '#fff',
                pointBorderColor: '#4f46e5',
                pointBorderWidth: 2
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: { display: false },
                x: {
                    grid: { display: false },
                    ticks: { color: '#94a3b8', font: { size: 10 } }
                }
            }
        }
    });
</script>
@endpush
