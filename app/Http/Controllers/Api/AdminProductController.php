<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Product;
use Illuminate\Http\Request;

class AdminProductController extends Controller
{
    /**
     * Display all products
     */
    public function index(Request $request)
{
    $query = Product::with([
        'category',
        'seller'
    ]);

    if ($request->filled('search')) {
        $search = $request->search;
        $query->where(function ($q) use ($search) {
            $q->where('name', 'like', "%{$search}%")
              ->orWhere('description', 'like', "%{$search}%")
              ->orWhereHas('category', function ($c) use ($search) {
                  $c->where('name', 'like', "%{$search}%");
              })
              ->orWhereHas('seller', function ($s) use ($search) {
                  $s->where('name', 'like', "%{$search}%");
              });
        });
    }

    return response()->json([
        "products" => $query
            ->latest()
            ->paginate(10)
    ]);
}

    /**
     * View single product
     */
    public function show(Product $product)
    {
        $product->load([
            'category',
            'seller'
        ]);

        return response()->json([
            'product'=>$product
        ]);
    }

    /**
     * Update product
     */
    public function update(
        Request $request,
        Product $product
    )
    {
        $request->validate([
            'name'=>'required|string',
            'description'=>'nullable|string',
            'price'=>'required|numeric',
            'stock'=>'required|integer|min:0',
            'category_id'=>'required|exists:categories,id',
            'seller_id'=>'nullable|exists:users,id'
        ]);

        $product->update([
            'name'=>$request->name,
            'description'=>$request->description,
            'price'=>$request->price,
            'stock'=>$request->stock,
            'category_id'=>$request->category_id
        ]);

        return response()->json([
            'message'=>'Product updated successfully',
            'product'=>$product
        ]);
    }

    /**
     * Delete product
     */
    public function destroy(Product $product)
    {
        $product->delete();

        return response()->json([
            'message'=>'Product deleted successfully'
        ]);
    }
}