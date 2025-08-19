<?php

namespace App\Models;

use App\Models\Cart;
use App\Models\User;
use App\Models\OrderItem;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Order extends Model
{
    /** @use HasFactory<\Database\Factories\OrderFactory> */
    use HasFactory;
    protected $fillable = [
        'user_id',
        'cart_id',
        'order_status',
        'total_amount',
        'shipping_address',
        'payment_method',
        'payment_status',
    ];
    public function item(){
        return $this ->hasMany(OrderItem::class);
    }
    public function cart(){
        return $this->belongsTo(Cart::class,'cart_id');
    }
    public function user(){
        return $this->belongsTo(User::class);
    }
}
