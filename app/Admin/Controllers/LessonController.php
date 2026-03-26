<?php

namespace App\Admin\Controllers;

use App\Models\Lesson;
use App\Models\Course;
use OpenAdmin\Admin\Controllers\AdminController;
use OpenAdmin\Admin\Form;
use OpenAdmin\Admin\Grid;
use OpenAdmin\Admin\Show;

class LessonController extends AdminController
{
    protected $title = 'Lesson';

    protected function grid()
    {
        $grid = new Grid(new Lesson());

        $grid->column('id', __('Id'));
        $grid->column('course_id', __('Course'))->display(function($id){
            $course = Course::find($id);
            return $course ? $course->title : '';
        });
        $grid->column('title', __('Title'));
        $grid->column('slug', __('Slug'));
        $grid->column('order', __('Order'));
        $grid->column('created_at', __('Created at'));
        $grid->column('updated_at', __('Updated at'));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Lesson::findOrFail($id));

        $show->field('id', __('Id'));
        $show->field('title', __('Title'));
        $show->field('slug', __('Slug'));
        $show->field('content', __('Content'));
        $show->field('video_url', __('Video url'));
        $show->field('order', __('Order'));
        $show->field('created_at', __('Created at'));
        $show->field('updated_at', __('Updated at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Lesson());

        $form->select('course_id', __('Course'))->options(Course::all()->pluck('title', 'id'));
        $form->text('title', __('Title'));
        $form->text('slug', __('Slug'));
        $form->textarea('content', __('Content'));
        $form->url('video_url', __('Video url'));
        $form->number('order', __('Order'))->default(0);

        return $form;
    }
}
