<?php

require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use App\Models\User;
use Illuminate\Support\Facades\Hash;

$email = 'user@example.com';
$password = 'password';

$user = User::where('email', $email)->first();

if (!$user) {
    User::create([
        'name' => 'Sample Student',
        'email' => $email,
        'password' => Hash::make($password),
    ]);
    echo "Sample student created successfully.\n";
} else {
    $user->update(['password' => Hash::make($password)]);
    echo "Sample student password reset to 'password' successfully.\n";
}
