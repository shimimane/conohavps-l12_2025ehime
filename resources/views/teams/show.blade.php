@extends('layouts.bs.app')
@section('content')
@extends('layouts.bs.member-navigation')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-12 col-lg-10">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-4">
            <dl>
                <dt>チーム名</dt>
                <dd>{{ $team->name }}</dd>
                <dt>イベント</dt>
                <dd>{{ $team->event->name ?? '' }}</dd>
                <dt>代表ユーザー</dt>
                <dd>{{ $team->user->name ?? '' }}</dd>
                <dt>住所</dt>
                <dd>{{ $team->address }}</dd>
                <dt>電話番号</dt>
                <dd>{{ $team->tel }}</dd>
            </dl>
            <a href="{{ route('teams.edit', $team) }}" class="btn btn-primary">編集</a>
            <form method="POST" action="{{ route('teams.destroy', $team) }}" style="display:inline-block;">
                @csrf
                @method('DELETE')
                <button type="submit" class="btn btn-danger" onclick="return confirm('本当に削除しますか？')">削除</button>
            </form>
            <a href="{{ route('teams.index') }}" class="btn btn-secondary">一覧へ戻る</a>
            </div>
        </div>
    </div>
</div>
@endsection