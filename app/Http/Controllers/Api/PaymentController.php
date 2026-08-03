<?php

namespace App\Http\Controllers\Api;

use App\Models\Payment;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

use App\Models\Order;

class PaymentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        //
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
{
    $validated = $request->validate([
        'order_id'=>'required|exists:orders,id',
        'payment_method'=>'required|string',
        'transaction_reference'=>'required|unique:payments',
        'amount'=>'required|numeric|min:1',
        'proof_image'=>'nullable|image|max:2048'
    ]);

    $image = null;
    if($request->hasFile('proof_image')){
        $image = $request
            ->file('proof_image')
            ->store('payments','public');
    }
//check for payment done by the same user
    $order = Order::findOrFail($validated['order_id']);

if ($order->user_id != $request->user()->id) {
    return response()->json([
        'message' => 'Unauthorized order.'
    ], 403);
}

//check if payment already submitted
if ($order->payment) {
    return response()->json([
        'message' => 'Payment already submitted.'
    ], 422);
}
//create new payment
    $payment = Payment::create([
        'order_id'=>$validated['order_id'],
        'user_id'=>$request->user()->id,
        'payment_method'=>$validated['payment_method'],
        'transaction_reference'=>$validated['transaction_reference'],
        'amount'=>$validated['amount'],
        'proof_image'=>$image,
        'status'=>'pending'

    ]);

    return response()->json([
        'message'=>'Payment submitted successfully',
        'payment'=>$payment
    ],201);
}

//payment history controller
public function history(Request $request)
{
    $payments = Payment::where(
            'user_id',
            $request->user()->id
        )
        ->with('order')
        ->latest()
        ->get();

    return response()->json([
        'payments'=>$payments
    ]);
}

//approve payment
public function approve($id)
{
    $payment = Payment::findOrFail($id);

    $payment->update([
        'status'=>'approved',
        'verified_by'=>auth()->id(),
        'verified_at'=>now()
    ]);


    $order = Order::find($payment->order_id);

    $order->update([
        'status'=>'confirmed'
    ]);


    return response()->json([
        'message'=>'Payment approved successfully'
    ]);
}

    /**
     * Display the specified resource.
     */
    public function show(Payment $payment)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Payment $payment)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Payment $payment)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Payment $payment)
    {
        //
    }
}
