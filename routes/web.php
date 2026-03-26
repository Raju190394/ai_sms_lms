<?php

use Illuminate\Support\Facades\Route;

use App\Http\Controllers\Auth\LoginController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\CourseController;

Route::get('/login', [LoginController::class , 'showLoginForm'])->name('login');
Route::post('/login', [LoginController::class , 'login']);
Route::post('/logout', [LoginController::class , 'logout'])->name('logout');

Route::middleware(['auth'])->group(function () {
    Route::get('/', function () {
            return view('welcome');
        }
        );

        Route::get('/courses', [CourseController::class , 'index'])->name('courses.index');
        Route::get('/courses/{slug}', [CourseController::class , 'show'])->name('courses.show');

        Route::get('/profile', [ProfileController::class , 'show'])->name('profile');
        Route::post('/profile', [ProfileController::class , 'update'])->name('profile.update');    });
