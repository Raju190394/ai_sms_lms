<?php

require __DIR__ . '/../vendor/autoload.php';
$app = require_once __DIR__ . '/../bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Illuminate\Support\Facades\DB;

$menus = DB::table('admin_menu')->orderBy('id')->get();
$seenUris = [];
$toDelete = [];

foreach ($menus as $menu) {
    if ($menu->uri && $menu->uri != '/' && in_array($menu->uri, $seenUris)) {
        $toDelete[] = $menu->id;
        echo "Found duplicate: {$menu->title} ({$menu->uri})\n";
    } else {
        $seenUris[] = $menu->uri;
    }
}

if (!empty($toDelete)) {
    DB::table('admin_menu')->whereIn('id', $toDelete)->delete();
    echo "Deleted " . count($toDelete) . " duplicate(s).\n";
} else {
    echo "No duplicates found.\n";
}
