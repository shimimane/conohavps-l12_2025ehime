@extends('layouts.bs.app')
@section('content')
@extends('layouts.bs.member-navigation')
<div class="container">
    <div class="row justify-content-center">
        <div class="col-12 col-lg-10">
            <div class="bg-white overflow-hidden shadow-xl sm:rounded-lg p-4">
            <form method="POST" action="{{ route('teams.update', $team) }}">
                @csrf
                @method('PUT')
                <div class="mb-3">
                    <label class="form-label">チーム名</label>
                    <input type="text" name="name" class="form-control" value="{{ old('name', $team->name) }}" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">イベント</label>
                    <select name="event_id" class="form-control" required>
                        @foreach($events as $event)
                        <option value="{{ $event->id }}" @if($event->id == $team->event_id) selected @endif>{{ $event->name }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label">代表ユーザー</label>
                    <select name="user_id" class="form-control" required>
                        @foreach($users as $user)
                        <option value="{{ $user->id }}" @if($user->id == $team->user_id) selected @endif>{{ $user->name }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="mb-3">
                    <label class="form-label">住所</label>
                    <input type="text" name="address" class="form-control" value="{{ old('address', $team->address) }}">
                </div>
                <div class="mb-3">
                    <label class="form-label">電話番号</label>
                    <input type="text" name="tel" class="form-control" value="{{ old('tel', $team->tel) }}">
                </div>
                <button type="submit" class="btn btn-primary">更新</button>
            </form>
            </div>
        </div>
    </div>
</div>
@endsection