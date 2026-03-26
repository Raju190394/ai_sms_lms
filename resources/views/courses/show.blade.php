@extends('layouts.main')

@section('title', $course->title)

@section('content')
<div class="course-detail animate__animated animate__fadeIn">
    <nav aria-label="breadcrumb" class="mb-4">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="{{ route('courses.index') }}" class="text-decoration-none">Courses</a></li>
            <li class="breadcrumb-item active" aria-current="page">{{ $course->title }}</li>
        </ol>
    </nav>

    <div class="row g-4">
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm rounded-4 overflow-hidden mb-4">
                @if($course->thumbnail)
                    <img src="{{ asset('storage/' . $course->thumbnail) }}" class="img-fluid w-100" style="max-height: 400px; object-fit: cover;">
                @else
                    <div class="bg-primary-subtle d-flex align-items-center justify-content-center" style="height: 300px;">
                        <i class="fas fa-book fs-1 text-primary"></i>
                    </div>
                @endif
                <div class="card-body p-4">
                    <h1 class="fw-bold mb-3">{{ $course->title }}</h1>
                    <div class="d-flex align-items-center gap-4 mb-4 text-muted small">
                        <span><i class="far fa-user me-2 text-primary"></i> By {{ $course->instructor->name ?? 'Assistant' }}</span>
                        <span><i class="far fa-folder me-2 text-primary"></i> {{ $course->category->name ?? 'General' }}</span>
                        <span><i class="far fa-calendar-alt me-2 text-primary"></i> Updated: {{ $course->updated_at->format('M d, Y') }}</span>
                    </div>
                    <div class="course-description quill-content">
                        <h4 class="fw-bold mb-3">About This Course</h4>
                        {!! nl2br(e($course->description)) !!}
                    </div>
                </div>
            </div>

            <div class="card border-0 shadow-sm rounded-4 p-4">
                <h4 class="fw-bold mb-4">Course Content</h4>
                <div class="alert alert-light border-0 rounded-3 small">
                    <i class="fas fa-info-circle me-2 text-primary"></i> No lessons have been added to this course yet.
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card border-0 shadow-sm rounded-4 p-4 sticky-top" style="top: 100px; z-index: 10;">
                <h3 class="fw-bold mb-3">
                    {{ $course->is_free ? 'FREE' : '$' . number_format($course->price, 2) }}
                </h3>
                <button class="btn btn-primary w-100 rounded-pill py-3 fw-bold shadow-sm mb-3">Enroll In This Course</button>
                <div class="small text-muted text-center mb-4">Lifetime access with 30-day money back guarantee</div>
                
                <h6 class="fw-bold mb-3">What's included:</h6>
                <ul class="list-unstyled mb-0">
                    <li class="mb-2"><i class="fas fa-video me-3 text-primary" style="width: 20px;"></i> On-demand video</li>
                    <li class="mb-2"><i class="fas fa-infinity me-3 text-primary" style="width: 20px;"></i> Full lifetime access</li>
                    <li class="mb-2"><i class="fas fa-certificate me-3 text-primary" style="width: 20px;"></i> Certificate of completion</li>
                </ul>
            </div>
        </div>
    </div>
</div>
@endsection
