<?php

namespace App\Services;

use App\Models\Enrollment;
use App\Models\Course;
use Illuminate\Support\Facades\Auth;

class EnrollmentService
{
    public function enroll(Course $course)
    {
        return Enrollment::firstOrCreate([
            'student_id' => Auth::id(),
            'course_id' => $course->id,
        ], [
            'status' => 'active',
            'progress_percentage' => 0,
        ]);
    }

    public function updateProgress(Enrollment $enrollment, $lessonId, $watchedTime)
    {
        $enrollment->update([
            'last_watched_lesson_id' => $lessonId,
            'last_watched_time' => $watchedTime,
        ]);

        // Calculate progress based on lessons count
        $totalLessons = $enrollment->course->lessons()->count();
        if ($totalLessons > 0) {
            // This is a simple logic, in reality we'd track each lesson's completion
            $completedLessons = 1; // Stub for now
            $progress = round(($completedLessons / $totalLessons) * 100);
            $enrollment->update(['progress_percentage' => $progress]);
        }

        return $enrollment;
    }

    public function getStudentEnrollments()
    {
        return Enrollment::with('course.instructor')
            ->where('student_id', Auth::id())
            ->get();
    }
}
