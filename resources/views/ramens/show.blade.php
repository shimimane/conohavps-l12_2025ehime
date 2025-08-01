@extends('layouts.bs.app')


@section('header')
    <div class="header">
        <h2>ラーメン詳細</h2>
    </div>
@endsection

@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">

        <div class="ramen">
            <h3>{{ $ramen->name }}</h3>
            <p>{{ $ramen->description }}</p>
            @if ($ramen->url)
                <p><a href="{{ $ramen->url }}">詳細を見る</a></p>
            @endif
            @if ($ramen->image)
                <img src="{{ $ramen->image }}" alt="{{ $ramen->name }}">
            @endif
        </div>
        <a href="{{ route('ramens.edit', $ramen->position) }}" class="btn btn-primary">編集</a>
        <a href="{{ route('ramens.index') }}" class="btn btn-primary">一覧</a>
    </div>
@endsection
