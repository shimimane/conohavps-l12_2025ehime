@extends('layouts.bs.app')

@section('header')
    <div class="header">
        <h2>道の駅詳細</h2>
    </div>
@endsection

@section('content')
@include('layouts.bs.user-navigation')
    <div class="container my-3">
        <div class="roadstation">
            <h3>{{ $roadstation->Stationname }}</h3>
            <p>県名: {{ $roadstation->prefectures }}</p>
            <p>登録回: {{ $roadstation->Registrationtimes }}</p>
            <p>登録年月: {{ $roadstation->Registrationdate }}</p>
            <p>所在地: {{ $roadstation->Location }}</p>
            <p>住所: {{ $roadstation->address }}</p>
            <p>電話番号: {{ $roadstation->tel }}</p>
            <p>営業時間: {{ $roadstation->businesshours }}</p>
            <p>定休日: {{ $roadstation->holiday }}</p>
            <p>駐車場: {{ $roadstation->parking }}</p>
            <p>アクセス: {{ $roadstation->access }}</p>
            <p>施設: {{ $roadstation->facilities }}</p>
            <p>サービス: {{ $roadstation->service }}</p>
            <p>イベント: {{ $roadstation->event }}</p>
            <p>商品: {{ $roadstation->product }}</p>
            <p>食事: {{ $roadstation->food }}</p>
            <p>お土産: {{ $roadstation->souvenir }}</p>
            <p>温泉: {{ $roadstation->onsen }}</p>
            <p>キャンプ場: {{ $roadstation->campsite }}</p>
            <p>体験: {{ $roadstation->experience }}</p>
            <p>その他: {{ $roadstation->other }}</p>
            <p>メモ: {{ $roadstation->memo }}</p>
            <p>ホームページアドレス: <a href="{{ $roadstation->Hpaddress }}" target="_blank">{{ $roadstation->Hpaddress }}</a></p>
            @if ($roadstation->image1)
                <img src="{{ $roadstation->image1 }}" alt="画像1">
            @endif
            @if ($roadstation->image2)
                <img src="{{ $roadstation->image2 }}" alt="画像2">
            @endif
            @if ($roadstation->image3)
                <img src="{{ $roadstation->image3 }}" alt="画像3">
            @endif
            @if ($roadstation->image4)
                <img src="{{ $roadstation->image4 }}" alt="画像4">
            @endif
            @if ($roadstation->image5)
                <img src="{{ $roadstation->image5 }}" alt="画像5">
            @endif
        </div>
        <a href="{{ route('roadstations.edit', $roadstation->id) }}" class="btn btn-primary">編集</a>
        <a href="{{ route('roadstations.index') }}" class="btn btn-primary">一覧</a>
    </div>
@endsection
