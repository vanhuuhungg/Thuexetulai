<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\User;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        User::create([
            'hoten' => 'tuanthanh',
            'sdt' => '0852214566',
            'cccd' =>'085412547852',
            'email' => 'admin@example.com',
            'password' => Hash::make('123456'), // Bạn nên sử dụng mật khẩu mạnh hơn
            'idrole' => 1, // 1 là vai trò admin
        ]);
    }
}
