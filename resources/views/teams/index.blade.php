@extends('layouts.bs.app')
@section('content')
@include('layouts.bs.member-navigation')
<div class="container-fluid">
    <div class="row justify-content-center">
        <div class="col-12 col-xl-9">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-4">
                @if(session('success'))
                <div class="alert alert-success">{{ session('success') }}</div>
                @endif
                <a href="{{ route('teams.create') }}" class="btn btn-primary mb-3">新規作成</a>
                <form method="GET" class="mb-3 d-flex flex-wrap gap-2 align-items-end">
                    <div>
                        <label class="form-label">イベント</label>
                        <select name="event_id" class="form-select">
                            <option value="">すべて</option>
                            @foreach($events as $event)
                                <option value="{{ $event->id }}" @if(request('event_id') == $event->id) selected @endif>{{ $event->name }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div>
                        <label class="form-label">イベント開始年月日</label>
                        <input type="date" name="event_start" class="form-control" value="{{ request('event_start') }}">
                    </div>
                    <div>
                        <label class="form-label">チーム名</label>
                        <input type="text" name="team_name" class="form-control" value="{{ request('team_name') }}">
                    </div>
                    <div>
                        <button type="submit" class="btn btn-secondary">絞り込み</button>
                    </div>
                </form>
                <table class="table">
                    <thead>
                        <tr>
                            <th><a href="?sort=event_name&direction={{ request('direction', 'asc') == 'asc' ? 'desc' : 'asc' }}">イベント</a></th>
                            <th><a href="?sort=event_start&direction={{ request('direction', 'asc') == 'asc' ? 'desc' : 'asc' }}">イベント開始年月日</a></th>
                            <th><a href="?sort=team_name&direction={{ request('direction', 'asc') == 'asc' ? 'desc' : 'asc' }}">チーム名</a></th>
                            <th>代表ユーザー</th>
                            <th>住所</th>
                            <th>電話番号</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($teams as $team)
                        <tr>
                            <td>{{ $team->event->name ?? '' }}</td>
                            <td>{{ $team->event->event_start ?? '' }}</td>
                            <td><a href="{{ route('teams.show', $team) }}">{{ $team->name }}</a></td>
                            <td>{{ $team->user->name ?? '' }}</td>
                            <td>{{ $team->address }}</td>
                            <td>{{ $team->tel }}</td>
                            <td>
                                <a href="{{ route('teams.edit', $team) }}" class="btn btn-sm btn-primary">編集</a>
                                <form method="POST" action="{{ route('teams.destroy', $team) }}" style="display:inline-block;">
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
        </div>
    </div>
</div>
@endsection