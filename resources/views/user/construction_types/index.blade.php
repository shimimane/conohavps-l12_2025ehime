@extends('layouts.bs.app')

@section('content')
    <h1>工事種別一覧</h1>
    <a href="{{ route('construction_types.create') }}">新規登録</a>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>工事種別名</th>
                <th>操作</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($constructionTypes as $constructionType)
                <tr>
                    <td>{{ $constructionType->construction_type_id }}</td>
                    <td>{{ $constructionType->construction_type_name }}</td>
                    <td>
                        <a href="{{ route('construction_types.show', $constructionType) }}">詳細</a>
                        <a href="{{ route('construction_types.edit', $constructionType) }}">編集</a>
                        <form action="{{ route('construction_types.destroy', $constructionType) }}" method="POST" style="display:inline;">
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
