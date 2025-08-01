<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up()
    {
        Schema::create('teams', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('name')->comment('チーム名');
            $table->unsignedBigInteger('event_id')->comment('events.id とリンク（参加イベント）');
            $table->unsignedBigInteger('user_id')->comment('users.id とリンク（代表ユーザー）');
            $table->string('address')->nullable()->comment('住所');
            $table->string('tel', 50)->nullable()->comment('電話番号');
            $table->timestamps();

            $table->index('event_id');
            $table->index('user_id');
        });
    }

    public function down()
    {
        Schema::dropIfExists('teams');
    }
};
