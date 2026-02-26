<?php

namespace Database\Seeders;

use App\Models\AlatMotor;
use App\Models\Kategori;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class AlatMotorSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $kategoris = Kategori::all();
        
        // Real motorcycle parts and tools data
        $realMotors = [
            // Mesin (MES)
            ['name' => 'Mesin Honda Beat FI 110cc', 'code' => 'MES001', 'kategori_code' => 'MES', 'description' => 'Mesin Honda Beat Fuel Injection 110cc original', 'stock' => 3, 'late_fee' => 15000],
            ['name' => 'Mesin Honda Vario 125cc', 'code' => 'MES002', 'kategori_code' => 'MES', 'description' => 'Mesin Honda Vario 125cc original', 'stock' => 2, 'late_fee' => 18000],
            ['name' => 'Mesin Honda PCX 150cc', 'code' => 'MES003', 'kategori_code' => 'MES', 'description' => 'Mesin Honda PCX 150cc eSP original', 'stock' => 2, 'late_fee' => 20000],
            ['name' => 'Mesin Yamaha Mio 115cc', 'code' => 'MES004', 'kategori_code' => 'MES', 'description' => 'Mesin Yamaha Mio 115cc original', 'stock' => 4, 'late_fee' => 15000],
            ['name' => 'Mesin Yamaha NMAX 155cc', 'code' => 'MES005', 'kategori_code' => 'MES', 'description' => 'Mesin Yamaha NMAX 155cc VVA original', 'stock' => 2, 'late_fee' => 22000],
            ['name' => 'Mesin Yamaha Aerox 155cc', 'code' => 'MES006', 'kategori_code' => 'MES', 'description' => 'Mesin Yamaha Aerox 155cc VVA original', 'stock' => 3, 'late_fee' => 20000],
            ['name' => 'Mesin Suzuki Satria FU 150cc', 'code' => 'MES007', 'kategori_code' => 'MES', 'description' => 'Mesin Suzuki Satria FU 150cc DOHC', 'stock' => 2, 'late_fee' => 18000],
            ['name' => 'Mesin Kawasaki Ninja 150RR', 'code' => 'MES008', 'kategori_code' => 'MES', 'description' => 'Mesin Kawasaki Ninja 150RR 2-tak', 'stock' => 1, 'late_fee' => 25000],
            ['name' => 'Mesin Kawasaki Ninja 250FI', 'code' => 'MES009', 'kategori_code' => 'MES', 'description' => 'Mesin Kawasaki Ninja 250FI 4-tak', 'stock' => 1, 'late_fee' => 30000],
            ['name' => 'Mesin Honda CBR 150R', 'code' => 'MES010', 'kategori_code' => 'MES', 'description' => 'Mesin Honda CBR 150R DOHC', 'stock' => 2, 'late_fee' => 25000],

            // Body Parts (BDY)
            ['name' => 'Set Body Honda Beat Karbu', 'code' => 'BDY001', 'kategori_code' => 'BDY', 'description' => 'Full body set Honda Beat karburator', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Set Body Honda Beat FI', 'code' => 'BDY002', 'kategori_code' => 'BDY', 'description' => 'Full body set Honda Beat Fuel Injection', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Set Body Honda Vario 110', 'code' => 'BDY003', 'kategori_code' => 'BDY', 'description' => 'Full body set Honda Vario 110cc', 'stock' => 4, 'late_fee' => 9000],
            ['name' => 'Set Body Honda Vario 125', 'code' => 'BDY004', 'kategori_code' => 'BDY', 'description' => 'Full body set Honda Vario 125cc', 'stock' => 5, 'late_fee' => 9000],
            ['name' => 'Set Body Honda PCX', 'code' => 'BDY005', 'kategori_code' => 'BDY', 'description' => 'Full body set Honda PCX 150cc', 'stock' => 3, 'late_fee' => 12000],
            ['name' => 'Set Body Yamaha Mio', 'code' => 'BDY006', 'kategori_code' => 'BDY', 'description' => 'Full body set Yamaha Mio', 'stock' => 7, 'late_fee' => 8000],
            ['name' => 'Set Body Yamaha Mio J', 'code' => 'BDY007', 'kategori_code' => 'BDY', 'description' => 'Full body set Yamaha Mio J', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Set Body Yamaha Mio M3', 'code' => 'BDY008', 'kategori_code' => 'BDY', 'description' => 'Full body set Yamaha Mio M3', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Set Body Yamaha NMAX', 'code' => 'BDY009', 'kategori_code' => 'BDY', 'description' => 'Full body set Yamaha NMAX', 'stock' => 3, 'late_fee' => 12000],
            ['name' => 'Set Body Yamaha Aerox', 'code' => 'BDY010', 'kategori_code' => 'BDY', 'description' => 'Full body set Yamaha Aerox', 'stock' => 4, 'late_fee' => 12000],

            // Tools (TLS)
            ['name' => 'Toolkit Set Yamaha', 'code' => 'TLS001', 'kategori_code' => 'TLS', 'description' => 'Complete toolkit Yamaha original', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Toolkit Set Honda', 'code' => 'TLS002', 'kategori_code' => 'TLS', 'description' => 'Complete toolkit Honda original', 'stock' => 12, 'late_fee' => 5000],
            ['name' => 'Impact Wrench 650W', 'code' => 'TLS003', 'kategori_code' => 'TLS', 'description' => 'Impact wrench 650W for heavy duty', 'stock' => 5, 'late_fee' => 7000],
            ['name' => 'Impact Wrench 1000W', 'code' => 'TLS004', 'kategori_code' => 'TLS', 'description' => 'Impact wrench 1000W industrial', 'stock' => 3, 'late_fee' => 10000],
            ['name' => 'Socket Set 1/2 inch 40pcs', 'code' => 'TLS005', 'kategori_code' => 'TLS', 'description' => 'Complete socket set 1/2 inch 40 pieces', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Socket Set 3/8 inch 32pcs', 'code' => 'TLS006', 'kategori_code' => 'TLS', 'description' => 'Complete socket set 3/8 inch 32 pieces', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Screwdriver Set 15pcs', 'code' => 'TLS007', 'kategori_code' => 'TLS', 'description' => 'Professional screwdriver set 15 pieces', 'stock' => 15, 'late_fee' => 4000],
            ['name' => 'Torque Wrench 1/2 inch', 'code' => 'TLS008', 'kategori_code' => 'TLS', 'description' => 'Torque wrench 1/2 inch 5-100Nm', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Torque Wrench 3/8 inch', 'code' => 'TLS009', 'kategori_code' => 'TLS', 'description' => 'Torque wrench 3/8 inch 3-60Nm', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Plier Set 8pcs', 'code' => 'TLS010', 'kategori_code' => 'TLS', 'description' => 'Complete plier set 8 pieces', 'stock' => 10, 'late_fee' => 5000],

            // Elektrikal (ELK)
            ['name' => 'CDI Honda Beat FI', 'code' => 'ELK001', 'kategori_code' => 'ELK', 'description' => 'CDI unit Honda Beat Fuel Injection', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'CDI Honda Vario 125', 'code' => 'ELK002', 'kategori_code' => 'ELK', 'description' => 'CDI unit Honda Vario 125cc', 'stock' => 7, 'late_fee' => 6000],
            ['name' => 'CDI Yamaha Mio J', 'code' => 'ELK003', 'kategori_code' => 'ELK', 'description' => 'CDI unit Yamaha Mio J', 'stock' => 9, 'late_fee' => 6000],
            ['name' => 'CDI Yamaha NMAX', 'code' => 'ELK004', 'kategori_code' => 'ELK', 'description' => 'CDI unit Yamaha NMAX', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Spool Coil Honda', 'code' => 'ELK005', 'kategori_code' => 'ELK', 'description' => 'High performance spool coil Honda', 'stock' => 12, 'late_fee' => 4000],
            ['name' => 'Spool Coil Yamaha', 'code' => 'ELK006', 'kategori_code' => 'ELK', 'description' => 'High performance spool coil Yamaha', 'stock' => 12, 'late_fee' => 4000],
            ['name' => 'Regulator Rectifier Honda', 'code' => 'ELK007', 'kategori_code' => 'ELK', 'description' => 'Voltage regulator rectifier Honda', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Regulator Rectifier Yamaha', 'code' => 'ELK008', 'kategori_code' => 'ELK', 'description' => 'Voltage regulator rectifier Yamaha', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Starter Motor Honda', 'code' => 'ELK009', 'kategori_code' => 'ELK', 'description' => 'Electric starter motor Honda', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Starter Motor Yamaha', 'code' => 'ELK010', 'kategori_code' => 'ELK', 'description' => 'Electric starter motor Yamaha', 'stock' => 6, 'late_fee' => 8000],

            // Knalpot (KNP)
            ['name' => 'Knalpot Honda Beat STD', 'code' => 'KNP001', 'kategori_code' => 'KNP', 'description' => 'Knalpot standard Honda Beat', 'stock' => 8, 'late_fee' => 5000],
            ['name' => 'Knalpot Honda Beat Racing', 'code' => 'KNP002', 'kategori_code' => 'KNP', 'description' => 'Knalpot racing Honda Beat', 'stock' => 6, 'late_fee' => 7000],
            ['name' => 'Knalpot Honda Vario STD', 'code' => 'KNP003', 'kategori_code' => 'KNP', 'description' => 'Knalpot standard Honda Vario', 'stock' => 7, 'late_fee' => 5000],
            ['name' => 'Knalpot Yamaha Mio STD', 'code' => 'KNP004', 'kategori_code' => 'KNP', 'description' => 'Knalpot standard Yamaha Mio', 'stock' => 9, 'late_fee' => 5000],
            ['name' => 'Knalpot Yamaha Mio Racing', 'code' => 'KNP005', 'kategori_code' => 'KNP', 'description' => 'Knalpot racing Yamaha Mio', 'stock' => 5, 'late_fee' => 7000],
            ['name' => 'Knalpot Yamaha NMAX STD', 'code' => 'KNP006', 'kategori_code' => 'KNP', 'description' => 'Knalpot standard Yamaha NMAX', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Knalpot Yamaha NMAX Racing', 'code' => 'KNP007', 'kategori_code' => 'KNP', 'description' => 'Knalpot racing Yamaha NMAX', 'stock' => 4, 'late_fee' => 10000],
            ['name' => 'Knalpot Suzuki Satria FU', 'code' => 'KNP008', 'kategori_code' => 'KNP', 'description' => 'Knalpot Suzuki Satria FU', 'stock' => 5, 'late_fee' => 7000],
            ['name' => 'Knalpot Kawasaki Ninja 150', 'code' => 'KNP009', 'kategori_code' => 'KNP', 'description' => 'Knalpot Kawasaki Ninja 150', 'stock' => 3, 'late_fee' => 9000],
            ['name' => 'Knalpot Kawasaki Ninja 250', 'code' => 'KNP010', 'kategori_code' => 'KNP', 'description' => 'Knalpot Kawasaki Ninja 250', 'stock' => 2, 'late_fee' => 12000],

            // Roda (RDA)
            ['name' => 'Ban Depan IRC 80/80-17', 'code' => 'RDA001', 'kategori_code' => 'RDA', 'description' => 'Ban depan IRC ukuran 80/80-17', 'stock' => 15, 'late_fee' => 4000],
            ['name' => 'Ban Belakang IRC 100/80-17', 'code' => 'RDA002', 'kategori_code' => 'RDA', 'description' => 'Ban belakang IRC ukuran 100/80-17', 'stock' => 15, 'late_fee' => 4000],
            ['name' => 'Ban Depan Corsa 90/80-17', 'code' => 'RDA003', 'kategori_code' => 'RDA', 'description' => 'Ban depan Corsa ukuran 90/80-17', 'stock' => 12, 'late_fee' => 4000],
            ['name' => 'Ban Belakang Corsa 110/80-17', 'code' => 'RDA004', 'kategori_code' => 'RDA', 'description' => 'Ban belakang Corsa ukuran 110/80-17', 'stock' => 12, 'late_fee' => 4000],
            ['name' => 'Velg Racing Honda Beat', 'code' => 'RDA005', 'kategori_code' => 'RDA', 'description' => 'Velg racing aluminum Honda Beat', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Velg Racing Yamaha Mio', 'code' => 'RDA006', 'kategori_code' => 'RDA', 'description' => 'Velg racing aluminum Yamaha Mio', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Velg Racing Honda Vario', 'code' => 'RDA007', 'kategori_code' => 'RDA', 'description' => 'Velg racing aluminum Honda Vario', 'stock' => 7, 'late_fee' => 6000],
            ['name' => 'Velg Racing Yamaha NMAX', 'code' => 'RDA008', 'kategori_code' => 'RDA', 'description' => 'Velg racing aluminum Yamaha NMAX', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Ban Dalam 17 inch', 'code' => 'RDA009', 'kategori_code' => 'RDA', 'description' => 'Ban dalam ukuran 17 inch', 'stock' => 20, 'late_fee' => 2000],
            ['name' => 'Ban Luar Tubeless 17 inch', 'code' => 'RDA010', 'kategori_code' => 'RDA', 'description' => 'Ban luar tubeless 17 inch', 'stock' => 20, 'late_fee' => 3000],

            // Rem (REM)
            ['name' => 'Disc Brake Depan Honda', 'code' => 'REM001', 'kategori_code' => 'REM', 'description' => 'Disc brake system depan Honda', 'stock' => 10, 'late_fee' => 7000],
            ['name' => 'Disc Brake Belakang Honda', 'code' => 'REM002', 'kategori_code' => 'REM', 'description' => 'Disc brake system belakang Honda', 'stock' => 8, 'late_fee' => 7000],
            ['name' => 'Disc Brake Depan Yamaha', 'code' => 'REM003', 'kategori_code' => 'REM', 'description' => 'Disc brake system depan Yamaha', 'stock' => 10, 'late_fee' => 7000],
            ['name' => 'Disc Brake Belakang Yamaha', 'code' => 'REM004', 'kategori_code' => 'REM', 'description' => 'Disc brake system belakang Yamaha', 'stock' => 8, 'late_fee' => 7000],
            ['name' => 'Brake Pad Depan Honda', 'code' => 'REM005', 'kategori_code' => 'REM', 'description' => 'Brake pad depan Honda', 'stock' => 15, 'late_fee' => 3000],
            ['name' => 'Brake Pad Belakang Honda', 'code' => 'REM006', 'kategori_code' => 'REM', 'description' => 'Brake pad belakang Honda', 'stock' => 15, 'late_fee' => 3000],
            ['name' => 'Brake Pad Depan Yamaha', 'code' => 'REM007', 'kategori_code' => 'REM', 'description' => 'Brake pad depan Yamaha', 'stock' => 15, 'late_fee' => 3000],
            ['name' => 'Brake Pad Belakang Yamaha', 'code' => 'REM008', 'kategori_code' => 'REM', 'description' => 'Brake pad belakang Yamaha', 'stock' => 15, 'late_fee' => 3000],
            ['name' => 'Master Cylinder Depan', 'code' => 'REM009', 'kategori_code' => 'REM', 'description' => 'Brake master cylinder depan', 'stock' => 8, 'late_fee' => 5000],
            ['name' => 'Master Cylinder Belakang', 'code' => 'REM010', 'kategori_code' => 'REM', 'description' => 'Brake master cylinder belakang', 'stock' => 8, 'late_fee' => 5000],

            // Suspensi (SPS)
            ['name' => 'Shock Depan Honda Beat', 'code' => 'SPS001', 'kategori_code' => 'SPS', 'description' => 'Shock absorber depan Honda Beat', 'stock' => 10, 'late_fee' => 6000],
            ['name' => 'Shock Belakang Honda Beat', 'code' => 'SPS002', 'kategori_code' => 'SPS', 'description' => 'Shock absorber belakang Honda Beat', 'stock' => 10, 'late_fee' => 6000],
            ['name' => 'Shock Depan Yamaha Mio', 'code' => 'SPS003', 'kategori_code' => 'SPS', 'description' => 'Shock absorber depan Yamaha Mio', 'stock' => 10, 'late_fee' => 6000],
            ['name' => 'Shock Belakang Yamaha Mio', 'code' => 'SPS004', 'kategori_code' => 'SPS', 'description' => 'Shock absorber belakang Yamaha Mio', 'stock' => 10, 'late_fee' => 6000],
            ['name' => 'Shock Depan Yamaha NMAX', 'code' => 'SPS005', 'kategori_code' => 'SPS', 'description' => 'Shock absorber depan Yamaha NMAX', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Shock Belakang Yamaha NMAX', 'code' => 'SPS006', 'kategori_code' => 'SPS', 'description' => 'Shock absorber belakang Yamaha NMAX', 'stock' => 6, 'late_fee' => 8000],
            ['name' => 'Shock Depan Honda Vario', 'code' => 'SPS007', 'kategori_code' => 'SPS', 'description' => 'Shock absorber depan Honda Vario', 'stock' => 8, 'late_fee' => 7000],
            ['name' => 'Shock Belakang Honda Vario', 'code' => 'SPS008', 'kategori_code' => 'SPS', 'description' => 'Shock absorber belakang Honda Vario', 'stock' => 8, 'late_fee' => 7000],
            ['name' => 'Shock Depan Suzuki Satria', 'code' => 'SPS009', 'kategori_code' => 'SPS', 'description' => 'Shock absorber depan Suzuki Satria', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Shock Belakang Suzuki Satria', 'code' => 'SPS010', 'kategori_code' => 'SPS', 'description' => 'Shock absorber belakang Suzuki Satria', 'stock' => 5, 'late_fee' => 8000],

            // Transmisi (TRM)
            ['name' => 'Gear Set Honda Beat', 'code' => 'TRM001', 'kategori_code' => 'TRM', 'description' => 'Complete gear set Honda Beat', 'stock' => 12, 'late_fee' => 5000],
            ['name' => 'Gear Set Yamaha Mio', 'code' => 'TRM002', 'kategori_code' => 'TRM', 'description' => 'Complete gear set Yamaha Mio', 'stock' => 12, 'late_fee' => 5000],
            ['name' => 'Gear Set Honda Vario', 'code' => 'TRM003', 'kategori_code' => 'TRM', 'description' => 'Complete gear set Honda Vario', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Gear Set Yamaha NMAX', 'code' => 'TRM004', 'kategori_code' => 'TRM', 'description' => 'Complete gear set Yamaha NMAX', 'stock' => 8, 'late_fee' => 7000],
            ['name' => 'Rantai Honda 428', 'code' => 'TRM005', 'kategori_code' => 'TRM', 'description' => 'Rantai keteng Honda 428', 'stock' => 15, 'late_fee' => 4000],
            ['name' => 'Rantai Yamaha 428', 'code' => 'TRM006', 'kategori_code' => 'TRM', 'description' => 'Rantai keteng Yamaha 428', 'stock' => 15, 'late_fee' => 4000],
            ['name' => 'Rantai Kawasaki 520', 'code' => 'TRM007', 'kategori_code' => 'TRM', 'description' => 'Rantai keteng Kawasaki 520', 'stock' => 10, 'late_fee' => 6000],
            ['name' => 'Gear Depan 14T Honda', 'code' => 'TRM008', 'kategori_code' => 'TRM', 'description' => 'Gear depan 14T Honda', 'stock' => 20, 'late_fee' => 3000],
            ['name' => 'Gear Belakang 38T Honda', 'code' => 'TRM009', 'kategori_code' => 'TRM', 'description' => 'Gear belakang 38T Honda', 'stock' => 20, 'late_fee' => 3000],
            ['name' => 'Kampas Kopling Honda', 'code' => 'TRM010', 'kategori_code' => 'TRM', 'description' => 'Kampas kopling Honda', 'stock' => 15, 'late_fee' => 4000],

            // Lampu (LMP)
            ['name' => 'Headlamp LED Honda Beat', 'code' => 'LMP001', 'kategori_code' => 'LMP', 'description' => 'LED headlamp Honda Beat', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Headlamp LED Yamaha Mio', 'code' => 'LMP002', 'kategori_code' => 'LMP', 'description' => 'LED headlamp Yamaha Mio', 'stock' => 8, 'late_fee' => 6000],
            ['name' => 'Headlamp LED Honda Vario', 'code' => 'LMP003', 'kategori_code' => 'LMP', 'description' => 'LED headlamp Honda Vario', 'stock' => 6, 'late_fee' => 7000],
            ['name' => 'Headlamp LED Yamaha NMAX', 'code' => 'LMP004', 'kategori_code' => 'LMP', 'description' => 'LED headlamp Yamaha NMAX', 'stock' => 5, 'late_fee' => 8000],
            ['name' => 'Stoplamp LED Honda', 'code' => 'LMP005', 'kategori_code' => 'LMP', 'description' => 'LED stoplamp Honda', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Stoplamp LED Yamaha', 'code' => 'LMP006', 'kategori_code' => 'LMP', 'description' => 'LED stoplamp Yamaha', 'stock' => 10, 'late_fee' => 5000],
            ['name' => 'Sein LED Honda', 'code' => 'LMP007', 'kategori_code' => 'LMP', 'description' => 'LED sein Honda', 'stock' => 12, 'late_fee' => 3000],
            ['name' => 'Sein LED Yamaha', 'code' => 'LMP008', 'kategori_code' => 'LMP', 'description' => 'LED sein Yamaha', 'stock' => 12, 'late_fee' => 3000],
            ['name' => 'Mika Lampu Depan', 'code' => 'LMP009', 'kategori_code' => 'LMP', 'description' => 'Mika lampu depan', 'stock' => 15, 'late_fee' => 2000],
            ['name' => 'Mika Lampu Belakang', 'code' => 'LMP010', 'kategori_code' => 'LMP', 'description' => 'Mika lampu belakang', 'stock' => 15, 'late_fee' => 2000],
        ];

        foreach ($realMotors as $motor) {
            $kategori = $kategoris->where('code', $motor['kategori_code'])->first();
            
            AlatMotor::create([
                'name' => $motor['name'],
                'code' => $motor['code'],
                'kategori_id' => $kategori->id,
                'description' => $motor['description'],
                'stock' => $motor['stock'],
                'late_fee_per_day' => $motor['late_fee'],
                'image' => 'alat-motors/motor.jpg',
                'status' => 'available',
            ]);
        }
    }
}
