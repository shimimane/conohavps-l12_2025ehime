@extends('layouts.app')
@section('content')
<div class="container">
    <h1>イベント新規作成</h1>
    <form action="{{ route('events.store') }}" method="POST">
        @csrf
        @include('events.partials.form')
        <button type="submit" class="btn btn-primary">登録</button>
    </form>
</div>
@endsection
