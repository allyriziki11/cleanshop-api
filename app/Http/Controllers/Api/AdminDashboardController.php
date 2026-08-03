<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\User;
use App\Models\Product;
use App\Models\Category;
use App\Models\Order;
use Illuminate\Http\Request;

class AdminDashboardController extends Controller
{
    public function index()
    {
        // Users statistics
        $totalUsers = User::count();
        $totalSellers = User::where(
            'role',
            'seller'
        )->count();
        $totalCustomers = User::where(
            'role',
            'customer'
        )->count();

        // Product statistics
        $totalProducts = Product::count();
        $totalCategories = Category::count();
        // Order statistics
        $totalOrders = Order::count();
        $pendingOrders = Order::where(
            'status',
            'pending'
        )->count();
        $deliveredOrders = Order::where(
            'status',
            'delivered'
        )->count();

        // Revenue calculation
        $totalSales = 0;
        $orders = Order::where(
            'status',
            'delivered'
        )
        ->with('items')
        ->get();

        foreach($orders as $order)
        {
            foreach($order->items as $item)
            {
                $totalSales += 
                    $item->price *
                    $item->quantity;
            }
        }

        return response()->json([
            'users'=>[
                'total'=>$totalUsers,
                'sellers'=>$totalSellers,
                'customers'=>$totalCustomers
            ],

            'products'=>[
                'total'=>$totalProducts,
                'categories'=>$totalCategories
            ],

            'orders'=>[
                'total'=>$totalOrders,
                'pending'=>$pendingOrders,
                'delivered'=>$deliveredOrders
            ],
            'total_sales'=>$totalSales
        ]);
    }
}