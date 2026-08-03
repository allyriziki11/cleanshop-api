<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Order;

class AdminOrderController extends Controller
{
//view all orders    
public function index()
    {

        $orders=Order::with([
    'user',
    'items.product',
    'payment'
])
->latest()
->get();


        return response()->json([
            'orders'=>$orders
        ]);

    }

    //update order status
    public function updateStatus(Request $request, Order $order)
{

    $request->validate([
        'status'=>'required|in:
        pending,confirmed,processing,shipped,completed,cancelled'
    ]);


    $order->update([
        'status'=>$request->status
    ]);


    return response()->json([

        'message'=>'Order status updated successfully',

        'order'=>$order

    ]);

}



}
