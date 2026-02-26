<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Pengembalian extends Model
{
    use HasFactory;

    protected $fillable = [
        'peminjaman_id',
        'tanggal_pengembalian',
        'late_days',
        'late_fee',
        'notes',
        'processed_by',
    ];

    protected $casts = [
        'tanggal_pengembalian' => 'datetime:Y-m-d H:i:s',
        'late_days' => 'integer',
        'late_fee' => 'decimal:2',
    ];

    public function peminjaman()
    {
        return $this->belongsTo(Peminjaman::class);
    }

    public function processedBy()
    {
        return $this->belongsTo(User::class, 'processed_by');
    }

    public function calculateTotalPayment()
    {
        return $this->late_fee; // Hanya denda keterlambatan
    }

}
