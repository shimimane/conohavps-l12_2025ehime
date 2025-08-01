@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container mt-5">
    <h1 class="mb-4">役職一覧</h1>
    <a href="{{ route('positions.create') }}" class="btn btn-primary mb-3">新規登録</a>
    <div class="table-responsive">
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>役職名</th>
                    <th>操作</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($positions as $position)
                    <tr>
                        <td>{{ $position->id }}</td>
                        <td>{{ $position->name }}</td>
                        <td>
                            <a href="{{ route('positions.show', $position) }}" class="btn btn-info btn-sm">詳細</a>
                            <a href="{{ route('positions.edit', $position) }}" class="btn btn-warning btn-sm">編集</a>
                            <form action="{{ route('positions.destroy', $position) }}" method="POST" style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('本当に削除しますか？')">削除</button>
                            </form>
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="3" class="text-center">役職が登録されていません。</td>
                    </tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection
