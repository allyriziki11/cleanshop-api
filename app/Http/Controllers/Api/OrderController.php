<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Order;
use App\Models\OrderItem;
use Illuminate\Support\Facades\DB;

class OrderController extends Controller
{
    // Checkout
   public function checkout(Request $request)
{
    $user = $request->user();
    $cart = $user->cart()
        ->with('items.product')
        ->first();
    if (!$cart || $cart->items->isEmpty()) {
        return response()->json([
            'message'=>'Your cart is empty.'
        ],400);
    }

    DB::beginTransaction();

    try {
        $total = 0;
        // Create order first
        $order = Order::create([
            'user_id'=>$user->id,
            'total_amount'=>0,
            'status'=>'pending',
        ]);

        foreach($cart->items as $item)
        {
            $product = $item->product;

            // Check stock
            if($product->stock < $item->quantity)
            {
                DB::rollBack();
                return response()->json([
                    'message'=>'Insufficient stock for '.$product->name
                ],400);
            }

            // calculate subtotal
            $subtotal = $product->price * $item->quantity;
            $total += $subtotal;

            // create order item
            OrderItem::create([
                'order_id'=>$order->id,
                'product_id'=>$product->id,
                'quantity'=>$item->quantity,
                'price'=>$product->price,
            ]);

            // reduce stock
            $product->decrement(
                'stock',
                $item->quantity
            );
        }

        // update total
        $order->update([
            'total_amount'=>$total,
        ]);

        // clear cart
        $cart->items()->delete();
        DB::commit();
        return response()->json([
            'message'=>'Order placed successfully.',
            'order'=>$order->load('items.product'),
        ],201);
    } catch(\Exception $e){
        DB::rollBack();
        return response()->json([
            'message'=>$e->getMessage(),
        ],500);
    }
}

public function index(Request $request)
{
    $orders = $request->user()
                      ->orders()
                      ->with('items.product')
                      ->latest()
                      ->get();


    return response()->json([
        'orders' => $orders
    ]);
}

/*public function show(Order $order)
{
    return response()->json(
        $order->load('items.product')
    );
}*/

public function show(Request $request, $id)
{
    $order = $request->user()
                     ->orders()
                     ->with('items.product')
                     ->findOrFail($id);


    return response()->json([
        'order'=>$order
    ]);
}

}
