@props([
    'title' => '',
    'value' => '0',
    'change' => '',
    'changePositive' => true,
    'icon' => 'fas fa-chart-line',
    'color' => 'primary',
    'subtitle' => 'Since last month'
])

<div {{ $attributes->merge(['class' => 'stat-card bg-white p-4 rounded-4 border-0 shadow-sm h-100']) }}>
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div class="stat-icon bg-{{ $color }}-subtle text-{{ $color }} rounded-3 d-flex align-items-center justify-content-center" style="width: 48px; height: 48px;">
            <i class="{{ $icon }} fs-4"></i>
        </div>
        @if($change)
            <div class="stat-badge py-1 px-2 rounded-pill small fw-bold bg-{{ $changePositive ? 'success' : 'danger' }}-subtle text-{{ $changePositive ? 'success' : 'danger' }}">
                <i class="fas fa-arrow-{{ $changePositive ? 'up' : 'down' }} me-1"></i> {{ $change }}
            </div>
        @endif
    </div>
    <div class="stat-content">
        <h6 class="text-uppercase text-muted fw-bold mb-1" style="font-size: 0.7rem; letter-spacing: 0.05rem;">{{ $title }}</h6>
        <h2 class="fw-bold mb-1" style="font-size: 1.75rem; color: #1e293b;">{{ $value }}</h2>
        @if($subtitle)
            <p class="text-muted small mb-0">{{ $subtitle }}</p>
        @endif
    </div>
</div>
