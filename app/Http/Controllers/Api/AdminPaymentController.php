<?php

namespace App\Http\Controllers\Api;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use App\Models\Payment;

class AdminPaymentController extends Controller
{
    public function index()
    {
        $payments = Payment::with([
            'customer',
            'order'
        ])
        ->latest()
        ->get();

        return response()->json([
            'payments' => $payments
        ]);
    }

    //payment details
    public function show(Payment $payment)
{
    $payment->load([
        'customer',
        'order',
        'verifier'
    ]);

    return response()->json([
        'payment' => $payment
    ]);
}

//approve payment


public function approve(Request $request, Payment $payment)
{
    if ($payment->status != 'pending') {
    return response()->json([
        'message' => 'This payment has already been processed.'
    ], 422);
}
    $payment->update([
        'status' => 'approved',
        'verified_by' => $request->user()->id,
        'verified_at' => now()
    ]);

    $payment->order->update([
        'status' => 'confirmed'
    ]);

    return response()->json([
        'message' => 'Payment approved successfully',
        'payment' => $payment->fresh()
    ]);
}

//reject payment
public function reject(Request $request, Payment $payment)
{
    if ($payment->status != 'pending') {
    return response()->json([
        'message' => 'This payment has already been processed.'
    ], 422);
}
    $request->validate([
        'notes' => 'nullable|string'
    ]);
    $payment->update([
        'status' => 'rejected',
        'verified_by' => $request->user()->id,
        'verified_at' => now(),
        'notes' => $request->notes
    ]);
    $payment->order->update([
        'status' => 'cancelled'
    ]);

    return response()->json([
        'message' => 'Payment rejected',
        'payment' => $payment->fresh()
    ]);
}
}