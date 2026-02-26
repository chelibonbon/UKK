<?php

namespace App\Http\Controllers;

use App\Models\User;
use App\Models\AlatMotor;
use App\Models\Peminjaman;
use App\Models\Pengembalian;
use App\Models\ActivityLog;
use App\Models\Kategori;

class PetugasController extends Controller
{
    public function dashboard()
    {
        $stats = [
            'total_peminjaman' => Peminjaman::count(),
            'total_pengembalian' => Pengembalian::count(),
            'active_peminjaman' => Peminjaman::where('status', 'borrowed')->count(),
            'pending_peminjaman' => Peminjaman::where('status', 'pending')->count(),
            'available_tools' => AlatMotor::where('status', 'available')->count(),
            'total_alat_motors' => AlatMotor::count(),
            'pending_pengembalian' => Pengembalian::whereNull('processed_by')->count(),
            'today_pengembalian' => Pengembalian::whereDate('tanggal_pengembalian', today())->count(),
        ];

        $recentActivities = ActivityLog::with('user')
            ->where('user_id', auth()->id())
            ->latest()
            ->take(10)
            ->get();

        $recentPeminjaman = Peminjaman::with(['user', 'alatMotor'])
            ->latest()
            ->take(5)
            ->get();

        $recentPengembalian = Pengembalian::with(['peminjaman.user', 'peminjaman.alatMotor', 'processedBy'])
            ->latest()
            ->take(5)
            ->get();

        return view('petugas.dashboard', compact('stats', 'recentActivities', 'recentPeminjaman', 'recentPengembalian'));
    }

}
