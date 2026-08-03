<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\ProductController;
use App\Http\Controllers\Api\CategoryController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\CartController;
use App\Http\Controllers\Api\OrderController;
use App\Http\Controllers\Api\AdminOrderController;
use App\Http\Controllers\Api\SellerOrderController;
use App\Http\Controllers\Api\SellerDashboardController;
use App\Http\Controllers\Api\CustomerProfileController;
use App\Http\Controllers\Api\UserController;
use App\Http\Controllers\Api\SellerInventoryController;
use App\Http\Controllers\Api\AdminUserController;
use App\Http\Controllers\Api\AdminCategoryController;
use App\Http\Controllers\Api\AdminProductController;
use App\Http\Controllers\Api\AdminDashboardController;
use App\Http\Controllers\Api\PaymentController;
use App\Http\Controllers\Api\AdminPaymentController;
use App\Http\Controllers\Api\ReviewController;
use App\Http\Controllers\Api\Admin\AdminReportController;


// Public routes
Route::get('/products', [ProductController::class, 'index']);
Route::get('/products/{product}', [ProductController::class, 'show']);
Route::get('/categories', [CategoryController::class, 'index']);


// Protected routes
Route::middleware(['auth:sanctum', 'role:admin,seller'])->group(function () {
    Route::post('/products', [ProductController::class, 'store']);
    Route::put('/products/{product}', [ProductController::class, 'update']);
    Route::delete('/products/{product}', [ProductController::class, 'destroy']);

    Route::post(
    '/products/{id}/image',
    [ProductController::class,'uploadImage']
);

});


// Authentication test
Route::middleware('auth:sanctum')->get('/test-auth', function (Request $request) {
    return response()->json([
        'user' => $request->user()
    ]);
});

Route::post(
    '/register',
    [AuthController::class,'register']
);


Route::post(
    '/login',
    [AuthController::class,'login']
);

//user authentication
Route::middleware('auth:sanctum')->group(function(){
    Route::post(
        '/logout',
        [AuthController::class,'logout']
    );

    Route::get(
        '/user',
        [AuthController::class,'user']
    );

    Route::get('/cart', [CartController::class, 'index']);
    Route::post('/cart/add', [CartController::class, 'add']);
    Route::put('/cart/items/{cartItem}', [CartController::class, 'update']);
    Route::delete('/cart/items/{cartItem}', [CartController::class, 'remove']);
    Route::delete('/cart/clear', [CartController::class, 'clear']);

//cart API
Route::middleware('auth:sanctum')
->group(function(){

    Route::get(
        '/cart',
        [CartController::class,'index']
    );

});

//order routes
Route::middleware('auth:sanctum')
->group(function(){

    Route::post(
        '/orders/checkout',
        [OrderController::class,'checkout']
    );

    Route::get(
    '/orders',
    [OrderController::class,'index']
);

Route::get(
    '/orders/{id}',
    [OrderController::class,'show']
);

});

//payment
Route::middleware('auth:sanctum')->group(function () {
    Route::post(
        '/payments',
        [PaymentController::class,'store']
    );

});

//payment history
Route::middleware('auth:sanctum')->group(function(){
    Route::get(
        '/payments/history',
        [PaymentController::class,'history']
    );

});

Route::get('/orders', [OrderController::class, 'index']);
//Route::get('/orders/{order}', [OrderController::class, 'show']);
Route::post('/orders/checkout', [OrderController::class, 'checkout']);

//Reviews API routes
// Public route
Route::get(
    '/products/{product}/reviews',
    [ReviewController::class,'productReviews']
);

// Customer must login to submit review
Route::middleware('auth:sanctum')->group(function(){
    Route::post(
        '/reviews',
        [ReviewController::class,'store']
    );
});

Route::middleware('auth:sanctum')
->group(function(){

Route::get(
'/orders/{order}',
[OrderController::class,'show']
);
});

//Admin role in order management
Route::middleware([
    'auth:sanctum',
    'role:admin'
])
->group(function(){

    Route::get(
        '/admin/orders',
        [AdminOrderController::class,'index']
    );

    Route::put(
        '/admin/orders/{order}/status',
        [AdminOrderController::class,'updateStatus']
    );
});

//admin user management API
Route::middleware([
    'auth:sanctum',
    'role:admin'
])
->prefix('admin')
->group(function(){
    Route::get(
        '/users',
        [AdminUserController::class,'index']
    );
    Route::put(
        '/users/{user}/role',
        [AdminUserController::class,'updateRole']
    );
});

//admin manage product category API
Route::middleware([
    'auth:sanctum',
    'role:admin'
])
->prefix('admin')
->group(function(){

    // Users
    Route::get(
        '/users',
        [AdminUserController::class,'index']
    );

    Route::put(
        '/users/{user}/role',
        [AdminUserController::class,'updateRole']
    );

    // Categories
    Route::get(
        '/categories',
        [AdminCategoryController::class,'index']
    );

    Route::post(
        '/categories',
        [AdminCategoryController::class,'store']
    );

    Route::put(
        '/categories/{category}',
        [AdminCategoryController::class,'update']
    );

    Route::delete(
        '/categories/{category}',
        [AdminCategoryController::class,'destroy']
    );

    //admin manage products API
// Products
Route::get(
    '/products',
    [AdminProductController::class,'index']
);

Route::get(
    '/products/{product}',
    [AdminProductController::class,'show']
);

Route::put(
    '/products/{product}',
    [AdminProductController::class,'update']
);

Route::delete(
    '/products/{product}',
    [AdminProductController::class,'destroy']
);

//Admin Dashboard API
// Dashboard

Route::get(
    '/dashboard',
    [AdminDashboardController::class,'index']
);

});

//admin payment management API
Route::prefix('admin')->middleware([
    'auth:sanctum',
    'role:admin'
])->group(function () {
    Route::get('/payments', [AdminPaymentController::class, 'index']);
    Route::get('/payments/{payment}', [AdminPaymentController::class, 'show']);
    Route::put('/payments/{payment}/approve', [AdminPaymentController::class, 'approve']);
    Route::put('/payments/{payment}/reject', [AdminPaymentController::class, 'reject']);
});

Route::get(
        '/admin/reports/dashboard',
        [AdminReportController::class,'dashboard']
    );

});

//seller API
Route::middleware([
    'auth:sanctum',
    'role:seller'
])
->prefix('seller')
->group(function () {
    // Seller products
    Route::get(
        '/products',
        [ProductController::class,'sellerProducts']
    );

    // Seller inventory
    Route::get(
        '/inventory',
        [SellerInventoryController::class,'index']
    );
    Route::get(
        '/inventory/low-stock',
        [SellerInventoryController::class,'lowStock']
    );
    Route::put(
        '/inventory/{product}/stock',
        [SellerInventoryController::class,'updateStock']
    );
    // Seller orders
    Route::get(
        '/orders',
        [SellerOrderController::class,'index']
    );
    Route::get(
        '/orders/{order}',
        [SellerOrderController::class,'show']
    );
    Route::put(
        '/orders/{order}/status',
        [SellerOrderController::class,'updateStatus']
    );
    // Seller dashboard
    Route::get(
        '/dashboard',
        [SellerDashboardController::class,'index']
    );

    Route::put(
'/orders/{order}/status',
[SellerOrderController::class,
'updateStatus']
);

});

//customer update profile route
Route::middleware('auth:sanctum')
->group(function(){

    Route::get(
        '/customer/profile',
        [CustomerProfileController::class,'show']
    );

    Route::put(
        '/customer/profile',
        [CustomerProfileController::class,'update']
    );
});

//change customer password route
Route::middleware('auth:sanctum')
->put(
    '/customer/change-password',
    [UserController::class,'changePassword']
);

?>