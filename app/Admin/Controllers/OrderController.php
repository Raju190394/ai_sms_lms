<?php

namespace App\Admin\Controllers;

use App\Models\Order;
use App\Models\User;
use App\Models\Course;
use OpenAdmin\Admin\Controllers\AdminController;
use OpenAdmin\Admin\Form;
use OpenAdmin\Admin\Grid;
use OpenAdmin\Admin\Show;

class OrderController extends AdminController
{
    protected $title = 'Order';

    protected function grid()
    {
        $grid = new Grid(new Order());

        $grid->column('id', __('Id'));
        $grid->column('user_id', __('User'))->display(function($id){
            $user = User::find($id);
            return $user ? $user->name : '';
        });
        $grid->column('course_id', __('Course'))->display(function($id){
            $course = Course::find($id);
            return $course ? $course->title : '';
        });
        $grid->column('total', __('Total'));
        $grid->column('status', __('Status'));
        $grid->column('created_at', __('Created at'));
        $grid->column('updated_at', __('Updated at'));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Order::findOrFail($id));

        $show->field('id', __('Id'));
        $show->field('total', __('Total'));
        $show->field('status', __('Status'));
        $show->field('payment_id', __('Payment id'));
        $show->field('created_at', __('Created at'));
        $show->field('updated_at', __('Updated at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Order());

        $form->select('user_id', __('User'))->options(User::all()->pluck('name', 'id'));
        $form->select('course_id', __('Course'))->options(Course::all()->pluck('title', 'id'));
        $form->decimal('total', __('Total'));
        $form->select('status', __('Status'))->options([
            'pending'   => 'Pending',
            'completed' => 'Completed',
            'cancelled' => 'Cancelled'
        ]);
        $form->text('payment_id', __('Payment id'));

        return $form;
    }
}
