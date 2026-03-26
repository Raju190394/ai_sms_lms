<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use App\Models\Course;
use App\Services\CourseService;
use Illuminate\Http\Request;

class CourseController extends Controller
{
    protected $courseService;

    public function __construct(CourseService $courseService)
    {
        $this->courseService = $courseService;
    }

    public function index(Request $request)
    {
        $courses = $this->courseService->getAll($request->all());
        return response()->json($courses);
    }

    public function show($slug)
    {
        $course = $this->courseService->findBySlug($slug);
        return response()->json($course);
    }

    public function store(Request $request)
    {
        $this->authorize('create', Course::class);

        $request->validate([
            'title' => 'required|string|max:255',
            'category_id' => 'required|exists:categories,id',
            'description' => 'nullable|string',
            'price' => 'required|numeric|min:0',
            'thumbnail' => 'nullable|image|max:2048',
        ]);

        $data = $request->all();
        $data['instructor_id'] = auth()->id();

        $course = $this->courseService->create($data);

        return response()->json($course, 201);
    }

    public function update(Request $request, Course $course)
    {
        $this->authorize('update', $course);

        $request->validate([
            'title' => 'sometimes|string|max:255',
            'category_id' => 'sometimes|exists:categories,id',
            'description' => 'nullable|string',
            'price' => 'sometimes|numeric|min:0',
            'thumbnail' => 'nullable|image|max:2048',
        ]);

        $course = $this->courseService->update($course, $request->all());

        return response()->json($course);
    }

    public function destroy(Course $course)
    {
        $this->authorize('delete', $course);

        $this->courseService->delete($course);

        return response()->json(null, 204);
    }
}
