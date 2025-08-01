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
        Schema::create('photos', function (Blueprint $table) {
            $table->id();
            $table->string('title')->nullable(); // 写真のタイトル
            $table->string('description')->nullable(); // 写真の説明
            $table->string('filename'); // ファイル名
            $table->string('original_name'); // 元のファイル名
            $table->string('file_path'); // ファイルパス
            $table->string('file_url'); // 公開URL
            $table->string('mime_type'); // MIMEタイプ
            $table->integer('file_size'); // ファイルサイズ（バイト）
            $table->integer('width')->nullable(); // 画像の幅
            $table->integer('height')->nullable(); // 画像の高さ
            $table->unsignedBigInteger('user_id')->nullable(); // アップロードしたユーザー
            $table->timestamps();
            
            $table->foreign('user_id')->references('id')->on('users')->onDelete('set null');
            $table->index(['user_id', 'created_at']);
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('photos');
    }
};
