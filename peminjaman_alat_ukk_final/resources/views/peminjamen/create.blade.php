@extends('layouts.app')

@section('title', 'Tambah Peminjaman')
@section('page-title', 'Tambah Peminjaman')
@section('page-description', 'Form tambah data peminjaman baru')

@section('content')
<div class="max-w-4xl mx-auto">
    <div class="bg-white rounded-xl shadow-lg overflow-hidden">
        <div class="bg-gradient-to-r from-purple-500 to-pink-600 px-6 py-4">
            <h3 class="text-lg font-semibold text-white">Informasi Peminjaman</h3>
        </div>
        
        <form method="POST" action="{{ route(auth()->user()->role . '.peminjamen.store') }}" class="p-6">
            @csrf
            
            @if ($errors->any())
                <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-lg mb-6">
                    <div class="flex items-center mb-2">
                        <i class="fas fa-exclamation-triangle mr-2"></i>
                        <strong>Terjadi kesalahan:</strong>
                    </div>
                    <ul class="list-disc list-inside text-sm">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif
            
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                <!-- Left Column -->
                <div class="space-y-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-user mr-1"></i>Peminjam <span class="text-red-500">*</span>
                        </label>
                        <select name="user_id" id="userSelect" required 
                                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all">
                            <option value="">Pilih Peminjam</option>
                            @foreach(App\Models\User::where('role', 'peminjam')->get() as $user)
                                <option value="{{ $user->id }}" {{ old('user_id') == $user->id ? 'selected' : '' }}>
                                    {{ $user->name }} - {{ $user->email }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-tools mr-1"></i>Alat Motor <span class="text-red-500">*</span>
                        </label>
                        <select name="alat_motor_id" id="toolSelect" required 
                                class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all">
                            <option value="">Pilih Alat</option>
                            @foreach(App\Models\AlatMotor::all() as $alatMotor)
                                <option value="{{ $alatMotor->id }}" 
                                        data-name="{{ $alatMotor->name }}"
                                        data-code="{{ $alatMotor->code }}"
                                        data-category="{{ $alatMotor->kategori->name }}"
                                        data-status="{{ $alatMotor->status }}"
                                        {{ old('alat_motor_id', $selectedTool?->id) == $alatMotor->id ? 'selected' : '' }}>
                                    {{ $alatMotor->name }} - {{ $alatMotor->code }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-calendar mr-1"></i>Tanggal Pinjam <span class="text-red-500">*</span>
                        </label>
                        <input type="date" name="tanggal_pinjam" id="borrowDate" required 
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all"
                               value="{{ old('tanggal_pinjam') ?? now()->format('Y-m-d') }}"
                               min="{{ now()->format('Y-m-d') }}">
                    </div>
                    
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-calendar-check mr-1"></i>Tanggal Kembali <span class="text-red-500">*</span>
                        </label>
                        <input type="date" name="tanggal_kembali" id="returnDate" required 
                               class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all"
                               value="{{ old('tanggal_kembali') }}"
                               min="{{ now()->format('Y-m-d') }}">
                    </div>
                </div>
                
                <!-- Right Column -->
                <div class="space-y-6">
                    <div>
                        <label class="block text-sm font-medium text-gray-700 mb-2">
                            <i class="fas fa-sticky-note mr-1"></i>Catatan
                        </label>
                        <textarea name="notes" rows="4" 
                                  class="w-full px-4 py-2 border border-gray-300 rounded-lg focus:ring-2 focus:ring-purple-500 focus:border-transparent transition-all resize-none"
                                  placeholder="Catatan tambahan tentang peminjaman ini...">{{ old('notes') }}</textarea>
                    </div>
                    
                    <!-- Tool Info -->
                    <div id="toolInfo" class="bg-blue-50 rounded-lg p-4 hidden">
                        <h4 class="text-sm font-semibold text-gray-800 mb-2">
                            <i class="fas fa-info-circle mr-1"></i>Informasi Alat
                        </h4>
                        <div class="text-sm text-gray-600">
                            <p><strong>Nama:</strong> <span id="toolName">-</span></p>
                            <p><strong>Denda/Hari:</strong> <span id="toolLateFee">-</span></p>
                        </div>
                    </div>
                    
                    <!-- User Info -->
                    <div id="userInfo" class="bg-green-50 rounded-lg p-4 hidden">
                        <h4 class="text-sm font-semibold text-gray-800 mb-2">
                            <i class="fas fa-user-check mr-1"></i>Informasi Peminjam
                        </h4>
                        <div class="text-sm text-gray-600">
                            <p><strong>Nama:</strong> <span id="userName">-</span></p>
                            <p><strong>Email:</strong> <span id="userEmail">-</span></p>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Summary Card -->
            <div class="mt-8 p-4 bg-gray-50 rounded-lg">
                <p class="text-sm font-medium text-gray-700 mb-3">Ringkasan Peminjaman:</p>
                <div class="bg-white rounded-lg shadow p-4">
                    <div class="grid grid-cols-2 md:grid-cols-4 gap-4 text-sm">
                        <div>
                            <p class="text-gray-500">Kode Peminjaman</p>
                            <p class="font-semibold" id="summaryCode">Auto Generate</p>
                        </div>
                        <div>
                            <p class="text-gray-500">Peminjam</p>
                            <p class="font-semibold" id="summaryUser">-</p>
                        </div>
                        <div class="flex justify-between">
                            <span class="text-sm text-gray-600">Status:</span>
                            <span id="selectedToolStock" class="font-medium">{{ $selectedTool?->status ?? '-' }}</span>
                        </div>
                        <div>
                            <p class="text-gray-500">Alat</p>
                            <p class="font-semibold" id="summaryTool">-</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <div class="mt-8 flex justify-end space-x-3">
                <a href="{{ route(auth()->user()->role . '.peminjamen.index') }}" class="bg-gray-200 hover:bg-gray-300 text-gray-800 font-medium py-2 px-6 rounded-lg transition-colors">
                    <i class="fas fa-arrow-left mr-2"></i>Batal
                </a>
                <button type="submit" class="bg-gradient-to-r from-purple-500 to-pink-600 hover:from-purple-600 hover:to-pink-700 text-white font-medium py-2 px-6 rounded-lg transition-all duration-200 shadow-lg">
                    <i class="fas fa-save mr-2"></i>Simpan Peminjaman
                </button>
            </div>
        </form>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const userSelect = document.getElementById('userSelect');
    const toolSelect = document.getElementById('toolSelect');
    const borrowDate = document.getElementById('borrowDate');
    const returnDate = document.getElementById('returnDate');
    
    // Tool info elements
    const toolName = document.getElementById('toolName');
    const toolLateFee = document.getElementById('toolLateFee');
    const toolInfo = document.getElementById('toolInfo');
    const userInfo = document.getElementById('userInfo');
    
    // Summary elements
    const summaryUser = document.getElementById('summaryUser');
    const summaryTool = document.getElementById('summaryTool');
    
    // User info elements
    const userName = document.getElementById('userName');
    const userEmail = document.getElementById('userEmail');

    function updateToolInfo() {
        const selectedTool = toolSelect.options[toolSelect.selectedIndex];
        const name = selectedTool.dataset.name || '';
        
        if (name) {
            toolName.textContent = name;
            toolLateFee.textContent = 'Rp ' + (parseFloat(selectedTool.dataset.lateFee) || 0).toLocaleString('id-ID');
            toolInfo.classList.remove('hidden');
            summaryTool.textContent = name;
        } else {
            toolInfo.classList.add('hidden');
            summaryTool.textContent = '-';
        }
    }

    function updateUserInfo() {
        const selectedOption = userSelect.options[userSelect.selectedIndex];
        const text = selectedOption.text || '';
        
        if (text && userSelect.value) {
            const [name, email] = text.split(' - ');
            userName.textContent = name;
            userEmail.textContent = email;
            userInfo.classList.remove('hidden');
            summaryUser.textContent = name;
        } else {
            userInfo.classList.add('hidden');
            summaryUser.textContent = '-';
        }
    }

    // Set minimum return date
    borrowDate.addEventListener('change', function() {
        returnDate.min = this.value;
        if (returnDate.value && returnDate.value < this.value) {
            returnDate.value = this.value;
        }
    });

    userSelect.addEventListener('change', updateUserInfo);
    toolSelect.addEventListener('change', updateToolInfo);
    
    // Auto-initialize if tool is pre-selected
    if (toolSelect.value) {
        updateToolInfo();
    }
    if (userSelect.value) {
        updateUserInfo();
    }
});
</script>
@endsection
