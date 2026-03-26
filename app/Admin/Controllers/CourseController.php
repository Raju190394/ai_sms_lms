<?php

namespace App\Admin\Controllers;

use App\Models\Course;
use App\Models\Category;
use App\Models\User;
use OpenAdmin\Admin\Controllers\AdminController;
use OpenAdmin\Admin\Form;
use OpenAdmin\Admin\Grid;
use OpenAdmin\Admin\Show;

class CourseController extends AdminController
{
    protected $title = 'Course';

    protected function grid()
    {
        $grid = new Grid(new Course());

        $grid->column('id', __('Id'));
        $grid->column('instructor_id', __('Instructor'))->display(function($id){
            $user = User::find($id);
            return $user ? $user->name : '';
        });
        $grid->column('category_id', __('Category'))->display(function($id){
            $category = Category::find($id);
            return $category ? $category->name : '';
        });
        $grid->column('title', __('Title'));
        $grid->column('slug', __('Slug'));
        $grid->column('price', __('Price'));
        $grid->column('is_free', __('Is free'))->bool();
        $grid->column('status', __('Status'));
        $grid->column('created_at', __('Created at'));
        $grid->column('updated_at', __('Updated at'));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Course::findOrFail($id));

        $show->field('id', __('Id'));
        $show->field('title', __('Title'));
        $show->field('slug', __('Slug'));
        $show->field('description', __('Description'));
        $show->field('price', __('Price'));
        $show->field('status', __('Status'));
        $show->field('created_at', __('Created at'));
        $show->field('updated_at', __('Updated at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Course());

        $form->select('instructor_id', __('Instructor'))->options(User::all()->pluck('name', 'id'))->rules('required');
        $form->select('category_id', __('Category'))->options(Category::all()->pluck('name', 'id'))->rules('required');
        $form->text('title', __('Title'))->rules('required|max:255');
        $form->text('slug', __('Slug'))->rules('required|max:255|unique:courses,slug,{{id}}');
        $form->textarea('description', __('Description'))->rules('nullable');
        $form->decimal('price', __('Price'))->default(0.00)->rules('nullable|numeric|min:0');
        $form->switch('is_free', __('Is free'));
        $form->image('thumbnail', __('Thumbnail'))->rules('nullable|image');
        $form->select('status', __('Status'))->options([
            'draft'     => 'Draft',
            'published' => 'Published',
            'closed'    => 'Closed'
        ])->default('draft')->rules('required');

        return $form;
    }
}
