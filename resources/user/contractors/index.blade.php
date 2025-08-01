@extends('layouts.bs.app')

@section('content')
<div class="container">
    <h1>工事業者一覧</h1>
    <a href="{{ route('contractors.create') }}" class="btn btn-primary">新規登録</a>
    <table class="table">
        <thead>
            <tr>
                <th>ID</th>
                <th>工事業者名</th>
                <th>所在地</th>
                <th>電話番号</th>
                <th>担当者名</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach($contractors as $contractor)
            <tr>
                <td>{{ $contractor->contractor_id }}</td>
                <td>{{ $contractor->contractor_name }}</td>
                <td>{{ $contractor->address }}</td>
                <td>{{ $contractor->phone_number }}</td>
                <td>{{ $contractor->contact_person }}</td>
                <td>
                    <a href="{{ route('contractors.show', $contractor) }}" class="btn btn-info">詳細</a>
                    <a href="{{ route('contractors.edit', $contractor) }}" class="btn btn-warning">編集</a>
                    <form action="{{ route('contractors.destroy', $contractor) }}" method="POST" style="display:inline;">
                        @csrf
                        @method('DELETE')
                        <button type="submit" class="btn btn-danger">削除</button>
                    </form>
                </td>
            </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection
