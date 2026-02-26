<?php

namespace Database\Seeders;

use App\Models\Peminjaman;
use App\Models\User;
use App\Models\AlatMotor;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Carbon\Carbon;

class PeminjamanSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $peminjams = User::where('role', 'peminjam')->get();
        $alatMotors = AlatMotor::all();
        $statuses = ['pending', 'approved', 'borrowed', 'returned', 'returned_request', 'rejected'];

        for ($i = 1; $i <= 100; $i++) {
            $peminjam = $peminjams->random();
            $alatMotor = $alatMotors->random();
            $status = $statuses[array_rand($statuses)];
            
            $tanggalPinjam = Carbon::now()->subDays(rand(1, 60));
            $tanggalKembali = $tanggalPinjam->copy()->addDays(rand(1, 14));
            $tanggalPengembalian = null;

            if (in_array($status, ['returned', 'returned_request'])) {
                $tanggalPengembalian = $tanggalPinjam->copy()->addDays(rand(1, 20));
            }

            Peminjaman::create([
                'code' => 'PJ' . str_pad($i, 4, '0', STR_PAD_LEFT),
                'user_id' => $peminjam->id,
                'alat_motor_id' => $alatMotor->id,
                'tanggal_pinjam' => $tanggalPinjam->toDateString(),
                'tanggal_kembali' => $tanggalKembali->toDateString(),
                'tanggal_pengembalian' => $tanggalPengembalian,
                'status' => $status,
                'late_fee' => rand(0, 50000),
                'notes' => "Notes for peminjaman {$i}",
                'approved_by' => User::where('role', 'admin')->inRandomOrder()->first()->id,
                'approved_at' => $status !== 'pending' && $status !== 'rejected' ? $tanggalPinjam->copy()->addHours(rand(1, 24)) : null,
            ]);
        }
    }
}
