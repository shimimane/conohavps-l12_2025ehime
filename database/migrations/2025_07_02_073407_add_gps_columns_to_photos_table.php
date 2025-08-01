<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('photos', function (Blueprint $table) {
            $table->decimal('latitude', 10, 8)->nullable()->after('height'); // 緯度
            $table->decimal('longitude', 11, 8)->nullable()->after('latitude'); // 経度
            $table->string('gps_altitude')->nullable()->after('longitude'); // 高度
            $table->string('gps_timestamp')->nullable()->after('gps_altitude'); // GPS撮影時刻
            $table->string('location_name')->nullable()->after('gps_timestamp'); // 位置名（オプション）
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('photos', function (Blueprint $table) {
            $table->dropColumn(['latitude', 'longitude', 'gps_altitude', 'gps_timestamp', 'location_name']);
        });
    }
};
