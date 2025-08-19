<?php

namespace App\Http\Controllers;

use App\Models\Card;
use App\Models\Order;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use App\Models\OrderItem;
class OrderController extends Controller
{

    public function checkout(Request $request){
        $cart = Card::where('user_id', Auth::id())->where('status','active')->first();
        if(!$cart){
            return response()->json([
                'message' => 'No active cart found.'
            ],404);
        }
        $totalAmount = $cart->items->sum(fn($item) => $item->quantity * $item->price);
        $order = Order::create([
            'user_id' => Auth::id(),
            'cart_id' => $cart->id,
            'order_status' => 'Pending',
            'total_amount' => $totalAmount,
        ]);
        foreach ($cart->items as $item) {
            OrderItem::create([
                'order_id' => $order->id,
                'product_id' => $item->product_id,
                'quantity' => $item->quantity,
                'price' => $item->price,
            ]);
        }
        $cart->status = 'Completed';
        $cart->save();
        return response()->json([
            'message' => 'Order created successfully.',
            'order' => $order
        ],201);
    }
    public function index(){ 
        $orders = Order::where('user_id', Auth::id())->with('cart.items.product')->get();
        return response()->json($orders);
    }
}
