@extends('layouts.app')
@section('content')
<div class="container">
    <h1>イベント詳細</h1>
    <table class="table">
        <tr><th>ID</th><td>{{ $event->id }}</td></tr>
        <tr><th>イベント名</th><td>{{ $event->name }}</td></tr>
        <tr><th>開催日時</th><td>{{ $event->event_datetime }}</td></tr>
        <tr><th>主催者</th><td>{{ $event->organizer }}</td></tr>
        <tr><th>開催場所</th><td>{{ $event->location }}</td></tr>
        <tr><th>開始日時</th><td>{{ $event->event_start }}</td></tr>
        <tr><th>終了日時</th><td>{{ $event->event_end }}</td></tr>
        <tr><th>詳細</th><td>{{ $event->detail }}</td></tr>
        <tr><th>メモ</th><td>{{ $event->memo }}</td></tr>
    </table>
    <a href="{{ route('events.edit', $event) }}" class="btn btn-warning">編集</a>
    <a href="{{ route('events.index') }}" class="btn btn-secondary">一覧へ戻る</a>
</div>
@endsection
