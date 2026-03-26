<?php

namespace App\Http\Controllers;

use App\Models\Course;
use App\Models\Category;
use Illuminate\Http\Request;

class CourseController extends Controller
{
    public function index(Request $request)
    {
        $courses = Course::where('status', 'published')
            ->when($request->category, function($query, $category) {
                return $query->where('category_id', $category);
            })
            ->latest()
            ->paginate(9);

        $categories = Category::all();

        return view('courses.index', compact('courses', 'categories'));
    }

    public function show($slug)
    {
        $course = Course::where('slug', $slug)
            ->where('status', 'published')
            ->firstOrFail();

        return view('courses.show', compact('course'));
    }
}
