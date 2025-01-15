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


Route::redirect('/','/list' );

Route::get('/list/{id?}', [ListController::class, 'input'])->where('id', '\d+');

Route::get('/add/{id?}', [AddController::class, 'index'])->where('id', '\d+');

Route::post('/add/ph', [AddController::class, 'addData']);

Route::get('/delete/{id}/photo/{photo_id}', [DeleteController::class, 'deletePhoto']);
