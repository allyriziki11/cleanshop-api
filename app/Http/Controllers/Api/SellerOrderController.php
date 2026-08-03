<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;

class SellerOrderController extends Controller
{

    /**
     * Get only orders containing seller products
     */
    public function index()
    {
        $sellerId = auth()->id();


        $orders = Order::whereHas(
            'items.product',
            function ($query) use ($sellerId) {

                $query->where(
                    'seller_id',
                    $sellerId
                );

            }
        )
        ->with([
            'user',
            'payment',
            'items.product'
        ])
        ->latest()
        ->get();


        return response()->json([
            'orders'=>$orders
        ]);
    }



    /**
     * View single seller order
     */
    public function show(Order $order)
    {

        $sellerId = auth()->id();


        $order = Order::where('id',$order->id)
        ->whereHas(
            'items.product',
            function($query) use ($sellerId){

                $query->where(
                    'seller_id',
                    $sellerId
                );

            }
        )
        ->with([
            'user',
            'items.product'
        ])
        ->first();



        if(!$order){

            return response()->json([
                'message'=>'Order not found'
            ],404);

        }



        return response()->json([

            'order'=>$order

        ]);

    }




    /**
     * Update seller order status
     */
    public function updateStatus( Request $request,  Order $order)
    {
        $request->validate([
            'status'=>['required','in:processing,shipped,delivered'] ]);

            if(!in_array($order->status,['paid','processing','shipped'])){
        return response()->json([
            'message'=>'Invalid order state.'
        ],422);
    }

        $order->update(['status' => $request->status]);

    return response()->json([
        'message' => 'Order status updated.',
        'order' => $order
    ]);
        $sellerId = auth()->id();

        // Check ownership
        $allowed = Order::where('id',$order->id)
        ->whereHas(
            'items.product',
            function($query) use ($sellerId){
                $query->where(
                    'seller_id',
                    $sellerId
                );
            }
        )
        ->exists();

        if(!$allowed){
            return response()->json([
                'message'=>'Unauthorized order access'
            ],403);
        }

        $order->update([
            'status'=>$request->status
        ]);
        return response()->json([
            'message'=>'Status updated successfully',
            'order'=>$order
        ]);
    }
}