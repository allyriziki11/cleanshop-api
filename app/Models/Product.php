<?php

namespace App\Models;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Casts\Attribute;

class Product extends Model
{
    protected $fillable = [
    'category_id',
    'seller_id',
    'name',
    'description',
    'price',
    'stock',
    'image',
    ];
protected $casts = [
    'price' => 'integer',
];

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function cartItems()
{
    return $this->hasMany(CartItem::class);
}

public function orderItems()
{
    return $this->hasMany(OrderItem::class);
}

protected function image(): Attribute
{
    return Attribute::make(
        get: function ($value) {

            if(!$value){
                return null;
            }

            return asset('storage/'.$value);

        }
    );
}
protected static function boot()
{
    parent::boot();

    static::saving(function($product){

        if($product->stock < 0){

            $product->stock = 0;

        }

    });
}
public function seller()
{
    return $this->belongsTo(User::class,'seller_id');
}
public function reviews()
{
    return $this->hasMany(Review::class);
}
//send reviews
protected $appends = [
    'average_rating',
    'review_count'
];


public function getAverageRatingAttribute()
{
    return round(
        $this->reviews()->avg('rating') ?? 0,
        1
    );
}


public function getReviewCountAttribute()
{
    return $this->reviews()->count();
}

}
