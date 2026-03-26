@extends('layouts.main')

@section('title', 'Available Courses')

@section('content')
<div class="courses-header mb-5 animate__animated animate__fadeInDown">
    <div class="row align-items-center">
        <div class="col-md-6">
            <h2 class="fw-bold text-dark mb-1">Explore Courses</h2>
            <p class="text-muted">Discover new skills and advance your career with our top-rated courses.</p>
        </div>
        <div class="col-md-6 text-md-end">
            <div class="d-inline-flex gap-2">
                <a href="{{ route('courses.index') }}" class="btn btn-white shadow-sm border-0 rounded-pill px-4 {{ !request('category') ? 'active bg-primary text-white' : '' }}">All</a>
                @foreach($categories as $category)
                    <a href="{{ route('courses.index', ['category' => $category->id]) }}" 
                       class="btn btn-white shadow-sm border-0 rounded-pill px-4 {{ request('category') == $category->id ? 'active bg-primary text-white' : '' }}">
                       {{ $category->name }}
                    </a>
                @endforeach
            </div>
        </div>
    </div>
</div>

<div class="row g-4 animate__animated animate__fadeInUp">
    @forelse($courses as $course)
        <div class="col-xl-4 col-md-6">
            <div class="card course-card h-100 border-0 shadow-sm overflow-hidden hover-lift" style="border-radius: 1.25rem;">
                <div class="position-relative">
                    @if($course->thumbnail)
                        <img src="{{ asset('storage/' . $course->thumbnail) }}" class="card-img-top" style="height: 200px; object-fit: cover;">
                    @else
                        <div class="bg-primary-subtle d-flex align-items-center justify-content-center" style="height: 200px;">
                            <i class="fas fa-book fs-1 text-primary"></i>
                        </div>
                    @endif
                    <div class="position-absolute top-0 end-0 m-3">
                        <span class="badge {{ $course->is_free ? 'bg-success' : 'bg-primary' }} shadow-sm px-3 py-2 rounded-pill">
                            {{ $course->is_free ? 'FREE' : '$' . number_format($course->price, 2) }}
                        </span>
                    </div>
                </div>
                <div class="card-body p-4">
                    <div class="d-flex align-items-center gap-2 mb-2">
                        <span class="badge bg-light text-muted fw-bold small text-uppercase" style="font-size: 0.65rem;">{{ $course->category->name ?? 'Uncategorized' }}</span>
                    </div>
                    <h5 class="card-title fw-bold mb-3" style="min-height: 3rem; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden;">
                        {{ $course->title }}
                    </h5>
                    <div class="d-flex align-items-center justify-content-between pt-3 border-top border-light">
                        <div class="d-flex align-items-center gap-2">
                            <i class="far fa-user-circle text-muted"></i>
                            <span class="small text-muted">{{ $course->instructor->name ?? 'Admin' }}</span>
                        </div>
                        <a href="{{ route('courses.show', $course->slug) }}" class="btn btn-outline-primary btn-sm rounded-pill px-4 fw-bold border-2">Enroll Now</a>
                    </div>
                </div>
            </div>
        </div>
    @empty
        <div class="col-12">
            <div class="text-center py-5 bg-white rounded-4 shadow-sm">
                <div class="mb-4">
                    <i class="fas fa-search fs-1 text-muted opacity-25"></i>
                </div>
                <h4 class="fw-bold">No courses found</h4>
                <p class="text-muted">We couldn't find any courses matching your criteria. Try adjusting your filters.</p>
                <a href="{{ route('courses.index') }}" class="btn btn-primary rounded-pill px-5 shadow-sm mt-3">Reset Filters</a>
            </div>
        </div>
    @endforelse
</div>

<div class="mt-5 d-flex justify-content-center">
    {{ $courses->links() }}
</div>
@endsection

@push('css')
<style>
    .hover-lift { transition: all 0.3s ease; }
    .hover-lift:hover { transform: translateY(-8px); box-shadow: 0 1rem 3rem rgba(0,0,0,.1) !important; }
    .btn-white { background: #fff; color: #1e293b; font-weight: 600; font-size: 0.875rem; }
    .btn-white.active { background: var(--bs-primary) !important; color: #fff !important; }
</style>
@endpush
