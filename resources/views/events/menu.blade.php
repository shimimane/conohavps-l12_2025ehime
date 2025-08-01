@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.event-navigation')
<div class="container mt-4">
    <h1>イベント専用メニュー</h1>
    <p>ここはログインしたイベント会員のみがアクセスできるページです。</p>
    <ul>
        <li>メニュー1</li>
        <li>メニュー2</li>
        <li>メニュー3</li>
    </ul>
</div>
@endsection