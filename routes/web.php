<?php

use Illuminate\Support\Facades\Route;
use \App\Http\Controllers\ListController;
use \App\Http\Controllers\AddController;
use \App\Http\Controllers\DeleteController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/


Route::get('/{any}', function () {
    return view('index'); // Рендерим Vue-приложение
})->where('any', '^(?!api).*$'); // Всё, кроме /api
