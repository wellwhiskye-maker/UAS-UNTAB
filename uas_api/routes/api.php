<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\MahasiswaController;
use App\Http\Controllers\DosenController;

//Login (tidak perlu token)
Route::post('/login', [AuthController::class, 'login']);

//route yang membutuhkan bearer token
Route::middleware('auth:sanctum')->group(function(){

    //Logout
    Route::post('/logout', [AuthController::class, 'logout']);

        // Data user yang sedang login
    Route::get('/user', function (Request $request) {
        return $request->user();
    });

    //Mahasiswa
    Route::get('/mahasiswa',[MahasiswaController::class, 'index']);
    Route::post('/mahasiswa', [MahasiswaController::class, 'store']);
    Route::put('/mahasiswa/{id}', [MahasiswaController::class, 'update']);
    Route::delete('/mahasiswa/{id}', [MahasiswaController::class, 'destroy']);

    //Dosen
    Route::get('/dosen', [DosenController::class, 'index']);
    Route::post('/dosen', [DosenController::class, 'store']);
    Route::put('/dosen/{id}', [DosenController::class, 'update']);
    Route::delete('/dosen/{id}', [DosenController::class, 'destroy']);
});