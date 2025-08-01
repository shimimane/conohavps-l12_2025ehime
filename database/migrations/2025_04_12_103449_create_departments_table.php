<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateDepartmentsTable extends Migration
{
    public function up()
    {
        Schema::create('departments', function (Blueprint $table) {
            $table->id('department_id')->comment('部署ID');
            $table->unsignedBigInteger('company_id')->comment('会社ID');
            $table->string('department_name', 255)->comment('部署名');
            $table->timestamps();

            $table->foreign('company_id')
                ->references('company_id') // companiesテーブルの主キー名に合わせる
                ->on('companies')
                ->onDelete('restrict')
                ->onUpdate('cascade');
        });
    }

    public function down()
    {
        Schema::dropIfExists('departments');
    }
}
