<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use App\Models\Order;
use Illuminate\Http\Request;


class SellerDashboardController extends Controller
{
    public function index(Request $request)
{
    $sellerId = auth()->id();

    // Seller's products
    $products = Product::where(
        'seller_id',
        $sellerId
    )->count();

    // Orders containing this seller's products
    $orders = Order::whereHas(
        'items.product',
        function ($query) use ($sellerId) {
            $query->where('seller_id', $sellerId);
        }
    )->count();

    // Pending orders
    $pendingOrders = Order::where(
        'status',
        'pending'
    )->whereHas(
        'items.product',
        function ($query) use ($sellerId) {
            $query->where('seller_id', $sellerId);
        }
    )->count();

    // Completed orders
    $completedOrders = Order::where(
        'status',
        'delivered'
    )->whereHas(
        'items.product',
        function ($query) use ($sellerId) {
            $query->where('seller_id', $sellerId);
        }
    )->count();

    // Total sales for this seller
    $sales = 0;

    $deliveredOrders = Order::where(
        'status',
        'delivered'
    )->with('items.product')
     ->get();

    foreach ($deliveredOrders as $order) {
        foreach ($order->items as $item) {
            if (
                $item->product &&
                $item->product->seller_id == $sellerId
            ) {
                $sales += $item->price * $item->quantity;
            }
        }
    }

    // Seller's low-stock products
    $lowStock = Product::where(
        'seller_id',
        $sellerId
    )->where(
        'stock',
        '<=',
        5
    )->get();

    // Recent orders containing seller's products
    $recentOrders = Order::whereHas(
        'items.product',
        function ($query) use ($sellerId) {
            $query->where('seller_id', $sellerId);
        }
    )->latest()
     ->take(5)
     ->get();

    return response()->json([
        "total_products"   => $products,
        "total_orders"     => $orders,
        "pending_orders"   => $pendingOrders,
        "completed_orders" => $completedOrders,
        "total_sales"      => $sales,
        "low_stock"        => $lowStock,
        "recent_orders"    => $recentOrders,
    ]);
}
}