<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class StoreBranchSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
    \App\Models\StoreBranch::create(['name' => 'Vapi Branch']);
    \App\Models\StoreBranch::create(['name' => 'Surat Branch']);
    \App\Models\StoreBranch::create(['name' => 'Ahmedabad Branch']);
    \App\Models\StoreBranch::create(['name' => 'Rajkot Branch']);
    }
}
