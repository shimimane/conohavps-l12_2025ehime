<?php

use App\Http\Controllers\AdminMenuController;
use App\Http\Controllers\MembersMenuController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\UserController;
use App\Http\Controllers\CompanyController;
use App\Http\Controllers\DepartmentController;
use App\Http\Controllers\EventController;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Facades\Auth;

// ウェルカムページ
Route::get('/', function () {
    return view('iyo-shimizuya');
})->name('iyo-shimizuya');

Route::get('/front-page', function () {
    return view('front-page');
})->name('front-page');


// 未認証時は login/register へ直接アクセスできないようリダイレクト
// Route::get('login', function () {
//     return redirect()->route('welcome');
// })->middleware('guest')->name('login');

Route::get('register', function () {
    return redirect()->route('welcome');
})->middleware('guest')->name('register');

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

Route::middleware('auth')->group(function () {
    // 道の駅一覧・登録・編集・削除
    Route::get('/roadstations/search', [\App\Http\Controllers\RoadstationController::class, 'search'])->name('roadstations.search');
    Route::get('/roadstations', [\App\Http\Controllers\RoadstationController::class, 'index'])->name('roadstations.index');
    Route::get('/roadstations/index', function() { return redirect()->route('roadstations.index'); });
    Route::get('/roadstations/create', [\App\Http\Controllers\RoadstationController::class, 'create'])->name('roadstations.create');
    Route::post('/roadstations', [\App\Http\Controllers\RoadstationController::class, 'store'])->name('roadstations.store');
    Route::get('/roadstations/{roadstation}', [\App\Http\Controllers\RoadstationController::class, 'show'])->name('roadstations.show');
    Route::get('/roadstations/{roadstation}/edit', [\App\Http\Controllers\RoadstationController::class, 'edit'])->name('roadstations.edit');
    Route::put('/roadstations/{roadstation}', [\App\Http\Controllers\RoadstationController::class, 'update'])->name('roadstations.update');
    Route::delete('/roadstations/{roadstation}', [\App\Http\Controllers\RoadstationController::class, 'destroy'])->name('roadstations.destroy');
    // ラーメン一覧・登録・編集・削除
    Route::get('/ramens', [\App\Http\Controllers\RamenController::class, 'index'])->name('ramens.index');
    Route::get('/ramens/index', function() { return redirect()->route('ramens.index'); });
    Route::get('/ramens/create', [\App\Http\Controllers\RamenController::class, 'create'])->name('ramens.create');
    Route::post('/ramens', [\App\Http\Controllers\RamenController::class, 'store'])->name('ramens.store');
    Route::get('/ramens/{ramen}', [\App\Http\Controllers\RamenController::class, 'show'])->name('ramens.show');
    Route::get('/ramens/{ramen}/edit', [\App\Http\Controllers\RamenController::class, 'edit'])->name('ramens.edit');
    Route::put('/ramens/{ramen}', [\App\Http\Controllers\RamenController::class, 'update'])->name('ramens.update');
    Route::delete('/ramens/{ramen}', [\App\Http\Controllers\RamenController::class, 'destroy'])->name('ramens.destroy');
    // 温泉一覧・登録・編集・削除
    Route::resource('onsens', \App\Http\Controllers\OnsenController::class)->except(['edit', 'update']);
    Route::get('/onsens/index', function() { return redirect()->route('onsens.index'); });
    Route::get('/onsens/{onsen}/edit', [\App\Http\Controllers\OnsenController::class, 'edit'])->name('onsens.edit');
    Route::put('/onsens/{onsen}', [\App\Http\Controllers\OnsenController::class, 'update'])->name('onsens.update');
    Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
    Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
    Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
    // 会員専用メニュー
    Route::get('/members/menu', [MembersMenuController::class, 'index'])->name('members.menu');
    // 管理者専用メニュー
    Route::get('/admin/menu', [AdminMenuController::class, 'index'])->name('admin.menu');
    // ユーザー一覧
    Route::get('/users', [UserController::class, 'index'])->name('users.index');
    // ユーザー新規作成
    Route::get('/users/create', [UserController::class, 'create'])->name('users.create');
    // ユーザー登録（POST）
    Route::post('/users', [UserController::class, 'store'])->name('users.store');
    // ユーザー詳細
    Route::get('/users/{user}', [UserController::class, 'show'])->name('users.show');
    // ユーザー編集
    Route::get('/users/{user}/edit', [UserController::class, 'edit'])->name('users.edit');
    // ユーザー削除
    Route::delete('/users/{user}', [UserController::class, 'destroy'])->name('users.destroy');
    // 会社一覧
    Route::get('/companies', [CompanyController::class, 'index'])->name('companies.index');
    // 会社新規作成
    Route::get('/companies/create', [CompanyController::class, 'create'])->name('companies.create');
    // 会社登録（POST）
    Route::post('/companies', [CompanyController::class, 'store'])->name('companies.store');
    // 会社詳細
    Route::get('/companies/{company}', [CompanyController::class, 'show'])->name('companies.show');
    // 会社編集
    Route::get('/companies/{company}/edit', [CompanyController::class, 'edit'])->name('companies.edit');
    // 会社削除
    Route::delete('/companies/{company}', [CompanyController::class, 'destroy'])->name('companies.destroy');
    // 部署一覧
    Route::get('/departments', [DepartmentController::class, 'index'])->name('departments.index');
    // 部署新規作成
    Route::get('/departments/create', [DepartmentController::class, 'create'])->name('departments.create');
    // 部署登録（POST）
    Route::post('/departments', [DepartmentController::class, 'store'])->name('departments.store');
    // 部署詳細
    Route::get('/departments/{department}', [DepartmentController::class, 'show'])->name('departments.show');
    // 部署編集
    Route::get('/departments/{department}/edit', [DepartmentController::class, 'edit'])->name('departments.edit');
    // 部署削除
    Route::delete('/departments/{department}', [DepartmentController::class, 'destroy'])->name('departments.destroy');
    // 役職一覧
    Route::get('/positions', [\App\Http\Controllers\PositionController::class, 'index'])->name('positions.index');
    // 役職新規作成
    Route::get('/positions/create', [\App\Http\Controllers\PositionController::class, 'create'])->name('positions.create');
    // 役職登録（POST）
    Route::post('/positions', [\App\Http\Controllers\PositionController::class, 'store'])->name('positions.store');
    // 役職詳細
    Route::get('/positions/{position}', [\App\Http\Controllers\PositionController::class, 'show'])->name('positions.show');
    // 役職編集
    Route::get('/positions/{position}/edit', [\App\Http\Controllers\PositionController::class, 'edit'])->name('positions.edit');
    // 役職削除
    Route::delete('/positions/{position}', [\App\Http\Controllers\PositionController::class, 'destroy'])->name('positions.destroy');
    // 写真管理
    Route::get('/photos', [\App\Http\Controllers\PhotoController::class, 'index'])->name('photos.index');
    // 問題のある写真
    Route::get('/photos/missing', [\App\Http\Controllers\PhotoController::class, 'missing'])->name('photos.missing');
    // 写真アップロード
    Route::get('/photos/create', [\App\Http\Controllers\PhotoController::class, 'create'])->name('photos.create');
    // 写真保存
    Route::post('/photos', [\App\Http\Controllers\PhotoController::class, 'store'])->name('photos.store');
    // 写真詳細
    Route::get('/photos/{photo}', [\App\Http\Controllers\PhotoController::class, 'show'])->name('photos.show');
    // 写真編集
    Route::get('/photos/{photo}/edit', [\App\Http\Controllers\PhotoController::class, 'edit'])->name('photos.edit');
    // 写真削除
    Route::delete('/photos/{photo}', [\App\Http\Controllers\PhotoController::class, 'destroy'])->name('photos.destroy');
    // 写真更新
    Route::put('/photos/{photo}', [\App\Http\Controllers\PhotoController::class, 'update'])->name('photos.update');
    Route::patch('/photos/{photo}', [\App\Http\Controllers\PhotoController::class, 'update']);
    // イベント一覧・登録・編集・削除
    // イベント一覧表示
    Route::get('/events', [EventController::class, 'index'])->name('events.index');
    Route::resource('events', EventController::class);
    Route::resource('teams', App\Http\Controllers\TeamController::class);
});

// ホームページ
Route::get('/home', function () {
    return view('home');
})->name('home');

Route::get('/laravel', function () {
    return view('laravel'); // 必要に応じて専用ビューに変更可
})->name('laravel');

Route::get('/wordpress', function () {
    return view('wordpress'); // 必要に応じて専用ビューに変更可
})->name('wordpress');

Route::get('/websystem', function () {
    return view('websystem'); // 必要に応じて専用ビューに変更可
})->name('websystem');

// Breezeの認証ルート（必要に応じて追加）
require __DIR__.'/auth.php';
