@extends('layouts.app')

@section('title', 'Tools')

@section('content')
<div class="mb-6">
    <h1 class="text-2xl font-bold">Tools</h1>
    <p class="text-gray-600">Browse and request tools for borrowing</p>
</div>

<div class="mb-6">
    <div class="flex items-center space-x-4">
        <div class="relative flex-1">
            <input type="text" id="search" placeholder="Search tools by name... (Press Escape to clear)" 
                   class="border rounded-lg px-3 py-2 pr-10 w-full">
            <button id="clearSearch" class="absolute right-2 top-2 text-gray-400 hover:text-gray-600 hidden">
                <i class="fas fa-times"></i>
            </button>
        </div>
        <select id="categoryFilter" class="border rounded-lg px-3 py-2">
            <option value="">All Categories</option>
            @foreach(App\Models\Kategori::all() as $kategori)
                <option value="{{ $kategori->id }}">{{ $kategori->name }}</option>
            @endforeach
        </select>
        <select id="sortBy" class="border rounded-lg px-3 py-2">
            <option value="newest">Newest First</option>
            <option value="oldest">Oldest First</option>
            <option value="name">Sort by Name</option>
            <option value="late_fee">Sort by Late Fee</option>
        </select>
    </div>
</div>

<div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6" id="toolsContainer">
    @forelse($alatMotors as $alatMotor)
        <div class="bg-white rounded-lg shadow-md overflow-hidden hover:shadow-lg transition-shadow tool-card" 
             data-category="{{ $alatMotor->kategori_id }}" 
             data-name="{{ $alatMotor->name }}" 
             data-late-fee="{{ $alatMotor->late_fee_per_day }}"
             data-created-at="{{ $alatMotor->created_at->timestamp }}"
             data-id="{{ $alatMotor->id }}">
            <div class="relative">
                @if($alatMotor->image)
                    <img src="{{ Storage::url($alatMotor->image) }}" alt="{{ $alatMotor->name }}" class="w-full h-48 object-cover">
                @else
                    <div class="w-full h-48 bg-gray-200 flex items-center justify-center">
                        <i class="fas fa-tools text-gray-400 text-4xl"></i>
                    </div>
                @endif
                <div class="absolute top-2 right-2">
                    <span class="inline-flex px-2 py-1 text-xs font-semibold rounded-full 
                        @if($alatMotor->status == 'available') bg-green-100 text-green-800
                        @elseif($alatMotor->status == 'maintenance') bg-yellow-100 text-yellow-800
                        @else bg-red-100 text-red-800 @endif">
                        {{ ucfirst($alatMotor->status) }}
                    </span>
                </div>
            </div>
            
            <div class="p-4">
                <h3 class="font-semibold text-lg mb-1">{{ $alatMotor->name }}</h3>
                <p class="text-sm text-gray-500 mb-2">{{ $alatMotor->code }}</p>
                <p class="text-sm text-gray-600 mb-3">{{ Str::limit($alatMotor->description, 80) }}</p>
                
                <div class="flex items-center justify-between mb-3">
                    <div class="flex items-center space-x-2">
                        <span class="inline-flex px-2 py-1 text-xs font-semibold rounded-full bg-blue-100 text-blue-800">
                            {{ $alatMotor->kategori->name }}
                        </span>
                        <span class="inline-flex px-2 py-1 text-xs font-semibold rounded-full {{ $alatMotor->stock > 0 ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800' }}">
                            Stock: {{ $alatMotor->stock }}/{{ $alatMotor->stock }}
                        </span>
                    </div>
                    <div class="text-right">
                        <p class="text-sm text-gray-500">Denda/hari</p>
                        <p class="font-semibold text-red-600">Rp {{ number_format($alatMotor->late_fee_per_day, 0, ',', '.') }}</p>
                    </div>
                </div>
           
                <div class="flex space-x-2">
                    <a href="{{ route('peminjam.alat-motors.show', $alatMotor) }}" 
                       class="flex-1 text-center bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded text-sm">
                        View Details
                    </a>
                    <a href="{{ route('peminjam.peminjamen.create') }}?tool_id={{ $alatMotor->id }}" 
                       class="flex-1 text-center bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded text-sm">
                        Borrow
                    </a>
                </div>
            </div>
        </div>
    @empty
        <div class="col-span-full text-center py-12">
            <i class="fas fa-tools text-gray-300 text-6xl mb-4"></i>
            <p class="text-gray-500 text-lg">No tools found</p>
        </div>
    @endforelse
</div>

<div class="mt-6">
    {{ $alatMotors->links() }}
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const searchInput = document.getElementById('search');
    const categoryFilter = document.getElementById('categoryFilter');
    const sortBy = document.getElementById('sortBy');
    const toolsContainer = document.getElementById('toolsContainer');
    const toolCards = toolsContainer.querySelectorAll('.tool-card');

    function filterTools() {
        const searchTerm = searchInput.value.toLowerCase();
        const selectedCategory = categoryFilter.value;
        const sortValue = sortBy.value;

        let filteredTools = Array.from(toolCards).filter(card => {
            const name = card.dataset.name.toLowerCase();
            const category = card.dataset.category;
            
            const matchesSearch = name.includes(searchTerm);
            const matchesCategory = !selectedCategory || category === selectedCategory;
            
            return matchesSearch && matchesCategory;
        });

        // Sort
        filteredTools.sort((a, b) => {
            switch(sortValue) {
                case 'newest':
                    return parseInt(b.dataset.createdAt) - parseInt(a.dataset.createdAt);
                case 'oldest':
                    return parseInt(a.dataset.createdAt) - parseInt(b.dataset.createdAt);
                case 'name':
                    return a.dataset.name.localeCompare(b.dataset.name);
                case 'late_fee':
                    return parseFloat(a.dataset.lateFee) - parseFloat(b.dataset.lateFee);
                default:
                    return parseInt(b.dataset.createdAt) - parseInt(a.dataset.createdAt); // Default: newest first
            }
        });

        // Hide all cards first
        toolCards.forEach(card => {
            card.style.display = 'none';
        });

        // Show filtered cards
        filteredTools.forEach(card => {
            card.style.display = 'block';
            toolsContainer.appendChild(card);
        });

        // Show/hide no results message
        let noResultsDiv = document.getElementById('noResults');
        if (filteredTools.length === 0) {
            if (!noResultsDiv) {
                noResultsDiv = document.createElement('div');
                noResultsDiv.id = 'noResults';
                noResultsDiv.className = 'col-span-full text-center py-12';
                noResultsDiv.innerHTML = `
                    <i class="fas fa-search text-gray-300 text-6xl mb-4"></i>
                    <p class="text-gray-500 text-lg">No tools found for "${searchTerm}"</p>
                    <p class="text-gray-400 text-sm mt-2">Try adjusting your search or filters</p>
                `;
                toolsContainer.appendChild(noResultsDiv);
            } else {
                noResultsDiv.innerHTML = `
                    <i class="fas fa-search text-gray-300 text-6xl mb-4"></i>
                    <p class="text-gray-500 text-lg">No tools found for "${searchTerm}"</p>
                    <p class="text-gray-400 text-sm mt-2">Try adjusting your search or filters</p>
                `;
                noResultsDiv.style.display = 'block';
            }
        } else {
            if (noResultsDiv) {
                noResultsDiv.style.display = 'none';
            }
        }
    }

    searchInput.addEventListener('input', filterTools);
    categoryFilter.addEventListener('change', filterTools);
    sortBy.addEventListener('change', filterTools);
    
    // Clear search button functionality
    const clearButton = document.getElementById('clearSearch');
    
    searchInput.addEventListener('input', function() {
        // Show/hide clear button
        if (this.value.length > 0) {
            clearButton.classList.remove('hidden');
        } else {
            clearButton.classList.add('hidden');
        }
        filterTools();
    });
    
    clearButton.addEventListener('click', function() {
        searchInput.value = '';
        clearButton.classList.add('hidden');
        filterTools();
        searchInput.focus();
    });
    
    // Clear search on Escape key
    searchInput.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            this.value = '';
            clearButton.classList.add('hidden');
            filterTools();
        }
    });
    
    // Initialize with all tools visible
    filterTools();
});
</script>
@endsection
