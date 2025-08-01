@extends('layouts.bs.app')

@section('content')
    <div class="container my-3">
        <h1>ラーメン一覧</h1>
        <a href="{{ route('ramens.create') }}" class="btn btn-primary">新規作成</a>
        <table class="table">
            <thead>
                <tr>
                    <th style="width:80px;">位置</th>
                    <th style="width:200px;">名前</th>
                    <th style="width:200px;">説明/URL</th>
                    <th style="width:200px;">画像</th>
                    <th style="width:160px;">操作</th>
                </tr>
            </thead>
            <tbody>
                @foreach ($ramens as $ramen)
                    <tr>
                        <td>{{ $ramen->position }}</td>
                        <td>{{ $ramen->name }} </a>
                        <td>{{ $ramen->description }}<br>
                            <a href="{{ $ramen->url }}" target="_blank">{{ $ramen->url }}
                        </td>
                        <td><img src="{{ $ramen->image }}" alt="{{ $ramen->name }}" width="100"></td>
                        <td>
                            <a href="{{ route('ramens.show', $ramen->position) }}" class="btn btn-outline-primary">表示</a>
                            <a href="{{ route('ramens.edit', $ramen->position) }}" class="btn btn-outline-warning">編集</a>
                            <form action="{{ route('ramens.destroy', $ramen->position) }}" method="POST"
                                style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-outline-danger">削除</button>
                            </form>
                        </td>
                    </tr>
                @endforeach
            </tbody>
        </table>
    </div>
@endsection
