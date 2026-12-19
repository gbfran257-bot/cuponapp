<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (!Schema::hasColumn('businesses', 'location_mode')) {
            Schema::table('businesses', function (Blueprint $table) {
                $table->string('location_mode', 10)->default('precisa')->after('phone');
            });
        }
    }

    public function down(): void
    {
        Schema::table('businesses', function (Blueprint $table) {
            $table->dropColumn('location_mode');
        });
    }
};