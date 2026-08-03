<?php

namespace App\Http\Controllers\Api\Admin;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Order;
use App\Models\User;
use App\Models\Payment;
use App\Models\OrderItem;
use Illuminate\Support\Facades\DB;

class AdminReportController extends Controller
{
    public function dashboard()
    {
        $totalProducts = Product::count();
        $totalCustomers = User::where(
            'role',
            'customer'
        )->count();
        $totalSellers = User::where(
            'role',
            'seller'
        )->count();

        $totalOrders = Order::count();
        $pendingOrders = Order::where(
            'status',
            'pending'
        )->count();

        $deliveredOrders = Order::where(
            'status',
            'delivered'
        )->count();

        $pendingPayments = Payment::where(
            'status',
            'pending'
        )->count();

        $totalRevenue = Payment::where(
            'status',
            'approved'
        )->sum('amount');
    //sales by month
        $sales = Payment::select(
            DB::raw("TO_CHAR(created_at, 'Mon') as month"),
            DB::raw("EXTRACT(MONTH FROM created_at) as month_no"),
            DB::raw("SUM(amount) as revenue")
            )
            ->where('status', 'approved')
            ->groupBy(
                DB::raw("TO_CHAR(created_at, 'Mon')"),
                DB::raw("EXTRACT(MONTH FROM created_at)")
                )
                ->orderBy('month_no')
                ->get();
        //top selling products
        $topProducts = OrderItem::select(
        'product_id',
        DB::raw('SUM(quantity) as sold')
         )
         ->with('product:id,name')
         ->groupBy('product_id')
         ->orderByDesc('sold')
         ->limit(5)
         ->get();
        //top sellers
        $topSellers = User::where('role','seller')
    ->withCount('products')
    ->withSum('products as stock','stock')
    ->limit(5)
    ->get();

    //recent orders
    $recentOrders = Order::with('user')
    ->latest()
    ->limit(5)
    ->get();

    //recent payments
    $recentPayments = Payment::with('user')
    ->latest()
    ->limit(5)
    ->get();

        return response()->json([
            "products"=>$totalProducts,
            "customers"=>$totalCustomers,
            "sellers"=>$totalSellers,
            "orders"=>$totalOrders,
            "pending_orders"=>$pendingOrders,
            "delivered_orders"=>$deliveredOrders,
            "pending_payments"=>$pendingPayments,
            "revenue"=>$totalRevenue,
            "sales"=>$sales,
            "top_products"=>$topProducts,
            "top_sellers"=>$topSellers,
            "recent_orders"=>$recentOrders,
            "recent_payments"=>$recentPayments
        ]);
    }
}