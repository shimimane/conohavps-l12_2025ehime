<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateRoadstationsTable extends Migration
{
    public function up()
    {
        Schema::create('roadstations', function (Blueprint $table) {
            $table->id();
            $table->string('prefectures', 70)->nullable()->comment('県名');
            $table->string('Stationname', 26)->nullable()->comment('駅 名');
            $table->string('Registrationtimes', 4)->nullable()->comment('登録回');
            $table->string('Registrationdate', 6)->nullable()->comment('登録年月');
            $table->string('Location', 20)->nullable()->comment('所在地');
            $table->string('Hpaddress', 216)->nullable()->comment('ホームページアドレス');
            $table->text('memo')->nullable()->comment('メモ');
            $table->string('address', 100)->nullable()->comment('住所');
            $table->string('tel', 20)->nullable()->comment('電話番号');
            $table->string('businesshours', 20)->nullable()->comment('営業時間');
            $table->string('holiday', 20)->nullable()->comment('定休日');
            $table->string('parking', 20)->nullable()->comment('駐車場');
            $table->string('access', 100)->nullable()->comment('アクセス');
            $table->string('facilities', 100)->nullable()->comment('施設');
            $table->string('service', 100)->nullable()->comment('サービス');
            $table->string('event', 100)->nullable()->comment('イベント');
            $table->string('product', 100)->nullable()->comment('商品');
            $table->string('food', 100)->nullable()->comment('食事');
            $table->string('souvenir', 100)->nullable()->comment('お土産');
            $table->string('onsen', 100)->nullable()->comment('温泉');
            $table->string('campsite', 100)->nullable()->comment('キャンプ場');
            $table->string('experience', 100)->nullable()->comment('体験');
            $table->string('other', 100)->nullable()->comment('その他');
            $table->string('image1', 100)->nullable()->comment('画像1');
            $table->string('image2', 100)->nullable()->comment('画像2');
            $table->string('image3', 100)->nullable()->comment('画像3');
            $table->string('image4', 100)->nullable()->comment('画像4');
            $table->string('image5', 100)->nullable()->comment('画像5');
            $table->timestamps();
        });
    }

    public function down()
    {
        Schema::dropIfExists('roadstations');
    }
}
