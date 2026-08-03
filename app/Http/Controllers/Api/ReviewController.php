<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Review;

class ReviewController extends Controller
{
    //
    public function store(Request $request)
    {
        $validated = $request->validate([
            'product_id'=>'required|exists:products,id',
            'rating'=>'required|integer|min:1|max:5',
            'comment'=>'nullable|string|max:1000'
        ]);

        $review = Review::updateOrCreate(

            [
                'product_id'=>$validated['product_id'],
                'user_id'=>$request->user()->id
            ],

            [
                'rating'=>$validated['rating'],
                'comment'=>$validated['comment']
            ]
        );

        return response()->json([
            'message'=>'Review saved.',
            'review'=>$review
        ]);
    }

    public function productReviews($product)
    {
        return Review::with('user:id,name')
            ->where('product_id',$product)
            ->latest()
            ->get();
    }
}
