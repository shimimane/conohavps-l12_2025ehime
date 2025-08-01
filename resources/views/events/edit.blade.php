@extends('layouts.app')
@section('content')
<div class="container">
    <h1>イベント編集</h1>
    <form action="{{ route('events.update', $event) }}" method="POST">
        @csrf
        @method('PUT')
        @include('events.partials.form')
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection
