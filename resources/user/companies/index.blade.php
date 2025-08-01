@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container">
    <h1 class="my-4">会社一覧</h1>
    <div class="mb-3">
        <a href="{{ route('companies.create') }}" class="btn btn-success">新規登録</a>
    </div>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>#</th>
                <th>会社名</th>
                <th>所在地</th>
                <th>電話番号</th>
                <th>FAX番号</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($companies as $company)
                <tr>
                    <td>{{ $loop->iteration }}</td>
                    <td>{{ $company->company_name }}</td>
                    <td>{{ $company->address }}</td>
                    <td>{{ $company->phone_number }}</td>
                    <td>{{ $company->fax_number }}</td>
                    <td>
                        <a href="{{ route('companies.show', $company->company_id) }}" class="btn btn-info btn-sm">詳細</a>
                        <a href="{{ route('companies.edit', $company->company_id) }}" class="btn btn-warning btn-sm">編集</a>
                        <form action="{{ route('companies.destroy', $company->company_id) }}" method="POST" style="display:inline;">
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