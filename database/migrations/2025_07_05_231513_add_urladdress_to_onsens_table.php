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
        Schema::table('onsens', function (Blueprint $table) {
            $table->string('urladdress')->nullable()->after('address');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        // urladdressカラムが存在しない場合のエラー回避のため一時的にコメントアウト
        // Schema::table('onsens', function (Blueprint $table) {
        //     $table->dropColumn('urladdress');
        // });
    }
};
