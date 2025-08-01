<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateEventsTable extends Migration
{
    public function up()
    {
        Schema::create('events', function (Blueprint $table) {
            $table->bigIncrements('id');
            $table->string('name')->comment('イベント名');
            $table->dateTime('event_datetime')->nullable()->comment('開催日時');
            $table->string('organizer', 256)->nullable()->comment('主催者');
            $table->string('location', 256)->nullable()->comment('開催場所');
            $table->dateTime('event_start')->nullable()->comment('開始日時');
            $table->dateTime('event_end')->nullable()->comment('終了日時');
            $table->text('detail')->nullable()->comment('詳細');
            $table->text('memo')->nullable()->comment('メモ');
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('events');
    }
}
