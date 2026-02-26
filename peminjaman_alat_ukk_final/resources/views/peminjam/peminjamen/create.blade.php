@extends('layouts.app')

{{-- Updated: {{ now() }} --}}

@section('title', 'New Borrowing Request')

@section('content')
<div class="mb-6">
    <h1 class="text-2xl font-bold">New Borrowing Request</h1>
    <a href="{{ route('peminjam.alat-motors') }}" class="text-blue-500 hover:text-blue-700">
        <i class="fas fa-arrow-left mr-2"></i>Back to Tools
    </a>
</div>

<!-- Auto-selected tool notification -->
@if(request('tool_id'))
    @php
        $selectedTool = App\Models\AlatMotor::find(request('tool_id'));
    @endphp
    @if($selectedTool)
        <div class="bg-blue-50 border border-blue-200 rounded-lg p-4 mb-6">
            <div class="flex items-center">
                <i class="fas fa-info-circle text-blue-600 mr-3"></i>
                <div>
                    <p class="text-sm text-blue-800 font-medium">
                        Tool automatically selected: {{ $selectedTool->name }} ({{ $selectedTool->code }})
                    </p>
                    <p class="text-xs text-blue-600 mt-1">
                        You can change the tool selection or proceed with the borrowing request
                    </p>
                </div>
            </div>
        </div>
    @endif
@endif

<div class="bg-white shadow rounded-lg p-6">
    <form method="POST" action="{{ route('peminjam.peminjamen.store') }}">
        @csrf
        
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Select Tool *</label>
                <select name="alat_motor_id" id="toolSelect" required class="border rounded-lg px-3 py-2 w-full">
                    <option value="">Choose a tool</option>
                    @foreach($alatMotors as $alatMotor)
                        <option value="{{ $alatMotor->id }}" 
                                data-name="{{ $alatMotor->name }}"
                                data-code="{{ $alatMotor->code }}"
                                data-category="{{ $alatMotor->kategori->name }}"
                                data-status="{{ $alatMotor->status }}"
                                data-late-fee="{{ $alatMotor->late_fee_per_day }}"
                                {{ old('alat_motor_id', $selectedTool?->id) == $alatMotor->id ? 'selected' : '' }}>
                            {{ $alatMotor->name }} - {{ $alatMotor->code }}
                        </option>
                    @endforeach
                </select>
                @error('alat_motor_id')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>
            
            <div class="bg-blue-50 border border-blue-200 rounded-lg p-4" id="selectedToolDetails" style="display: none;">
                <h4 class="text-sm font-semibold text-blue-800 mb-3">
                    <i class="fas fa-info-circle mr-2"></i>Selected Tool Details
                </h4>
                <div class="space-y-2">
                    <div class="flex justify-between items-center">
                        <span class="text-sm text-gray-600">Name:</span>
                        <span id="selectedToolName" class="font-medium text-gray-800">-</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm text-gray-600">Code:</span>
                        <span id="selectedToolCode" class="font-medium text-gray-800">-</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm text-gray-600">Category:</span>
                        <span id="selectedToolCategory" class="font-medium text-gray-800">-</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm text-gray-600">Status:</span>
                        <span id="selectedToolStock" class="font-medium text-gray-800">{{ $selectedTool?->status ?? '-' }}</span>
                    </div>
                    <div class="flex justify-between items-center">
                        <span class="text-sm text-gray-600">Late Fee:</span>
                        <span id="selectedToolLateFee" class="font-medium text-red-600">-</span>
                    </div>
                </div>
                
                <div class="mt-3 p-3 bg-yellow-50 border border-yellow-200 rounded-lg">
                    <div class="flex items-start">
                        <i class="fas fa-exclamation-triangle text-yellow-600 mt-0.5 mr-2"></i>
                        <div class="text-sm">
                            <p class="font-medium text-yellow-800">Late Return Fee Information</p>
                            <p class="text-yellow-700 mt-1">Late fee will be charged if you return the tool after the due date. Current rate: <span id="lateFeeInfo" class="font-semibold">-</span> per day.</p>
                        </div>
                    </div>
                </div>
            </div>
            
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Borrow Date *</label>
                <input type="date" name="tanggal_pinjam" id="borrowDate" required 
                       class="border rounded-lg px-3 py-2 w-full"
                       value="{{ old('tanggal_pinjam') ?? now()->format('Y-m-d') }}"
                       min="{{ now()->format('Y-m-d') }}">
                @error('tanggal_pinjam')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>
            
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Return Date *</label>
                <input type="date" name="tanggal_kembali" id="returnDate" required 
                       class="border rounded-lg px-3 py-2 w-full"
                       value="{{ old('tanggal_kembali') ?? now()->addDays(1)->format('Y-m-d') }}"
                       min="{{ now()->format('Y-m-d') }}">
                @error('tanggal_kembali')
                    <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
                @enderror
            </div>
            
            <div>
                <label class="block text-sm font-medium text-gray-700 mb-2">Rental Duration</label>
                <div class="bg-gray-100 rounded-lg px-3 py-2">
                    <span id="duration" class="font-medium">0 days</span>
                </div>
                <p class="text-xs text-gray-500 mt-1">Duration is calculated automatically from borrow and return dates</p>
            </div>
        </div>
        
        <div class="mt-6">
            <label class="block text-sm font-medium text-gray-700 mb-2">Notes (Optional)</label>
            <textarea name="notes" rows="3" class="border rounded-lg px-3 py-2 w-full" 
                      placeholder="Any special requirements or notes...">{{ old('notes') }}</textarea>
            @error('notes')
                <p class="text-red-500 text-sm mt-1">{{ $message }}</p>
            @enderror
        </div>
        
                
        <div class="mt-6 flex justify-end space-x-3">
            <a href="{{ route('peminjam.alat-motors') }}" class="bg-gray-300 hover:bg-gray-400 text-gray-800 font-bold py-2 px-4 rounded">
                Cancel
            </a>
            <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                Submit Request
            </button>
        </div>
    </form>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const toolSelect = document.getElementById('toolSelect');
    const borrowDate = document.getElementById('borrowDate');
    const returnDate = document.getElementById('returnDate');
    const duration = document.getElementById('duration');

    // Tool data from PHP - safe JSON encoding
    let toolData = [];
    @foreach($alatMotors as $tool)
    toolData.push({
        id: {{ $tool->id }},
        name: {!! json_encode($tool->name) !!},
        code: {!! json_encode($tool->code) !!},
        kategori: {
            name: {!! json_encode($tool->kategori->name) !!}
        },
        status: {!! json_encode($tool->status) !!},
        stock: {{ $tool->stock }},
        late_fee_per_day: {{ $tool->late_fee_per_day }}
    });
    @endforeach

    function calculateDuration() {
        if (!borrowDate.value || !returnDate.value) {
            if (duration) duration.textContent = '0 days';
            return;
        }
        
        const borrow = new Date(borrowDate.value);
        const returnD = new Date(returnDate.value);
        const diffTime = Math.abs(returnD - borrow);
        const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
        
        if (duration) {
            duration.textContent = `${diffDays} day${diffDays > 1 ? 's' : ''}`;
        }
    }
    
    function updateSelectedToolDetails() {
        const selectedOption = toolSelect.options[toolSelect.selectedIndex];
        const toolId = parseInt(selectedOption.value);
        
        if (toolId) {
            const selectedTool = toolData.find(tool => tool.id === toolId);
            
            if (selectedTool) {
                document.getElementById('selectedToolName').textContent = selectedTool.name;
                document.getElementById('selectedToolCode').textContent = selectedTool.code;
                document.getElementById('selectedToolCategory').textContent = selectedTool.kategori.name;
                document.getElementById('selectedToolStock').textContent = selectedTool.status;
                
                // Update late fee information
                const lateFee = parseFloat(selectedTool.late_fee_per_day || 0);
                const formattedLateFee = lateFee > 0 ? `Rp ${lateFee.toLocaleString('id-ID')}` : 'Rp 0';
                document.getElementById('selectedToolLateFee').textContent = formattedLateFee;
                document.getElementById('lateFeeInfo').textContent = formattedLateFee;
                
                document.getElementById('selectedToolDetails').classList.remove('hidden');
            }
        } else {
            document.getElementById('selectedToolDetails').classList.add('hidden');
        }
    }

    // Event listeners
    borrowDate.addEventListener('change', function() {
        returnDate.min = this.value;
        if (returnDate.value && returnDate.value < this.value) {
            returnDate.value = this.value;
        }
        calculateDuration();
    });

    returnDate.addEventListener('change', calculateDuration);
    
    toolSelect.addEventListener('change', function() {
        updateSelectedToolDetails();
        calculateDuration();
    });
    
    // Auto-initialize if tool is pre-selected
    if (toolSelect.value) {
        updateSelectedToolDetails();
    }
    
    // Initialize duration calculation
    calculateDuration();
});
</script>
@endsection
