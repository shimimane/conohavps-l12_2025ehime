@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">ユーザー編集</h1>
    <form action="{{ route('users.update', $user->id) }}" method="POST">
        @csrf
        @method('PUT')
        <div class="mb-3">
            <label for="name" class="form-label">名前</label>
            <input type="text" class="form-control" id="name" name="name" value="{{ old('name', $user->name) }}" required>
        </div>
        <div class="mb-3">
            <label for="email" class="form-label">メールアドレス</label>
            <input type="email" class="form-control" id="email" name="email" value="{{ old('email', $user->email) }}" required>
        </div>
        <div class="mb-3">
            <label for="password" class="form-label">パスワード (変更する場合のみ入力)</label>
            <input type="password" class="form-control" id="password" name="password">
        </div>
        <div class="mb-3">
            <label for="role" class="form-label">役割</label>
            <select class="form-select" id="role" name="role">
                <option value="0" {{ $user->role == 0 ? 'selected' : '' }}>ゲスト</option>
                <option value="1" {{ $user->role == 1 ? 'selected' : '' }}>メンバー</option>
                <option value="2" {{ $user->role == 2 ? 'selected' : '' }}>管理メンバー</option>
                <option value="3" {{ $user->role == 3 ? 'selected' : '' }}>オーナー</option>
                <option value="9" {{ $user->role == 9 ? 'selected' : '' }}>システム</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection