<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AlatMotor extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'code',
        'kategori_id',
        'description',
        'stock',
        'late_fee_per_day',
        'image',
        'status',
    ];

    protected $casts = [
        'late_fee_per_day' => 'decimal:2',
    ];

    public function kategori()
    {
        return $this->belongsTo(Kategori::class);
    }

    public function peminjamen()
    {
        return $this->hasMany(Peminjaman::class);
    }

    public function isAvailable()
    {
        return $this->status === 'available' && $this->stock > 0;
    }

    public function calculateLateFee($days)
    {
        return $this->late_fee_per_day * $days;
    }
}
