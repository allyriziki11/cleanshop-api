<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Cart;
use App\Models\CartItem;
use App\Models\Product;

class CartController extends Controller
{
    public function index(Request $request)
{
    $cart = $request->user()
                    ->cart()
                    ->with('items.product')
                    ->first();


    if (!$cart) {
        return response()->json([
            'message' => 'Cart is empty.',
            'items' => [],
            'total' => 0
        ]);
    }


    $items = $cart->items->map(function($item){

        return [
            'id' => $item->id,

            'product_id' => $item->product_id,

            'name' => $item->product->name,

            'price' => $item->product->price,

            'quantity' => $item->quantity,

            'subtotal' => $item->product->price * $item->quantity
        ];

    });


    $total = $items->sum('subtotal');


    return response()->json([

        'cart_id' => $cart->id,

        'items' => $items,

        'total' => $total

    ]);
}

    public function add(Request $request)
{
    $validated = $request->validate([
        'product_id' => 'required|exists:products,id',
        'quantity' => 'required|integer|min:1',
    ]);

    $cart = $request->user()->cart;

    if (!$cart) {
        $cart = Cart::create([
            'user_id' => $request->user()->id,
        ]);
    }

    $cartItem = $cart->items()
        ->where('product_id', $validated['product_id'])
        ->first();

    if ($cartItem) {
        $cartItem->increment('quantity', $validated['quantity']);
    } else {
        $cart->items()->create($validated);
    }

    return response()->json([
        'message' => 'Product added to cart successfully.'
    ], 201);
}
public function update(Request $request, $cartItem)
{
    $request->validate([
        'quantity' => 'required|integer|min:1'
    ]);


    $item = \App\Models\CartItem::findOrFail($cartItem);


    $item->update([
        'quantity' => $request->quantity
    ]);


    return response()->json([
        'message' => 'Cart updated successfully.',
        'item' => $item
    ]);
}

public function remove($cartItem)
{
    $item = CartItem::findOrFail($cartItem);

    $item->delete();

    return response()->json([
        'message' => 'Item removed from cart successfully.'
    ]);
}

public function clear(Request $request)
{
    $cart = $request->user()
                    ->cart()
                    ->first();

    if (!$cart) {
        return response()->json([
            'message' => 'Cart not found.'
        ], 404);
    }


    $cart->items()->delete();


    return response()->json([
        'message' => 'Cart cleared successfully.'
    ]);
}

}
