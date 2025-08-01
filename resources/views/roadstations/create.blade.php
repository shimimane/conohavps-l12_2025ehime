@extends('layouts.bs.app')

@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">
        <h1>新しい道の駅を追加</h1>
        <form action="{{ route('roadstations.store') }}" method="POST">
            @csrf
            <div class="form-group">
                <label for="prefectures">県名</label>
                <input type="text" name="prefectures" class="form-control">
            </div>
            <div class="form-group">
                <label for="Stationname">駅名</label>
                <input type="text" name="Stationname" class="form-control">
            </div>
            <div class="form-group">
                <label for="Registrationtimes">登録回</label>
                <input type="text" name="Registrationtimes" class="form-control">
            </div>
            <div class="form-group">
                <label for="Registrationdate">登録年月</label>
                <input type="text" name="Registrationdate" class="form-control">
            </div>
            <div class="form-group">
                <label for="Location">所在地</label>
                <input type="text" name="Location" class="form-control">
            </div>
            <div class="form-group">
                <label for="Hpaddress">ホームページアドレス</label>
                <input type="text" name="Hpaddress" class="form-control">
            </div>
            <div class="form-group">
                <label for="memo">メモ</label>
                <textarea name="memo" class="form-control"></textarea>
            </div>
            <div class="form-group">
                <label for="address">住所</label>
                <input type="text" name="address" class="form-control">
            </div>
            <div class="form-group">
                <label for="tel">電話番号</label>
                <input type="text" name="tel" class="form-control">
            </div>
            <div class="form-group">
                <label for="businesshours">営業時間</label>
                <input type="text" name="businesshours" class="form-control">
            </div>
            <div class="form-group">
                <label for="holiday">定休日</label>
                <input type="text" name="holiday" class="form-control">
            </div>
            <div class="form-group">
                <label for="parking">駐車場</label>
                <input type="text" name="parking" class="form-control">
            </div>
            <div class="form-group">
                <label for="access">アクセス</label>
                <input type="text" name="access" class="form-control">
            </div>
            <div class="form-group">
                <label for="facilities">施設</label>
                <input type="text" name="facilities" class="form-control">
            </div>
            <div class="form-group">
                <label for="service">サービス</label>
                <input type="text" name="service" class="form-control">
            </div>
            <div class="form-group">
                <label for="event">イベント</label>
                <input type="text" name="event" class="form-control">
            </div>
            <div class="form-group">
                <label for="product">商品</label>
                <input type="text" name="product" class="form-control">
            </div>
            <div class="form-group">
                <label for="food">食事</label>
                <input type="text" name="food" class="form-control">
            </div>
            <div class="form-group">
                <label for="souvenir">お土産</label>
                <input type="text" name="souvenir" class="form-control">
            </div>
            <div class="form-group">
                <label for="onsen">温泉</label>
                <input type="text" name="onsen" class="form-control">
            </div>
            <div class="form-group">
                <label for="campsite">キャンプ場</label>
                <input type="text" name="campsite" class="form-control">
            </div>
            <div class="form-group">
                <label for="experience">体験</label>
                <input type="text" name="experience" class="form-control">
            </div>
            <div class="form-group">
                <label for="other">その他</label>
                <input type="text" name="other" class="form-control">
            </div>
            <div class="form-group">
                <label for="image1">画像1</label>
                <input type="text" name="image1" class="form-control">
            </div>
            <div class="form-group">
                <label for="image2">画像2</label>
                <input type="text" name="image2" class="form-control">
            </div>
            <div class="form-group">
                <label for="image3">画像3</label>
                <input type="text" name="image3" class="form-control">
            </div>
            <div class="form-group">
                <label for="image4">画像4</label>
                <input type="text" name="image4" class="form-control">
            </div>
            <div class="form-group">
                <label for="image5">画像5</label>
                <input type="text" name="image5" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">追加</button>
        </form>
    </div>
@endsection
