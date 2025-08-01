@extends('layouts.bs.app')
@section('content')
@extends('layouts.bs.member-navigation')
<div class="container">
    <h1>イベント一覧</h1>
    <a href="{{ route('events.create') }}" class="btn btn-primary mb-3">新規作成</a>
    @if(session('success'))
    <div class="alert alert-success">{{ session('success') }}</div>
    @endif
    <table class="table">
        <thead>
            <tr>
                <th>ID</th>
                <th>イベント名</th>
                <th>開催日時</th>
                <th>主催者</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach($events as $event)
            <tr>
                <td>{{ $event->id }}</td>
                <td><a href="{{ route('events.show', $event) }}">{{ $event->name }}</a></td>
                <td>{{ $event->event_datetime }}</td>
                <td>{{ $event->organizer }}</td>
                <td>
                    <a href="{{ route('events.edit', $event) }}" class="btn btn-sm btn-warning">編集</a>
                    <form action="{{ route('events.destroy', $event) }}" method="POST" style="display:inline-block;">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('本当に削除しますか？')">削除</button>
                    </form>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection