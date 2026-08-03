<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Payment extends Model
{
    protected $fillable = [
        'order_id',
        'user_id',
        'payment_method',
        'transaction_reference',
        'amount',
        'proof_image',
        'status',
        'verified_by',
        'verified_at',
        'notes'
    ];

    protected $casts = [
        'verified_at'=>'datetime'
    ];

    public function order()
    {
        return $this->belongsTo(Order::class);
    }

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function customer()
    {
        return $this->belongsTo(User::class,'user_id');
    }

    public function verifier()
    {
        return $this->belongsTo(User::class,'verified_by');
    } 
}
