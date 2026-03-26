<?php

require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

$username = 'admin';
$password = 'admin';

$exists = DB::table('admin_users')->where('username', $username)->exists();

if (!$exists) {
    DB::table('admin_users')->insert([
        'username' => $username,
        'password' => Hash::make($password),
        'name'     => 'Administrator',
        'created_at' => now(),
        'updated_at' => now(),
    ]);
    
    // Assign admin role (usually 1)
    DB::table('admin_role_users')->insert([
        'role_id' => 1,
        'user_id' => 1,
        'created_at' => now(),
        'updated_at' => now(),
    ]);
    
    echo "Admin user created successfully.\n";
} else {
    // Reset password
    DB::table('admin_users')->where('username', $username)->update([
        'password' => Hash::make($password),
        'updated_at' => now(),
    ]);
    echo "Admin password reset to 'admin' successfully.\n";
}
