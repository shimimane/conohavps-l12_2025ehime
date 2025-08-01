@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">ユーザー詳細</h1>
    <div class="card">
        <div class="card-body">
            <h5 class="card-title">名前</h5>
            <p class="card-text">{{ $user->name }}</p>

            <h5 class="card-title">メールアドレス</h5>
            <p class="card-text">{{ $user->email }}</p>

            <h5 class="card-title">メール確認日時</h5>
            <p class="card-text">{{ $user->email_verified_at ? $user->email_verified_at->format('Y-m-d H:i:s') : '未確認' }}</p>

            <h5 class="card-title">役割</h5>
            <p class="card-text">
                @switch($user->role)
                    @case(0)
                        ゲスト
                        @break
                    @case(1)
                        メンバー
                        @break
                    @case(2)
                        管理メンバー
                        @break
                    @case(3)
                        オーナー
                        @break
                    @case(9)
                        システム
                        @break
                    @default
                        不明
                @endswitch
            </p>

            <h5 class="card-title">作成日時</h5>
            <p class="card-text">{{ $user->created_at->format('Y-m-d H:i:s') }}</p>

            <h5 class="card-title">更新日時</h5>
            <p class="card-text">{{ $user->updated_at->format('Y-m-d H:i:s') }}</p>
        </div>
    </div>
    <a href="{{ route('users.index') }}" class="btn btn-secondary mt-3">戻る</a>
</div>
@endsection
