<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Cart extends Model
{
    use HasFactory;

    protected $fillable = [
        // Add your cart fields here, for example:
        'user_id',
        // 'total',
        // 'status',
    ];

    // Define relationships if needed, e.g.:
    // public function user() {
    //     return $this->belongsTo(User::class);
    // }
}
