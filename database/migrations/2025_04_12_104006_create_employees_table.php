<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateEmployeesTable extends Migration
{
    public function up()
    {
        Schema::create('employees', function (Blueprint $table) {
            $table->id('employee_id')->comment('社員ID');
            $table->unsignedBigInteger('company_id')->comment('会社ID');
            $table->unsignedBigInteger('department_id')->nullable()->comment('部署ID');
            $table->unsignedBigInteger('position_id')->nullable()->comment('役職ID');
            $table->string('employee_code', 50)->unique()->comment('社員コード');
            $table->string('employee_name', 255)->comment('社員名');
            $table->string('email', 255)->unique()->nullable()->comment('メールアドレス');
            $table->string('phone_number', 20)->nullable()->comment('電話番号');
            $table->date('hire_date')->nullable()->comment('入社日');
            $table->timestamps();

            $table->foreign('company_id')
                ->references('company_id') // companiesテーブルのプライマリキー
                ->on('companies')
                ->onDelete('restrict')
                ->onUpdate('cascade');

            $table->foreign('department_id')
                ->references('department_id')
                ->on('departments')
                ->onDelete('set null')
                ->onUpdate('cascade');

            $table->foreign('position_id')
                ->references('id')
                ->on('positions')
                ->onDelete('set null')
                ->onUpdate('cascade');
        });
    }

    public function down()
    {
        Schema::dropIfExists('employees');
    }
}
