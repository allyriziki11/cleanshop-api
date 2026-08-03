<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;

class SellerInventoryController extends Controller
{
    /**
     * Display seller inventory
     */
    public function index()
{
    $sellerId = auth()->id();
    $products = Product::where(
        'seller_id',
        $sellerId
    )
    ->with('category')
    ->latest()
    ->get();
    return response()->json([
        'total_products'=>$products->count(),
        'total_stock'=>$products->sum('stock'),
        'low_stock'=>$products
            ->where('stock','<=',5)
            ->count(),
        'products'=>$products
    ]);
}
    /**
     * Low stock products
     */
    public function lowStock()
    {
        $sellerId = auth()->id();
        $products = Product::where(
            'seller_id',
            $sellerId
        )
        ->where(
            'stock',
            '<=',
            5
        )
        ->get();
        return response()->json([
            'low_stock'=>$products
        ]);
    }

    //update stock
    public function updateStock(
    Request $request,
    Product $product
)
{
    $request->validate([
        'stock'=>'required|integer|min:0'
    ]);

    if(
        $product->seller_id != auth()->id()
    ){
        return response()->json([
            'message'=>'Unauthorized'
        ],403);
    }

    $product->update([
        'stock'=>$request->stock
    ]);
    return response()->json([
        'message'=>'Stock updated',
        'product'=>$product
    ]);
}
}

