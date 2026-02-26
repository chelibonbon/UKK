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
        Schema::table('alat_motors', function (Blueprint $table) {
            $table->integer('available')->default(0)->after('stock');
        });
        
        // Update existing records
        \DB::statement('UPDATE alat_motors SET available = stock WHERE available = 0');
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('alat_motors', function (Blueprint $table) {
            $table->dropColumn('available');
        });
    }
};
