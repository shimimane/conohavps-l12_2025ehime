@extends('layouts.bs.app')

@section('content')

@include('layouts.bs.user-navigation')

<div class="container my-3">
    <h1>温泉一覧</h1>
    <a href="{{ route('onsens.create') }}" class="btn btn-primary">新しい温泉を追加</a>
    <table class="table">
        <thead>
            <tr>
                <th>ID</th>
                <th>名前</th>
                <th>種別</th>
                <th>料金</th>
                <th>設備</th>
                <th>泉質</th>
                <th>住所</th>
                <th>URL</th>
                <th>アクション</th>
            </tr>
        </thead>
        <tbody>
            @foreach ($onsens as $onsen)
            <tr>
                <td>{{ $onsen->id }}</td>
                <td>{{ $onsen->name }}</td>
                <td>{{ $onsen->type }}</td>
                <td>{{ $onsen->fee }}</td>
                <td>{{ $onsen->facility }}</td>
                <td>{{ $onsen->spring_quality }}</td>
                <td>{{ $onsen->address }}</td>
                <td>
                    @if($onsen->urladdress)
                        <a href="{{ $onsen->urladdress }}" target="_blank" class="btn btn-outline-info btn-sm">
                            公式サイト
                        </a>
                    @else
                        <span class="text-muted">なし</span>
                    @endif
                </td>
                <td>
                    <a href="{{ route('onsens.edit', $onsen->id) }}" class="btn btn-outline-warning">編集</a>
                    <form action="{{ route('onsens.destroy', $onsen->id) }}" method="POST" style="display:inline;">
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