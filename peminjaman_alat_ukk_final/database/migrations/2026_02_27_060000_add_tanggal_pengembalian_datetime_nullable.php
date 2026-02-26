<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('peminjamen', function (Blueprint $table) {
            // Ubah tanggal_pengembalian dari date ke datetime
            $table->dateTime('tanggal_pengembalian')->nullable()->change();
        });
        
        Schema::table('pengembalians', function (Blueprint $table) {
            // Ubah tanggal_pengembalian dari date ke datetime
            $table->dateTime('tanggal_pengembalian')->nullable()->change();
        });
    }

    public function down(): void
    {
        Schema::table('peminjamen', function (Blueprint $table) {
            $table->date('tanggal_pengembalian')->nullable()->change();
        });
        
        Schema::table('pengembalians', function (Blueprint $table) {
            $table->date('tanggal_pengembalian')->change();
        });
    }
};
