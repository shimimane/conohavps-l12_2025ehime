@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container">
    <h1 class="my-4">部署一覧</h1>
    <div class="mb-3">
        <a href="{{ route('departments.create') }}" class="btn btn-success">新規登録</a>
    </div>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>#</th>
                <th>会社名</th>
                <th>部署名</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($departments as $department)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $department->company->company_name }}</td>
                    <td>{{ $department->department_name }}</td>
                    <td>
                        <a href="{{ route('departments.show', $department->department_id) }}" class="btn btn-info btn-sm">詳細</a>
                        <a href="{{ route('departments.edit', $department->department_id) }}" class="btn btn-warning btn-sm">編集</a>
                        <form action="{{ route('departments.destroy', $department->department_id) }}" method="POST" style="display:inline;">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('本当に削除しますか？')">削除</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
</div>
@endsection
