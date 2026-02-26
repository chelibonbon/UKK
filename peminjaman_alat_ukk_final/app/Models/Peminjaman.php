<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Peminjaman extends Model
{
    use HasFactory;

    protected $fillable = [
        'code',
        'user_id',
        'alat_motor_id',
        'tanggal_pinjam',
        'tanggal_kembali',
        'tanggal_pengembalian',
        'status',
        'late_fee',
        'notes',
        'approved_by',
        'approved_at',
    ];

    protected static function boot()
    {
        parent::boot();

        // Trigger when peminjaman status is updated to borrowed
        static::updated(function ($peminjaman) {
            $originalStatus = $peminjaman->getOriginal('status');
            $newStatus = $peminjaman->status;

            // Only decrement stock when status changes to borrowed
            if ($originalStatus !== 'borrowed' && $newStatus === 'borrowed') {
                $peminjaman->alatMotor->decrement('stock');
            }
            // Increment stock when status changes from borrowed to returned or rejected
            elseif ($originalStatus === 'borrowed' && in_array($newStatus, ['returned', 'rejected'])) {
                $peminjaman->alatMotor->increment('stock');
            }
        });

        // Trigger when peminjaman with borrowed status is deleted
        static::deleted(function ($peminjaman) {
            if ($peminjaman->status === 'borrowed') {
                $peminjaman->alatMotor->increment('stock');
            }
        });
    }

    protected $casts = [
        'tanggal_pinjam' => 'datetime:Y-m-d',
        'tanggal_kembali' => 'datetime:Y-m-d',
        'tanggal_pengembalian' => 'datetime:Y-m-d H:i:s',
        'approved_at' => 'datetime:Y-m-d H:i:s',
        'late_fee' => 'decimal:2',
    ];

    public function user()
    {
        return $this->belongsTo(User::class);
    }

    public function alatMotor()
    {
        return $this->belongsTo(AlatMotor::class);
    }

    public function approvedBy()
    {
        return $this->belongsTo(User::class, 'approved_by');
    }

    public function calculateDays()
    {
        return $this->tanggal_pinjam->diffInDays($this->tanggal_kembali) + 1;
    }

    public function calculateLateDays()
    {
        if (!$this->tanggal_pengembalian) {
            return 0;
        }
        
        $lateDays = $this->tanggal_kembali->diffInDays($this->tanggal_pengembalian);
        return max(0, $lateDays);
    }

    public function approve($approvedBy)
    {
        $this->status = 'approved';
        $this->approved_by = $approvedBy;
        $this->approved_at = now();
        $this->save();
        
        // Load alatMotor relationship for stock calculation
        $this->load('alatMotor');
    }

    public function return()
    {
        $this->status = 'returned';
        $this->tanggal_pengembalian = now();
        
        $lateDays = $this->calculateLateDays();
        if ($lateDays > 0) {
            $this->late_fee = $this->alatMotor->calculateLateFee($lateDays);
        }
        
        $this->save();
        
        // Load alatMotor relationship for stock calculation
        $this->load('alatMotor');
    }

    public function pengembalian()
    {
        return $this->hasOne(Pengembalian::class);
    }

    public function getDurationAttribute()
    {
        return $this->tanggal_pinjam->diffInDays($this->tanggal_kembali) + 1;
    }

    public function reject()
    {
        $this->status = 'rejected';
        $this->save();
        
        // Load alatMotor relationship for stock calculation
        $this->load('alatMotor');
    }

    public function calculateDaysLate()
    {
        if ($this->tanggal_pengembalian) {
            return max(0, $this->tanggal_pengembalian->diffInDays($this->tanggal_kembali));
        }
        
        return max(0, now()->diffInDays($this->tanggal_kembali));
    }

    public function calculateLateFee()
    {
        $daysLate = $this->calculateDaysLate();
        return $daysLate * $this->alatMotor->late_fee_per_day;
    }
}
