@extends('layouts.bs.app')

@section('content')
    <h1>社員一覧</h1>
    <a href="{{ route('employees.create') }}">新規登録</a>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>社員コード</th>
                <th>社員名</th>
                <th>会社名</th>
                <th>部署名</th>
                <th>役職名</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($employees as $employee)
                <tr>
                    <td>{{ $employee->employee_id }}</td>
                    <td>{{ $employee->employee_code }}</td>
                    <td>{{ $employee->employee_name }}</td>
                    <td>{{ $employee->company->company_name }}</td>
                    <td>{{ $employee->department->department_name ?? 'なし' }}</td>
                    <td>{{ $employee->position->position_name ?? 'なし' }}</td>
                    <td>
                        <a href="{{ route('employees.show', $employee) }}">詳細</a>
                        <a href="{{ route('employees.edit', $employee) }}">編集</a>
                        <form action="{{ route('employees.destroy', $employee) }}" method="POST" style="display:inline;">
                            @csrf
                            @method('DELETE')
                            <button type="submit">削除</button>
                        </form>
                    </td>
                </tr>
            @endforeach
        </tbody>
    </table>
@endsection
