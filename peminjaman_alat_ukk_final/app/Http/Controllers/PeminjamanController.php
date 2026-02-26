<?php

namespace App\Http\Controllers;

use App\Models\Peminjaman;
use App\Models\AlatMotor;
use App\Models\ActivityLog;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class PeminjamanController extends Controller
{
    public function index()
    {
        $peminjamen = Peminjaman::with(['user', 'alatMotor'])
            ->latest()
            ->paginate(10);
        
        return view('peminjamen.index', compact('peminjamen'));
    }

    public function create(Request $request)
    {
        $alatMotors = AlatMotor::all();
        
        $selectedTool = null;
        if ($request->has('tool_id')) {
            $selectedTool = AlatMotor::find($request->tool_id);
        }
        
        return view('peminjamen.create', compact('alatMotors', 'selectedTool'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'user_id' => 'required|exists:users,id',
            'alat_motor_id' => 'required|exists:alat_motors,id',
            'tanggal_pinjam' => 'required|date|after_or_equal:today',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
            'notes' => 'nullable|string|max:500',
        ]);

        $alatMotor = AlatMotor::findOrFail($validated['alat_motor_id']);
        
        if (!$alatMotor->isAvailable()) {
            return back()->with('error', 'Tool is not available for borrowing.');
        }

        // Convert dates to Carbon objects
        $tanggalPinjam = \Carbon\Carbon::parse($validated['tanggal_pinjam']);
        $tanggalKembali = \Carbon\Carbon::parse($validated['tanggal_kembali']);
        
        $validated['code'] = 'PJ' . date('Ymd') . Str::upper(Str::random(4));
        $validated['status'] = 'pending';

        $peminjaman = Peminjaman::create($validated);

        ActivityLog::log(auth()->id(), 'create', 'peminjaman', "Created borrowing: {$peminjaman->code}");

        return redirect()->route(auth()->user()->role . '.peminjamen.index')
            ->with('success', 'Borrowing request created successfully.');
    }

    public function show(Peminjaman $peminjaman)
    {
        $peminjaman->load(['user', 'alatMotor', 'approvedBy']);
        return view('peminjamen.show', compact('peminjaman'));
    }

    public function edit(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Cannot edit borrowing that is already processed.');
        }

        $alatMotors = AlatMotor::where('status', 'available')
            ->get();
        
        return view('peminjamen.edit', compact('peminjaman', 'alatMotors'));
    }

    public function update(Request $request, Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Cannot edit borrowing that is already processed.');
        }

        $validated = $request->validate([
            'user_id' => 'required|exists:users,id',
            'alat_motor_id' => 'required|exists:alat_motors,id',
            'tanggal_pinjam' => 'required|date|after_or_equal:today',
            'tanggal_kembali' => 'required|date|after:tanggal_pinjam',
            'notes' => 'nullable|string|max:500',
        ]);

        $alatMotor = AlatMotor::findOrFail($validated['alat_motor_id']);
        
        if (!$alatMotor->isAvailable()) {
            return back()->with('error', 'Tool is not available for borrowing.');
        }

        // Convert dates to Carbon objects
        $tanggalPinjam = \Carbon\Carbon::parse($validated['tanggal_pinjam']);
        $tanggalKembali = \Carbon\Carbon::parse($validated['tanggal_kembali']);
        
        $validated['code'] = $peminjaman->code;

        $peminjaman->update($validated);

        ActivityLog::log(auth()->id(), 'update', 'peminjaman', "Updated borrowing: {$peminjaman->code}");

        return redirect()->route(auth()->user()->role . '.peminjamen.index')
            ->with('success', 'Borrowing updated successfully.');
    }

    public function destroy(Peminjaman $peminjaman)
    {
        if ($peminjaman->status === 'borrowed') {
            return back()->with('error', 'Cannot delete active borrowing.');
        }

        $peminjamanCode = $peminjaman->code;
        $peminjaman->delete();

        ActivityLog::log(auth()->id(), 'delete', 'peminjaman', "Deleted borrowing: {$peminjamanCode}");

        return redirect()->route(auth()->user()->role . '.peminjamen.index')
            ->with('success', 'Borrowing deleted successfully.');
    }

    public function approve(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Borrowing is already processed.');
        }

        $peminjaman->approve(auth()->id());

        // Stock automatically updated by Peminjaman triggers
        $alatMotor = $peminjaman->alatMotor;
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;

        ActivityLog::log(auth()->id(), 'approve', 'peminjaman', "Approved borrowing: {$peminjaman->code}. Available stock: {$availableStock}");

        return back()->with('success', 'Borrowing approved successfully.');
    }

    public function reject(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'pending') {
            return back()->with('error', 'Borrowing is already processed.');
        }

        $peminjaman->reject();

        // Stock automatically updated by Peminjaman triggers
        $alatMotor = $peminjaman->alatMotor;
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;

        ActivityLog::log(auth()->id(), 'reject', 'peminjaman', "Rejected borrowing: {$peminjaman->code}. Available stock: {$availableStock}");

        return back()->with('success', 'Borrowing rejected successfully.');
    }

    public function return(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'borrowed') {
            return back()->with('error', 'Borrowing is not currently active.');
        }

        $peminjaman->return();

        // Stock automatically updated by Peminjaman triggers
        $alatMotor = $peminjaman->alatMotor;
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;

        ActivityLog::log(auth()->id(), 'return', 'peminjaman', "Returned borrowing: {$peminjaman->code}. Available stock: {$availableStock}");

        return back()->with('success', 'Tool returned successfully.');
    }

    public function markAsBorrowed(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'approved') {
            return back()->with('error', 'Borrowing must be approved first.');
        }

        // Check if tool is still available
        if (!$peminjaman->alatMotor->isAvailable()) {
            return back()->with('error', 'Tool is no longer available for borrowing.');
        }

        // Update status to borrowed
        $peminjaman->update([
            'status' => 'borrowed',
            'tanggal_pinjam' => now(),
        ]);

        // Stock automatically updated by Peminjaman triggers
        $alatMotor = $peminjaman->alatMotor;
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;

        ActivityLog::log(auth()->id(), 'mark_borrowed', 'peminjaman', "Marked as borrowed: {$peminjaman->code}. Available stock: {$availableStock}");

        return back()->with('success', 'Tool successfully marked as borrowed.');
    }

    public function approveReturn(Peminjaman $peminjaman)
    {
        if ($peminjaman->status !== 'returned_request') {
            return back()->with('error', 'Only return requests can be approved.');
        }

        // Update status to returned
        $peminjaman->update([
            'status' => 'returned',
            'approved_by' => auth()->id(),
            'approved_at' => now()
        ]);

        // Stock automatically updated by Peminjaman triggers
        $alatMotor = $peminjaman->alatMotor;
        $alatMotor->refresh();
        $availableStock = $alatMotor->stock;

        ActivityLog::log(auth()->id(), 'approve_return', 'peminjaman', "Approved return: {$peminjaman->code}. Available stock: {$availableStock}");

        return back()->with('success', 'Return request approved successfully.');
    }
}
