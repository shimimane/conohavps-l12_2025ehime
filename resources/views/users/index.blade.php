@extends('layouts.bs.app')

@section('content')
    @include('layouts.bs.admin-navigation')

    <div class="container">
        <h1 class="my-4">ユーザ一覧</h1>
        <div class="mb-3">
            <a href="{{ route('users.create') }}" class="btn btn-success">新規登録</a>
        </div>
        <table class="table table-bordered">
            <thead>
                <tr>
                    <th>#</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($users as $user)
                    <tr>
                        <td>{{ $loop->iteration }}</td>
                        <td>{{ $user->name }}</td>
                        <td>{{ $user->email }}</td>
                        <td>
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
                        </td>
                        <td>
                            <a href="{{ route('users.show', $user->id) }}" class="btn btn-info btn-sm">View</a>
                            <a href="{{ route('users.edit', $user->id) }}" class="btn btn-warning btn-sm">Edit</a>
                            <form action="{{ route('users.destroy', $user->id) }}" method="POST" style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm"
                                    onclick="return confirm('Are you sure?')">Delete</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
@endsection
