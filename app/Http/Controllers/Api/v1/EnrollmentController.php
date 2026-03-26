<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Models\Course;
use App\Models\Enrollment;
use App\Services\EnrollmentService;
use Illuminate\Http\Request;

class EnrollmentController extends Controller
{
    protected $enrollmentService;

    public function __construct(EnrollmentService $enrollmentService)
    {
        $this->enrollmentService = $enrollmentService;
    }

    public function index()
    {
        $enrollments = $this->enrollmentService->getStudentEnrollments();
        return response()->json($enrollments);
    }

    public function enroll(Request $request, Course $course)
    {
        // Simple validation or payment check before enrollment
        $enrollment = $this->enrollmentService->enroll($course);
        return response()->json($enrollment, 201);
    }

    public function updateProgress(Request $request, Enrollment $enrollment)
    {
        $request->validate([
            'lesson_id' => 'required|exists:lessons,id',
            'watched_time' => 'required|integer|min:0',
        ]);

        $enrollment = $this->enrollmentService->updateProgress(
            $enrollment, 
            $request->lesson_id, 
            $request->watched_time
        );

        return response()->json($enrollment);
    }
}
