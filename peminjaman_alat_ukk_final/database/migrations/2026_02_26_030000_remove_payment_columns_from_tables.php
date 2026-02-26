<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('alat_motors', function (Blueprint $table) {
            $table->dropColumn(['available', 'daily_rate']);
        });
        
        Schema::table('peminjamen', function (Blueprint $table) {
            $table->dropColumn(['total_cost', 'total_payment']);
        });
        
        Schema::table('pengembalians', function (Blueprint $table) {
            $table->dropColumn('total_payment');
        });
    }

    public function down(): void
    {
        Schema::table('alat_motors', function (Blueprint $table) {
            $table->integer('available')->default(1);
            $table->decimal('daily_rate', 10, 2);
        });
        
        Schema::table('peminjamen', function (Blueprint $table) {
            $table->decimal('total_cost', 10, 2);
            $table->decimal('total_payment', 10, 2)->default(0);
        });
        
        Schema::table('pengembalians', function (Blueprint $table) {
            $table->decimal('total_payment', 10, 2);
        });
    }
};
