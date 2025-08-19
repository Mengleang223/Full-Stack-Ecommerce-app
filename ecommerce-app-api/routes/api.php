<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route; 
use App\Http\Controllers\AuthController;
use Illuminate\Support\Facades\Auth;
use App\Models\User;
use Illuminate\Validation\ValidationException;
use Illuminate\Support\Facades\Hash; 
use App\Http\Controllers\CategoryController;
use App\Http\Controllers\ProductController;
use App\Http\Controllers\CardController;
use App\Http\Controllers\AddressController;
use App\Http\Controllers\OrderController;
Route::get('/user', function (Request $request) {
    return $request->user();
})->middleware('auth:sanctum');
Route::post('register',[AuthController::class,'register']);
Route::post('login',[AuthController::class,'login']);
Route::post('logout',[AuthController::class,'logout'])->middleware('auth:sanctum');
Route::post('deleteaccount',[AuthController::class,'deleteaccount'])->middleware('auth:sanctum');
Route::post('resetpassword',[AuthController::class,'resetpassword'])->middleware('auth:sanctum');
Route::get('products',[ProductController::class,'index']);
Route::post('products',[ProductController::class,'store']);
Route::middleware('auth:sanctum')->group(function(){
    Route::apiResource('categories',CategoryController::class);
   
 
    Route::get('products-by-category-cate/{id}', [ProductController::class, 'getProductsByCategory']);
    Route::get('search-products',[ProductController::class,'search']);
    Route::get('view-cart',[CardController::class,'viewCart']);
    Route::post('add-to-cart',[CardController::class,'addToCart']);
    Route::post('remove-from-cart/{productId}',[CardController::class,'removeFromCart']);
    Route::get('addresses',[AddressController::class,'index']);
    Route::post('addresses',[AddressController::class,'store']);
    Route::put('addresses/{id}',[AddressController::class,'update']);
    Route::delete('addresses/{id}',[AddressController::class,'delete']);
    //route checkout
    Route::post('checkout',[OrderController::class,'checkout']);
    Route::get('orders',[OrderController::class,'index']);
});


