<?php

namespace App\Admin\Controllers;

use App\Models\Quiz;
use App\Models\Course;
use OpenAdmin\Admin\Controllers\AdminController;
use OpenAdmin\Admin\Form;
use OpenAdmin\Admin\Grid;
use OpenAdmin\Admin\Show;

class QuizController extends AdminController
{
    protected $title = 'Quiz';

    protected function grid()
    {
        $grid = new Grid(new Quiz());

        $grid->column('id', __('Id'));
        $grid->column('course_id', __('Course'))->display(function($id){
            $course = Course::find($id);
            return $course ? $course->title : '';
        });
        $grid->column('title', __('Title'));
        $grid->column('created_at', __('Created at'));
        $grid->column('updated_at', __('Updated at'));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Quiz::findOrFail($id));

        $show->field('id', __('Id'));
        $show->field('title', __('Title'));
        $show->field('created_at', __('Created at'));
        $show->field('updated_at', __('Updated at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Quiz());

        $form->select('course_id', __('Course'))->options(Course::all()->pluck('title', 'id'));
        $form->text('title', __('Title'));

        return $form;
    }
}
