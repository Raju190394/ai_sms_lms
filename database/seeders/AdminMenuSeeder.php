<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class AdminMenuSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        DB::table('admin_menu')->insertOrIgnore([
            [
                'parent_id' => 0,
                'order' => 2,
                'title' => 'Categories',
                'icon' => 'icon-tags',
                'uri' => 'categories',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'parent_id' => 0,
                'order' => 3,
                'title' => 'Courses',
                'icon' => 'icon-book',
                'uri' => 'courses',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'parent_id' => 0,
                'order' => 4,
                'title' => 'Lessons',
                'icon' => 'icon-list',
                'uri' => 'lessons',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'parent_id' => 0,
                'order' => 5,
                'title' => 'Quizzes',
                'icon' => 'icon-question-circle',
                'uri' => 'quizzes',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'parent_id' => 0,
                'order' => 6,
                'title' => 'Orders',
                'icon' => 'icon-shopping-cart',
                'uri' => 'orders',
                'created_at' => now(),
                'updated_at' => now(),
            ],
            [
                'parent_id' => 0,
                'order' => 7,
                'title' => 'Reviews',
                'icon' => 'icon-star',
                'uri' => 'reviews',
                'created_at' => now(),
                'updated_at' => now(),
            ]
        ]);
    }
}
