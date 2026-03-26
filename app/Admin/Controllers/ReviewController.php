<?php

namespace App\Admin\Controllers;

use App\Models\Review;
use App\Models\User;
use App\Models\Course;
use OpenAdmin\Admin\Controllers\AdminController;
use OpenAdmin\Admin\Form;
use OpenAdmin\Admin\Grid;
use OpenAdmin\Admin\Show;

class ReviewController extends AdminController
{
    protected $title = 'Review';

    protected function grid()
    {
        $grid = new Grid(new Review());

        $grid->column('id', __('Id'));
        $grid->column('user_id', __('User'))->display(function($id){
            $user = User::find($id);
            return $user ? $user->name : '';
        });
        $grid->column('course_id', __('Course'))->display(function($id){
            $course = Course::find($id);
            return $course ? $course->title : '';
        });
        $grid->column('rating', __('Rating'));
        $grid->column('created_at', __('Created at'));
        $grid->column('updated_at', __('Updated at'));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Review::findOrFail($id));

        $show->field('id', __('Id'));
        $show->field('rating', __('Rating'));
        $show->field('comment', __('Comment'));
        $show->field('created_at', __('Created at'));
        $show->field('updated_at', __('Updated at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Review());

        $form->select('user_id', __('User'))->options(User::all()->pluck('name', 'id'));
        $form->select('course_id', __('Course'))->options(Course::all()->pluck('title', 'id'));
        $form->number('rating', __('Rating'))->max(5)->min(1);
        $form->textarea('comment', __('Comment'));

        return $form;
    }
}
