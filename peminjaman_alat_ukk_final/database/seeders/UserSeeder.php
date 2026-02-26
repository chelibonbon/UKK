<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        // Real Indonesian names and data
        $adminData = [
            ['name' => 'Budi Santoso', 'email' => 'budi.santoso@workshop.com', 'phone' => '08123456701', 'address' => 'Jl. Sudirman No. 123, Jakarta Pusat, DKI Jakarta 10110'],
            ['name' => 'Siti Nurhaliza', 'email' => 'siti.nurhaliza@workshop.com', 'phone' => '08123456702', 'address' => 'Jl. Thamrin No. 456, Jakarta Pusat, DKI Jakarta 10250'],
            ['name' => 'Ahmad Fauzi', 'email' => 'ahmad.fauzi@workshop.com', 'phone' => '08123456703', 'address' => 'Jl. Gatot Subroto No. 789, Jakarta Selatan, DKI Jakarta 12190'],
            ['name' => 'Dewi Lestari', 'email' => 'dewi.lestari@workshop.com', 'phone' => '08123456704', 'address' => 'Jl. Rasuna Said No. 321, Jakarta Selatan, DKI Jakarta 12950'],
            ['name' => 'Eko Prasetyo', 'email' => 'eko.prasetyo@workshop.com', 'phone' => '08123456705', 'address' => 'Jl. MH Thamrin No. 654, Jakarta Pusat, DKI Jakarta 10310'],
        ];

        $petugasData = [
            ['name' => 'Rudi Hermawan', 'email' => 'rudi.hermawan@workshop.com', 'phone' => '08234567801', 'address' => 'Jl. Dago No. 234, Bandung, Jawa Barat 40161'],
            ['name' => 'Indah Permata', 'email' => 'indah.permata@workshop.com', 'phone' => '08234567802', 'address' => 'Jl. Braga No. 567, Bandung, Jawa Barat 40111'],
            ['name' => 'Hendra Wijaya', 'email' => 'hendra.wijaya@workshop.com', 'phone' => '08234567803', 'address' => 'Jl. Sukajadi No. 890, Bandung, Jawa Barat 40162'],
            ['name' => 'Maya Sari', 'email' => 'maya.sari@workshop.com', 'phone' => '08234567804', 'address' => 'Jl. Cihampelas No. 123, Bandung, Jawa Barat 40171'],
            ['name' => 'Fajar Nugroho', 'email' => 'fajar.nugroho@workshop.com', 'phone' => '08234567805', 'address' => 'Jl. Asia Afrika No. 456, Bandung, Jawa Barat 40261'],
            ['name' => 'Ratna Dewi', 'email' => 'ratna.dewi@workshop.com', 'phone' => '08234567806', 'address' => 'Jl. Ir. H. Juanda No. 789, Bandung, Jawa Barat 40135'],
            ['name' => 'Bambang Sutrisno', 'email' => 'bambang.sutrisno@workshop.com', 'phone' => '08234567807', 'address' => 'Jl. Lembong No. 321, Bandung, Jawa Barat 40113'],
            ['name' => 'Wati Susilawati', 'email' => 'wati.susilawati@workshop.com', 'phone' => '08234567808', 'address' => 'Jl. Merdeka No. 654, Bandung, Jawa Barat 40117'],
            ['name' => 'Agus Salim', 'email' => 'agus.salim@workshop.com', 'phone' => '08234567809', 'address' => 'Jl. Riau No. 890, Bandung, Jawa Barat 40115'],
            ['name' => 'Fitri Handayani', 'email' => 'fitri.handayani@workshop.com', 'phone' => '08234567810', 'address' => 'Jl. ABC No. 111, Bandung, Jawa Barat 40112'],
            ['name' => 'Doni Pratama', 'email' => 'doni.pratama@workshop.com', 'phone' => '08234567811', 'address' => 'Jl. Setiabudi No. 222, Bandung, Jawa Barat 40154'],
            ['name' => 'Lina Marlina', 'email' => 'lina.marlina@workshop.com', 'phone' => '08234567812', 'address' => 'Jl. Ciumbuleuit No. 333, Bandung, Jawa Barat 40142'],
            ['name' => 'Toni Kusuma', 'email' => 'toni.kusuma@workshop.com', 'phone' => '08234567813', 'address' => 'Jl. Dalem Kaum No. 444, Bandung, Jawa Barat 40116'],
            ['name' => 'Sri Rezeki', 'email' => 'sri.rezeki@workshop.com', 'phone' => '08234567814', 'address' => 'Jl. Pahlawan No. 555, Bandung, Jawa Barat 40116'],
            ['name' => 'Yudi Cahyono', 'email' => 'yudi.cahyono@workshop.com', 'phone' => '08234567815', 'address' => 'Jl. Sumatra No. 666, Bandung, Jawa Barat 40115'],
        ];

        $peminjamData = [
            ['name' => 'Andi Wijaya', 'email' => 'andi.wijaya@gmail.com', 'phone' => '08345678901', 'address' => 'Jl. Rungkut Industri No. 1, Surabaya, Jawa Timur 60193'],
            ['name' => 'Siti Aminah', 'email' => 'siti.aminah@gmail.com', 'phone' => '08345678902', 'address' => 'Jl. Gubeng Pojok No. 2, Surabaya, Jawa Timur 60281'],
            ['name' => 'Muhammad Rizki', 'email' => 'muhammad.rizki@gmail.com', 'phone' => '08345678903', 'address' => 'Jl. Ahmad Yani No. 3, Surabaya, Jawa Timur 60243'],
            ['name' => 'Diana Putri', 'email' => 'diana.putri@gmail.com', 'phone' => '08345678904', 'address' => 'Jl. Diponegoro No. 4, Surabaya, Jawa Timur 60241'],
            ['name' => 'Bambang Sutanto', 'email' => 'bambang.sutanto@gmail.com', 'phone' => '08345678905', 'address' => 'Jl. Basuki Rahmat No. 5, Surabaya, Jawa Timur 60271'],
            ['name' => 'Rina Susanti', 'email' => 'rina.susanti@gmail.com', 'phone' => '08345678906', 'address' => 'Jl. Embong Malang No. 6, Surabaya, Jawa Timur 60261'],
            ['name' => 'Hendra Kusumo', 'email' => 'hendra.kusumo@gmail.com', 'phone' => '08345678907', 'address' => 'Jl. Tunjungan No. 7, Surabaya, Jawa Timur 60275'],
            ['name' => 'Maya Anggraini', 'email' => 'maya.anggraini@gmail.com', 'phone' => '08345678908', 'address' => 'Jl. Pemuda No. 8, Surabaya, Jawa Timur 60275'],
            ['name' => 'Fadli Muhammad', 'email' => 'fadli.muhammad@gmail.com', 'phone' => '08345678909', 'address' => 'Jl. Ngagel Jaya No. 9, Surabaya, Jawa Timur 60284'],
            ['name' => 'Nurul Hidayah', 'email' => 'nurul.hidayah@gmail.com', 'phone' => '08345678910', 'address' => 'Jl. Manyar Kertoarjo No. 10, Surabaya, Jawa Timur 60185'],
            ['name' => 'Reza Pratama', 'email' => 'reza.pratama@gmail.com', 'phone' => '08345678911', 'address' => 'Jl. Sukolilo No. 11, Surabaya, Jawa Timur 60111'],
            ['name' => 'Fitri Rahayu', 'email' => 'fitri.rahayu@gmail.com', 'phone' => '08345678912', 'address' => 'Jl. Dharmahusada No. 12, Surabaya, Jawa Timur 60285'],
            ['name' => 'Rizal Ahmad', 'email' => 'rizal.ahmad@gmail.com', 'phone' => '08345678913', 'address' => 'Jl. Raya Darmo No. 13, Surabaya, Jawa Timur 60241'],
            ['name' => 'Sarah Amelia', 'email' => 'sarah.amelia@gmail.com', 'phone' => '08345678914', 'address' => 'Jl. Kertajaya No. 14, Surabaya, Jawa Timur 60286'],
            ['name' => 'Dedi Setiawan', 'email' => 'dedi.setiawan@gmail.com', 'phone' => '08345678915', 'address' => 'Jl. Sukomanunggal No. 15, Surabaya, Jawa Timur 60189'],
            ['name' => 'Lisa Permata', 'email' => 'lisa.permata@gmail.com', 'phone' => '08345678916', 'address' => 'Jl. Graha Family No. 16, Surabaya, Jawa Timur 60116'],
            ['name' => 'Yogi Pratama', 'email' => 'yogi.pratama@gmail.com', 'phone' => '08345678917', 'address' => 'Jl. HR Muhammad No. 17, Surabaya, Jawa Timur 60226'],
            ['name' => 'Citra Dewi', 'email' => 'citra.dewi@gmail.com', 'phone' => '08345678918', 'address' => 'Jl. Mayjen Sungkono No. 18, Surabaya, Jawa Timur 60225'],
            ['name' => 'Arif Rahman', 'email' => 'arif.rahman@gmail.com', 'phone' => '08345678919', 'address' => 'Jl. Adityawarman No. 19, Surabaya, Jawa Timur 60231'],
            ['name' => 'Nita Susanti', 'email' => 'nita.susanti@gmail.com', 'phone' => '08345678920', 'address' => 'Jl. Jemursari No. 20, Surabaya, Jawa Timur 60237'],
            ['name' => 'Bayu Santoso', 'email' => 'bayu.santoso@gmail.com', 'phone' => '08345678921', 'address' => 'Jl. Ketintang No. 21, Surabaya, Jawa Timur 60231'],
            ['name' => 'Winda Anggraeni', 'email' => 'winda.anggraeni@gmail.com', 'phone' => '08345678922', 'address' => 'Jl. Jagir Wonokromo No. 22, Surabaya, Jawa Timur 60244'],
            ['name' => 'Firman Hidayat', 'email' => 'firman.hidayat@gmail.com', 'phone' => '08345678923', 'address' => 'Jl. Ahmad Yani No. 23, Surabaya, Jawa Timur 60243'],
            ['name' => 'Ratna Asmara', 'email' => 'ratna.asmara@gmail.com', 'phone' => '08345678924', 'address' => 'Jl. Raya Gelora No. 24, Surabaya, Jawa Timur 60239'],
            ['name' => 'Teguh Prasetyo', 'email' => 'teguh.prasetyo@gmail.com', 'phone' => '08345678925', 'address' => 'Jl. Kendangsari No. 25, Surabaya, Jawa Timur 60292'],
            ['name' => 'Dewi Kartika', 'email' => 'dewi.kartika@gmail.com', 'phone' => '08345678926', 'address' => 'Jl. Raya Merr No. 26, Surabaya, Jawa Timur 60141'],
            ['name' => 'Eko Wibowo', 'email' => 'eko.wibowo@gmail.com', 'phone' => '08345678927', 'address' => 'Jl. Kalijudan No. 27, Surabaya, Jawa Timur 60165'],
            ['name' => 'Siti Nurjanah', 'email' => 'siti.nurjanah@gmail.com', 'phone' => '08345678928', 'address' => 'Jl. Dupak No. 28, Surabaya, Jawa Timur 60176'],
            ['name' => 'Joko Susilo', 'email' => 'joko.susilo@gmail.com', 'phone' => '08345678929', 'address' => 'Jl. Kedungdoro No. 29, Surabaya, Jawa Timur 60261'],
            ['name' => 'Ani Wijaya', 'email' => 'ani.wijaya@gmail.com', 'phone' => '08345678930', 'address' => 'Jl. Bubutan No. 30, Surabaya, Jawa Timur 60174'],
            ['name' => 'Hadi Prabowo', 'email' => 'hadi.prabowo@gmail.com', 'phone' => '08345678931', 'address' => 'Jl. Simokerto No. 31, Surabaya, Jawa Timur 60142'],
            ['name' => 'Yuni Astuti', 'email' => 'yuni.astuti@gmail.com', 'phone' => '08345678932', 'address' => 'Jl. Tembaan No. 32, Surabaya, Jawa Timur 60175'],
            ['name' => 'Irfan Hakim', 'email' => 'irfan.hakim@gmail.com', 'phone' => '08345678933', 'address' => 'Jl. Pacar Keling No. 33, Surabaya, Jawa Timur 60231'],
            ['name' => 'Lia Marlina', 'email' => 'lia.marlina@gmail.com', 'phone' => '08345678934', 'address' => 'Jl. Tambak Asri No. 34, Surabaya, Jawa Timur 60162'],
            ['name' => 'Doni Saputra', 'email' => 'doni.saputra@gmail.com', 'phone' => '08345678935', 'address' => 'Jl. Kenjeran No. 35, Surabaya, Jawa Timur 60177'],
            ['name' => 'Vera Susanti', 'email' => 'vera.susanti@gmail.com', 'phone' => '08345678936', 'address' => 'Jl. Kebun Bibit No. 36, Surabaya, Jawa Timur 60237'],
            ['name' => 'Ricky Fernando', 'email' => 'ricky.fernando@gmail.com', 'phone' => '08345678937', 'address' => 'Jl. Raya Prapen No. 37, Surabaya, Jawa Timur 60178'],
            ['name' => 'Sandra Dewi', 'email' => 'sandra.dewi@gmail.com', 'phone' => '08345678938', 'address' => 'Jl. Raya Kendung No. 38, Surabaya, Jawa Timur 60179'],
            ['name' => 'Antonius Budi', 'email' => 'antonius.budi@gmail.com', 'phone' => '08345678939', 'address' => 'Jl. Karah No. 39, Surabaya, Jawa Timur 60224'],
            ['name' => 'Chintya Rahma', 'email' => 'chintya.rahma@gmail.com', 'phone' => '08345678940', 'address' => 'Jl. Medokan Ayu No. 40, Surabaya, Jawa Timur 60285'],
            ['name' => 'David Susanto', 'email' => 'david.susanto@gmail.com', 'phone' => '08345678941', 'address' => 'Jl. Raya Mulyosari No. 41, Surabaya, Jawa Timur 60127'],
            ['name' => 'Eva Permata', 'email' => 'eva.permata@gmail.com', 'phone' => '08345678942', 'address' => 'Jl. Raya Kalirungkut No. 42, Surabaya, Jawa Timur 60144'],
            ['name' => 'Fajar Sidik', 'email' => 'fajar.sidik@gmail.com', 'phone' => '08345678943', 'address' => 'Jl. Raya Sukodono No. 43, Surabaya, Jawa Timur 60123'],
            ['name' => 'Gina Lestari', 'email' => 'gina.lestari@gmail.com', 'phone' => '08345678944', 'address' => 'Jl. Raya Tenggilis No. 44, Surabaya, Jawa Timur 60292'],
            ['name' => 'Hendra Gunawan', 'email' => 'hendra.gunawan@gmail.com', 'phone' => '08345678945', 'address' => 'Jl. Raya Wonorejo No. 45, Surabaya, Jawa Timur 60238'],
            ['name' => 'Indra Lesmana', 'email' => 'indra.lesmana@gmail.com', 'phone' => '08345678946', 'address' => 'Jl. Raya Wonorejo No. 46, Surabaya, Jawa Timur 60238'],
            ['name' => 'Julia Rahman', 'email' => 'julia.rahman@gmail.com', 'phone' => '08345678947', 'address' => 'Jl. Raya Semolowaru No. 47, Surabaya, Jawa Timur 60178'],
            ['name' => 'Kevin Pratama', 'email' => 'kevin.pratama@gmail.com', 'phone' => '08345678948', 'address' => 'Jl. Raya Nginden No. 48, Surabaya, Jawa Timur 60118'],
            ['name' => 'Linda Sari', 'email' => 'linda.sari@gmail.com', 'phone' => '08345678949', 'address' => 'Jl. Raya Jemursari No. 49, Surabaya, Jawa Timur 60237'],
            ['name' => 'Muhammad Yusuf', 'email' => 'muhammad.yusuf@gmail.com', 'phone' => '08345678950', 'address' => 'Jl. Raya Kendangsari No. 50, Surabaya, Jawa Timur 60292'],
            ['name' => 'Novita Anggraini', 'email' => 'novita.anggraini@gmail.com', 'phone' => '08345678951', 'address' => 'Jl. Raya Gayungan No. 51, Surabaya, Jawa Timur 60235'],
            ['name' => 'Omar Hakim', 'email' => 'omar.hakim@gmail.com', 'phone' => '08345678952', 'address' => 'Jl. Raya Darmo Harapan No. 52, Surabaya, Jawa Timur 60187'],
            ['name' => 'Putri Permata', 'email' => 'putri.permata@gmail.com', 'phone' => '08345678953', 'address' => 'Jl. Raya Wiyung No. 53, Surabaya, Jawa Timur 60228'],
            ['name' => 'Qori Amalia', 'email' => 'qori.amalia@gmail.com', 'phone' => '08345678954', 'address' => 'Jl. Raya Manunggal No. 54, Surabaya, Jawa Timur 60189'],
            ['name' => 'Rizky Ananda', 'email' => 'rizky.ananda@gmail.com', 'phone' => '08345678955', 'address' => 'Jl. Raya Lontar No. 55, Surabaya, Jawa Timur 60216'],
            ['name' => 'Siti Aisyah', 'email' => 'siti.aisyah@gmail.com', 'phone' => '08345678956', 'address' => 'Jl. Raya Babatan No. 56, Surabaya, Jawa Timur 60227'],
            ['name' => 'Toni Sutrisno', 'email' => 'toni.sutrisno@gmail.com', 'phone' => '08345678957', 'address' => 'Jl. Raya Sambikerep No. 57, Surabaya, Jawa Timur 60198'],
            ['name' => 'Umar Khayam', 'email' => 'umar.khayam@gmail.com', 'phone' => '08345678958', 'address' => 'Jl. Raya Lakarsantri No. 58, Surabaya, Jawa Timur 60219'],
            ['name' => 'Vina Oktavia', 'email' => 'vina.oktavia@gmail.com', 'phone' => '08345678959', 'address' => 'Jl. Raya Benowo No. 59, Surabaya, Jawa Timur 60199'],
            ['name' => 'Wahyu Hidayat', 'email' => 'wahyu.hidayat@gmail.com', 'phone' => '08345678960', 'address' => 'Jl. Raya Pakal No. 60, Surabaya, Jawa Timur 60195'],
            ['name' => 'Xena Carolina', 'email' => 'xena.carolina@gmail.com', 'phone' => '08345678961', 'address' => 'Jl. Raya Asemrowo No. 61, Surabaya, Jawa Timur 60182'],
            ['name' => 'Yoga Pratama', 'email' => 'yoga.pratama@gmail.com', 'phone' => '08345678962', 'address' => 'Jl. Raya Tambak Langon No. 62, Surabaya, Jawa Timur 60163'],
            ['name' => 'Zahra Amalia', 'email' => 'zahra.amalia@gmail.com', 'phone' => '08345678963', 'address' => 'Jl. Raya Morokrembangan No. 63, Surabaya, Jawa Timur 60166'],
            ['name' => 'Adi Nugroho', 'email' => 'adi.nugroho@gmail.com', 'phone' => '08345678964', 'address' => 'Jl. Raya Perak Barat No. 64, Surabaya, Jawa Timur 60165'],
            ['name' => 'Bella Santika', 'email' => 'bella.santika@gmail.com', 'phone' => '08345678965', 'address' => 'Jl. Raya Krembangan No. 65, Surabaya, Jawa Timur 60175'],
            ['name' => 'Cahyo Budi', 'email' => 'cahyo.budi@gmail.com', 'phone' => '08345678966', 'address' => 'Jl. Raya Dupak No. 66, Surabaya, Jawa Timur 60176'],
            ['name' => 'Diana Kartika', 'email' => 'diana.kartika@gmail.com', 'phone' => '08345678967', 'address' => 'Jl. Raya Moro No. 67, Surabaya, Jawa Timur 60177'],
            ['name' => 'Eko Setiawan', 'email' => 'eko.setiawan@gmail.com', 'phone' => '08345678968', 'address' => 'Jl. Raya Tanjung Perak No. 68, Surabaya, Jawa Timur 60165'],
            ['name' => 'Fitri Handayani', 'email' => 'fitri.handayani@gmail.com', 'phone' => '08345678969', 'address' => 'Jl. Raya Ujung No. 69, Surabaya, Jawa Timur 60155'],
            ['name' => 'Gani Prasetyo', 'email' => 'gani.prasetyo@gmail.com', 'phone' => '08345678970', 'address' => 'Jl. Raya Kembang Jepun No. 70, Surabaya, Jawa Timur 60162'],
            ['name' => 'Hesti Wulandari', 'email' => 'hesti.wulandari@gmail.com', 'phone' => '08345678971', 'address' => 'Jl. Raya Pecundrian No. 71, Surabaya, Jawa Timur 60162'],
            ['name' => 'Iwan Setiawan', 'email' => 'iwan.setiawan@gmail.com', 'phone' => '08345678972', 'address' => 'Jl. Raya Bubutan No. 72, Surabaya, Jawa Timur 60174'],
            ['name' => 'Juli Rahmawati', 'email' => 'juli.rahmawati@gmail.com', 'phone' => '08345678973', 'address' => 'Jl. Raya Kapasan No. 73, Surabaya, Jawa Timur 60146'],
            ['name' => 'Kusno Wijoyo', 'email' => 'kusno.wijoyo@gmail.com', 'phone' => '08345678974', 'address' => 'Jl. Raya Simo No. 74, Surabaya, Jawa Timur 60181'],
            ['name' => 'Lestari Permata', 'email' => 'lestari.permata@gmail.com', 'phone' => '08345678975', 'address' => 'Jl. Raya Simomulyo No. 75, Surabaya, Jawa Timur 60181'],
            ['name' => 'Maman Abdurahman', 'email' => 'maman.abdurahman@gmail.com', 'phone' => '08345678976', 'address' => 'Jl. Raya Babadan No. 76, Surabaya, Jawa Timur 60181'],
            ['name' => 'Nani Suryani', 'email' => 'nani.suryani@gmail.com', 'phone' => '08345678977', 'address' => 'Jl. Raya Kranggan No. 77, Surabaya, Jawa Timur 60182'],
            ['name' => 'Opang Saefudin', 'email' => 'opang.saefudin@gmail.com', 'phone' => '08345678978', 'address' => 'Jl. Raya Pagesangan No. 78, Surabaya, Jawa Timur 60231'],
            ['name' => 'Paijo Sutrisno', 'email' => 'paijo.sutrisno@gmail.com', 'phone' => '08345678979', 'address' => 'Jl. Raya Karang Pilang No. 79, Surabaya, Jawa Timur 60221'],
            ['name' => 'Qosim Salim', 'email' => 'qosim.salim@gmail.com', 'phone' => '08345678980', 'address' => 'Jl. Raya Waru No. 80, Surabaya, Jawa Timur 60233'],
        ];

        // Create admin users
        foreach ($adminData as $admin) {
            User::create([
                'name' => $admin['name'],
                'email' => $admin['email'],
                'password' => Hash::make('password'),
                'role' => 'admin',
                'phone' => $admin['phone'],
                'address' => $admin['address'],
            ]);
        }

        // Create petugas users
        foreach ($petugasData as $petugas) {
            User::create([
                'name' => $petugas['name'],
                'email' => $petugas['email'],
                'password' => Hash::make('password'),
                'role' => 'petugas',
                'phone' => $petugas['phone'],
                'address' => $petugas['address'],
            ]);
        }

        // Create peminjam users
        foreach ($peminjamData as $peminjam) {
            User::create([
                'name' => $peminjam['name'],
                'email' => $peminjam['email'],
                'password' => Hash::make('password'),
                'role' => 'peminjam',
                'phone' => $peminjam['phone'],
                'address' => $peminjam['address'],
            ]);
        }
    }
}
