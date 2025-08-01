<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateCompaniesTable extends Migration
{
    public function up()
    {
        Schema::create('companies', function (Blueprint $table) {
            $table->id('company_id')->comment('会社ID');
            $table->string('company_name', 255)->comment('会社名');
            $table->string('address', 255)->nullable()->comment('所在地');
            $table->string('phone_number', 20)->nullable()->comment('電話番号');
            $table->string('fax_number', 20)->nullable()->comment('FAX番号');
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('companies');
    }
}