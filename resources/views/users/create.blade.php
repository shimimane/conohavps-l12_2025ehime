@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">ユーザー作成</h1>
    <form action="{{ route('users.store') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="name" class="form-label">名前</label>
            <input type="text" class="form-control" id="name" name="name" required>
        </div>
        <div class="mb-3">
            <label for="email" class="form-label">メールアドレス</label>
            <input type="email" class="form-control" id="email" name="email" required>
        </div>
        <div class="mb-3">
            <label for="password" class="form-label">パスワード</label>
            <input type="password" class="form-control" id="password" name="password" required>
        </div>
        <div class="mb-3">
            <label for="role" class="form-label">役割</label>
            <select class="form-select" id="role" name="role">
                <option value="0">ゲスト</option>
                <option value="1">メンバー</option>
                <option value="2">管理メンバー</option>
                <option value="3">オーナー</option>
                <option value="9">システム</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">作成</button>
    </form>
</div>
@endsection