<?php

namespace App\Services;

use App\Models\Course;
use App\Repositories\CourseRepository;
use Illuminate\Support\Str;

class CourseService
{
    protected $courseRepository;

    public function __construct(CourseRepository $courseRepository)
    {
        $this->courseRepository = $courseRepository;
    }

    public function getAll(array $filters = [])
    {
        return $this->courseRepository->all($filters);
    }

    public function findBySlug($slug)
    {
        return Course::with(['instructor', 'category', 'lessons'])->where('slug', $slug)->firstOrFail();
    }

    public function create(array $data)
    {
        $data['slug'] = Str::slug($data['title']);
        $course = Course::create($data);

        if (isset($data['thumbnail'])) {
            $course->addMediaFromRequest('thumbnail')->toMediaCollection('thumbnails');
        }

        return $course;
    }

    public function update(Course $course, array $data)
    {
        if (isset($data['title'])) {
            $data['slug'] = Str::slug($data['title']);
        }

        $course->update($data);

        if (isset($data['thumbnail'])) {
            $course->clearMediaCollection('thumbnails');
            $course->addMediaFromRequest('thumbnail')->toMediaCollection('thumbnails');
        }

        return $course;
    }

    public function delete(Course $course)
    {
        return $course->delete();
    }
}
