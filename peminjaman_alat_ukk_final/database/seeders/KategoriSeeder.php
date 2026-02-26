<?php

namespace Database\Seeders;

use App\Models\Kategori;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class KategoriSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $categories = [
            ['name' => 'Mesin', 'description' => 'Berbagai macam mesin motor', 'code' => 'MES'],
            ['name' => 'Body Parts', 'description' => 'Sparepart body motor', 'code' => 'BDY'],
            ['name' => 'Tools', 'description' => 'Alat-alat perkakas', 'code' => 'TLS'],
            ['name' => 'Elektrikal', 'description' => 'Komponen elektrikal motor', 'code' => 'ELK'],
            ['name' => 'Knalpot', 'description' => 'Knalpot dan exhaust system', 'code' => 'KNP'],
            ['name' => 'Roda', 'description' => 'Ban, velg, dan komponen roda', 'code' => 'RDA'],
            ['name' => 'Rem', 'description' => 'Sistem pengereman', 'code' => 'REM'],
            ['name' => 'Suspensi', 'description' => 'Shock absorber dan suspensi', 'code' => 'SPS'],
            ['name' => 'Transmisi', 'description' => 'Gear dan transmisi', 'code' => 'TRM'],
            ['name' => 'Lampu', 'description' => 'Lampu dan sistem penerangan', 'code' => 'LMP'],
        ];

        foreach ($categories as $category) {
            Kategori::create($category);
        }
    }
}
