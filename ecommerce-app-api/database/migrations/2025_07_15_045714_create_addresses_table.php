<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('addresses', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->constrained()->onDelete('cascade');
            $table->string('recipient_name');
            $table->string('line1');
            $table->string('line2');
            $table->string('city');
            $table->string('state');
            $table->integer('postal_code');
            $table->string('country');
            $table->string('phone');                                                                                                                                                                                                    
            $table->boolean('is_default');
            $table->string('latitude', 10, 8);                                                                                                                                                                                                                                                                                              
            $table->string('longitude', 11, 8);
            $table->string('place_id')->nullable();                                                                                                                                                                                                                                                                                             
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('addresses');
    }
};
