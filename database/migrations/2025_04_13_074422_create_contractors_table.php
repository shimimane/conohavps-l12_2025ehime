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
        Schema::create('contractors', function (Blueprint $table) {
            $table->id('contractor_id'); // 工事業者ID
            $table->string('contractor_name')->comment('工事業者名'); // 工事業者名
            $table->string('address')->nullable()->comment('所在地'); // 所在地
            $table->string('phone_number', 20)->nullable()->comment('電話番号'); // 電話番号
            $table->string('fax_number', 20)->nullable()->comment('FAX番号'); // FAX番号
            $table->string('contact_person')->nullable()->comment('担当者名'); // 担当者名
            $table->timestamps(); // 作成日時と更新日時
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('contractors');
    }
};
