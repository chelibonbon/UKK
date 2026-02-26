<?php

namespace Database\Seeders;

use App\Models\Pengembalian;
use App\Models\Peminjaman;
use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Carbon\Carbon;

class PengembalianSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $returnedPeminjamen = Peminjaman::whereIn('status', ['returned', 'returned_request'])->get();

        foreach ($returnedPeminjamen as $peminjaman) {
            $tanggalPengembalian = $peminjaman->tanggal_pengembalian 
                ? Carbon::parse($peminjaman->tanggal_pengembalian) 
                : Carbon::parse($peminjaman->tanggal_pinjam)->addDays(rand(1, 20));

            $lateDays = $tanggalPengembalian->gt(Carbon::parse($peminjaman->tanggal_kembali)) 
                ? $tanggalPengembalian->diffInDays(Carbon::parse($peminjaman->tanggal_kembali)) 
                : 0;

            Pengembalian::create([
                'peminjaman_id' => $peminjaman->id,
                'tanggal_pengembalian' => $tanggalPengembalian,
                'late_days' => $lateDays,
                'late_fee' => $lateDays * $peminjaman->alatMotor->late_fee_per_day,
                'notes' => "Pengembalian notes for {$peminjaman->code}",
                'processed_by' => User::where('role', 'petugas')->inRandomOrder()->first()->id,
            ]);
        }

        // Add additional pengembalian data to reach 100
        $additionalCount = 100 - Pengembalian::count();
        $peminjamen = Peminjaman::whereNotIn('id', Pengembalian::pluck('peminjaman_id'))->get();
        
        for ($i = 1; $i <= $additionalCount; $i++) {
            if ($peminjamen->isEmpty()) break;
            
            $peminjaman = $peminjamen->pop();
            $tanggalPengembalian = Carbon::parse($peminjaman->tanggal_pinjam)->addDays(rand(1, 30));
            
            $lateDays = $tanggalPengembalian->gt(Carbon::parse($peminjaman->tanggal_kembali)) 
                ? $tanggalPengembalian->diffInDays(Carbon::parse($peminjaman->tanggal_kembali)) 
                : 0;

            Pengembalian::create([
                'peminjaman_id' => $peminjaman->id,
                'tanggal_pengembalian' => $tanggalPengembalian,
                'late_days' => $lateDays,
                'late_fee' => $lateDays * $peminjaman->alatMotor->late_fee_per_day,
                'notes' => "Additional pengembalian {$i} for {$peminjaman->code}",
                'processed_by' => User::where('role', 'petugas')->inRandomOrder()->first()->id,
            ]);
        }
    }
}
