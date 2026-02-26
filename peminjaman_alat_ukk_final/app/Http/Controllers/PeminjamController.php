<?php

namespace App\Http\Controllers;

use App\Models\AlatMotor;
use App\Models\Peminjaman;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class PeminjamController extends Controller
{
    public function dashboard()
    {
        $user = auth()->user();
        
        $stats = [
            'total_peminjaman' => $user->peminjamen()->count(),
            'active_peminjaman' => $user->peminjamen()->where('status', 'borrowed')->count(),
            'pending_peminjaman' => $user->peminjamen()->where('status', 'pending')->count(),
            'completed_peminjaman' => $user->peminjamen()->where('status', 'returned')->count(),
        ];

        $recentPeminjaman = $user->peminjamen()
            ->with('alatMotor')
            ->latest()
            ->take(5)
            ->get();

        return view('peminjam.peminjamen.index', compact('stats', 'recentPeminjaman'));
    }

    public function alatMotors()
    {
        $alatMotors = AlatMotor::with('kategori')
            ->where('status', 'available')
            ->latest()
            ->paginate(12);

        return view('peminjam.alat-motors.index', compact('alatMotors'));
    }

    public function showAlatMotor(AlatMotor $alatMotor)
    {
        $alatMotor->load('kategori');
        
        $userPeminjaman = auth()->user()
            ->peminjamen()
            ->where('alat_motor_id', $alatMotor->id)
            ->whereIn('status', ['pending', 'approved', 'borrowed'])
            ->first();

        return view('peminjam.alat-motors.show', compact('alatMotor', 'userPeminjaman'));
    }

    public function index()
    {
        $peminjamen = auth()->user()
            ->peminjamen()
            ->with('alatMotor')
            ->latest()
            ->paginate(10);

        return view('peminjam.peminjamen.index', compact('peminjamen'));
    }

    public function create(Request $request)
    {
        $alatMotors = AlatMotor::with('kategori')
            ->get();

        $selectedTool = null;
        if ($request->has('tool_id')) {
            $selectedTool = AlatMotor::find($request->tool_id);
        }

        return view('peminjam.peminjamen.create', compact('alatMotors', 'selectedTool'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'alat_motor_id' => 'required|exists:alat_motors,id',
            'tanggal_pinjam' => 'required|date|after_or_equal:today',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
            'notes' => 'nullable|string|max:500',
        ]);

        $alatMotor = AlatMotor::findOrFail($validated['alat_motor_id']);
        
        if ($alatMotor->stock <= 0) {
            return back()->with('error', 'Tool is out of stock. No available units.');
        }

        $existingPeminjaman = auth()->user()
            ->peminjamen()
            ->where('alat_motor_id', $validated['alat_motor_id'])
            ->whereIn('status', ['pending', 'approved', 'borrowed', 'returned_request'])
            ->first();

        if ($existingPeminjaman) {
            return back()->with('error', 'You already have an active borrowing for this tool.');
        }

        // Convert dates to Carbon objects
        $tanggalPinjam = \Carbon\Carbon::parse($validated['tanggal_pinjam']);
        $tanggalKembali = \Carbon\Carbon::parse($validated['tanggal_kembali']);
        
        $validated['code'] = 'PJ' . date('Ymd') . Str::upper(Str::random(4));
        $validated['user_id'] = auth()->id();
        $validated['status'] = 'pending';

        $peminjaman = Peminjaman::create($validated);

        ActivityLog::log(auth()->id(), 'create', 'peminjaman', "Created borrowing request: {$peminjaman->code}");

        // Refresh stock calculation and check availability
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;
        $totalStock = $alatMotor->stock;

        return redirect()->route('peminjam.peminjamen.index')
            ->with('success', "Borrowing request submitted successfully. Stock: {$availableStock}/{$totalStock} available.");
    }

    public function show(Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        $peminjaman->load(['alatMotor', 'approvedBy']);
        return view('peminjam.peminjamen.show', compact('peminjaman'));
    }

    public function edit(Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Only pending borrowings can be edited.');
        }

        return view('peminjam.peminjamen.edit', compact('peminjaman'));
    }

    public function update(Request $request, Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Only pending borrowings can be edited.');
        }

        $validated = $request->validate([
            'tanggal_pinjam' => 'required|date|after_or_equal:today',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
            'notes' => 'nullable|string|max:500'
        ]);

        // Convert dates to Carbon objects
        $tanggalPinjam = \Carbon\Carbon::parse($validated['tanggal_pinjam']);
        $tanggalKembali = \Carbon\Carbon::parse($validated['tanggal_kembali']);
        
        $peminjaman->update([
            'tanggal_pinjam' => $validated['tanggal_pinjam'],
            'tanggal_kembali' => $validated['tanggal_kembali'],
            'notes' => $validated['notes']
        ]);

        ActivityLog::log(auth()->id(), 'update', 'peminjaman', "Updated borrowing: {$peminjaman->code}");

        return redirect()->route('peminjam.peminjamen.show', $peminjaman)
            ->with('success', 'Borrowing updated successfully.');
    }

    public function return(Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        if ($peminjaman->status !== 'borrowed') {
            return back()->with('error', 'Borrowing is not currently active.');
        }

        $peminjaman->return();

        ActivityLog::log(auth()->id(), 'return', 'peminjaman', "Returned borrowing: {$peminjaman->code}");

        return back()->with('success', 'Tool returned successfully.');
    }

    public function pengembalianIndex()
    {
        $user = auth()->user();
        
        $activePeminjaman = $user->peminjamen()
            ->where('status', 'borrowed')
            ->with(['alatMotor'])
            ->get();
            
        $returnedPeminjaman = $user->peminjamen()
            ->where('status', 'returned')
            ->with(['alatMotor'])
            ->orderBy('tanggal_pengembalian', 'desc')
            ->get();
            
        $totalDenda = $activePeminjaman->sum(function($peminjaman) {
            return $peminjaman->calculateLateFee();
        });
        
        $totalPembayaran = $returnedPeminjaman->sum('late_fee');

        return view('peminjam.pengembalians.index', compact('activePeminjaman', 'returnedPeminjaman', 'totalDenda', 'totalPembayaran'));
    }

    public function pengembalianCreate(Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        if ($peminjaman->status !== 'borrowed') {
            return back()->with('error', 'Only active borrowings can be returned.');
        }

        return view('peminjam.pengembalians.create', compact('peminjaman'));
    }

    public function pengembalianStore(Request $request, Peminjaman $peminjaman)
    {
        if ($peminjaman->user_id !== auth()->id()) {
            abort(403);
        }

        if ($peminjaman->status !== 'borrowed') {
            return back()->with('error', 'Only active borrowings can be returned.');
        }

        $validated = $request->validate([
            'tanggal_pengembalian' => 'required|date|after_or_equal:' . $peminjaman->tanggal_pinjam->format('Y-m-d'),
            'kondisi' => 'required|string|in:baik,rusak_ringan,rusak_berat,hilang',
            'catatan' => 'nullable|string|max:500'
        ]);

        // Calculate late fee
        $daysLate = $peminjaman->calculateDaysLate();
        $lateFee = $peminjaman->calculateLateFee();

        // Update peminjaman
        $peminjaman->update([
            'status' => 'returned_request',
            'tanggal_pengembalian' => $validated['tanggal_pengembalian'],
            'late_fee' => $lateFee,
            'returned_at' => now()
        ]);

        // Create pengembalian record
        \App\Models\Pengembalian::create([
            'peminjaman_id' => $peminjaman->id,
            'tanggal_pengembalian' => $validated['tanggal_pengembalian'],
            'kondisi' => $validated['kondisi'],
            'catatan' => $validated['catatan'],
            'denda' => $lateFee
        ]);

        ActivityLog::log(auth()->id(), 'return', 'peminjaman', "Returned tool: {$peminjaman->code} with condition: {$validated['kondisi']}");

        return redirect()->route('peminjam.pengembalians.index')
            ->with('success', 'Tool returned successfully. Late fee: Rp ' . number_format($lateFee, 0, ',', '.'));
    }
}
