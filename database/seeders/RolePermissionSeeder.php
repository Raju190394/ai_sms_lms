<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;
use Illuminate\Support\Facades\Hash;

class RolePermissionSeeder extends Seeder
{
    public function run(): void
    {
        // Reset cached roles and permissions
        app()[\Spatie\Permission\PermissionRegistrar::class]->forgetCachedPermissions();

        // Create permissions
        $permissions = [
            'manage courses',
            'create courses',
            'edit courses',
            'delete courses',
            'manage lessons',
            'manage enrollments',
            'view analytics',
            'enroll in course',
            'watch lessons',
            'submit quiz',
            'add reviews',
            'manage users',
            'manage categories',
        ];

        foreach ($permissions as $permission) {
            Permission::findOrCreate($permission, 'web');
        }

        // Create roles and assign permissions
        $adminRole = Role::findOrCreate('Admin');
        $adminRole->givePermissionTo(Permission::all());

        $instructorRole = Role::findOrCreate('Instructor');
        $instructorRole->givePermissionTo([
            'create courses',
            'edit courses',
            'delete courses',
            'manage lessons',
            'view analytics',
        ]);

        $studentRole = Role::findOrCreate('Student');
        $studentRole->givePermissionTo([
            'enroll in course',
            'watch lessons',
            'submit quiz',
            'add reviews',
        ]);

        // Create default users
        $admin = User::firstOrCreate(
            ['email' => 'admin@lms.com'],
            [
                'name' => 'Admin User',
                'password' => Hash::make('password'),
            ]
        );
        $admin->assignRole($adminRole);

        $instructor = User::firstOrCreate(
            ['email' => 'instructor@lms.com'],
            [
                'name' => 'Instructor User',
                'password' => Hash::make('password'),
            ]
        );
        $instructor->assignRole($instructorRole);

        $student = User::firstOrCreate(
            ['email' => 'student@lms.com'],
            [
                'name' => 'Student User',
                'password' => Hash::make('password'),
            ]
        );
        $student->assignRole($studentRole);
    }
}
