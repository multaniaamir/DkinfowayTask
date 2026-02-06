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
        Schema::create('stocks', function (Blueprint $table) {
        $table->id();
        $table->integer('stock_no')->unique();
        $table->string('item_code');
        $table->string('item_name');
        $table->integer('quantity');
        $table->string('location');
        $table->foreignId('store_branch_id')->constrained();
        $table->date('in_stock_date');
        $table->enum('status', ['Pending', 'In-Stock'])->default('Pending');
        $table->timestamps();
    });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('stocks');
    }
};
