<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('tourist_spots', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('name')->comment('観光地名');
            $table->text('description')->nullable()->comment('説明');
            $table->string('address')->nullable()->comment('住所');
            $table->string('tel', 50)->nullable()->comment('電話番号');
            $table->string('website')->nullable()->comment('ウェブサイトURL');
            $table->string('access')->nullable()->comment('アクセス方法');
            $table->string('opening_hours')->nullable()->comment('営業時間');
            $table->string('holiday')->nullable()->comment('定休日');
            $table->string('image_url')->nullable()->comment('画像URL');
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('tourist_spots');
    }
};
