<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateRamensTable extends Migration
{
    public function up()
    {
        Schema::create('ramens', function (Blueprint $table) {
            $table->integer('position')->primary();
            $table->string('url', 255)->nullable();
            $table->string('name', 255)->nullable();
            $table->text('description')->nullable();
            $table->string('image', 255)->nullable();
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('ramens');
    }
}
