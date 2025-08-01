<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateConstructionTypesTable extends Migration
{
    public function up()
    {
        Schema::create('construction_types', function (Blueprint $table) {
            $table->id('construction_type_id')->comment('工事種別ID');
            $table->string('construction_type_name', 255)->unique()->comment('工事種別名');
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('construction_types');
    }
}
