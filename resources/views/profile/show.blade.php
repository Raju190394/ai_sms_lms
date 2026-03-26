@extends('layouts.main')

@section('title', 'Your Profile')

@section('content')
<div class="row justify-content-center">
    <div class="col-md-8">
        <div class="card border-0 shadow-sm overflow-hidden">
            <div class="card-header bg-white py-3 border-bottom-0 pt-5 text-center">
                <div class="position-relative d-inline-block mb-4">
                    @php
                        $avatarUrl = $user->avatar ? asset('storage/' . $user->avatar) : 'https://ui-avatars.com/api/?name=' . urlencode($user->name) . '&background=4f46e5&color=fff&size=128';
                    @endphp
                    <img src="{{ $avatarUrl }}" class="rounded-circle shadow-lg border border-4 border-white" style="width: 128px; height: 128px; object-fit: cover;">
                    <label for="avatar-input" class="position-absolute bottom-0 end-0 bg-primary text-white p-2 rounded-circle shadow-sm cursor-pointer" style="width: 38px; height: 38px; line-height: 22px;">
                        <i class="fas fa-camera small"></i>
                    </label>
                </div>
                <h3 class="fw-bold mb-1">{{ $user->name }}</h3>
                <p class="text-muted small">{{ $user->email }}</p>
                <div class="d-flex justify-content-center gap-2 mt-3 mb-4">
                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle px-3 py-2">Student ID: #{{ $user->id }}</span>
                    <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2">Active Status</span>
                </div>
            </div>
            
            <div class="card-body p-4 pt-0">
                <nav>
                    <div class="nav nav-pills nav-justified bg-light p-1 rounded-pill mb-4" id="nav-tab" role="tablist">
                        <button class="nav-link active rounded-pill fw-medium py-2" id="nav-details-tab" data-bs-toggle="tab" data-bs-target="#nav-details" type="button" role="tab"><i class="far fa-user me-2"></i> Account Details</button>
                        <button class="nav-link rounded-pill fw-medium py-2" id="nav-security-tab" data-bs-toggle="tab" data-bs-target="#nav-security" type="button" role="tab"><i class="fas fa-shield-alt me-2"></i> Security Settings</button>
                    </div>
                </nav>

                @if(session('success'))
                    <div class="alert alert-success border-0 rounded-3 mb-4 small">
                        <i class="fas fa-check-circle me-2"></i> {{ session('success') }}
                    </div>
                @endif

                <div class="tab-content" id="nav-tabContent">
                    <!-- Account Details -->
                    <div class="tab-pane fade show active" id="nav-details" role="tabpanel">
                        <form action="{{ route('profile.update') }}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <input type="file" name="avatar" id="avatar-input" class="d-none" onchange="this.form.submit()">
                            <div class="row g-3">
                                <div class="col-md-6 text-start">
                                    <label class="form-label small fw-bold text-muted">Full Name</label>
                                    <input type="text" name="name" class="form-control" value="{{ old('name', $user->name) }}" required>
                                </div>
                                <div class="col-md-6 text-start">
                                    <label class="form-label small fw-bold text-muted">Email Address</label>
                                    <input type="email" name="email" class="form-control" value="{{ old('email', $user->email) }}" required>
                                </div>
                                <div class="col-12 text-center mt-4">
                                    <button type="submit" class="btn btn-primary px-5 py-2 fw-semibold">Update Account Profile</button>
                                </div>
                            </div>
                        </form>
                    </div>

                    <!-- Security Settings -->
                    <div class="tab-pane fade" id="nav-security" role="tabpanel">
                        <form action="{{ route('profile.update') }}" method="POST">
                            @csrf
                            <!-- Keep old name/email for validation -->
                            <input type="hidden" name="name" value="{{ $user->name }}">
                            <input type="hidden" name="email" value="{{ $user->email }}">

                            <div class="row g-3">
                                <div class="col-md-6 text-start">
                                    <label class="form-label small fw-bold text-muted">New Password</label>
                                    <input type="password" name="password" class="form-control" placeholder="Minimum 8 characters">
                                </div>
                                <div class="col-md-6 text-start">
                                    <label class="form-label small fw-bold text-muted">Confirm New Password</label>
                                    <input type="password" name="password_confirmation" class="form-control" placeholder="Re-enter password">
                                </div>
                                <div class="col-12 text-center mt-4 text-muted small">
                                    <i class="fas fa-info-circle me-1"></i> Leave password fields empty if you don't wish to change it.
                                </div>
                                <div class="col-12 text-center mt-4">
                                    <button type="submit" class="btn btn-primary px-5 py-2 fw-semibold">Save New Security Config</button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
@endsection
