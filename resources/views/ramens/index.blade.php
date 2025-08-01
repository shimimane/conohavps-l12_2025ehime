@extends('layouts.bs.app')

@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">
        <h1>ラーメン一覧</h1>
        <a href="{{ route('ramens.create') }}" class="btn btn-primary">新規作成</a>
        <div class="table-responsive d-none d-md-block">
            <table class="table">
                <thead>
                    <tr>
                        <th style="width:80px;">位置</th>
                        <th style="width:150px;">名前</th>
                        <th style="width:150px;">説明/URL</th>
                        <th style="width:200px;">画像</th>
                        <th style="width:80px;">操作</th>
                    </tr>
                </thead>
                <tbody>
                    @foreach ($ramens as $ramen)
                        <tr>
                            <td>{{ $ramen->position }}</td>
                            <td><a href="{{ $ramen->url }}" target="_blank"><strong>{{ $ramen->name }}</strong></a></td>
                            <td style="text-align:left;">{{ Str::limit($ramen->description, 100) }}</td>
                            <td style="text-align:center; vertical-align:middle; width:320px; height:400px;">
                                <div style="width: 100%; height: 400px; display: flex; align-items: center; justify-content: center;">
                                    <img src="{{ $ramen->image }}" alt="{{ $ramen->name }}"
                                        style="max-width: 100%; max-height: 100%; object-fit: contain;">
                                </div>
                            </td>
                            <td style="text-align:center; vertical-align:middle;">
                                <div class="d-flex flex-column">
                                    <a href="{{ route('ramens.show', $ramen->position) }}"
                                        class="btn btn-outline-primary mb-1 w-100">表示</a>
                                    <a href="{{ route('ramens.edit', $ramen->position) }}"
                                        class="btn btn-outline-warning mb-1 w-100">編集</a>
                                    <form action="{{ route('ramens.destroy', $ramen->position) }}" method="POST"
                                        style="display:inline;">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-outline-danger w-100">削除</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    @endforeach
                </tbody>
            </table>
        </div>

        <div class="d-block d-md-none">
            @foreach ($ramens as $ramen)
                <div class="mobile_bg rounded p-2 mb-3 table_nowrap">
                    <div class="row justify-content-center p-2">
                        <div class="col-md-8 fw-bold">
                            <h5 class="card-title">{{ $ramen->position }}. <a href="{{ $ramen->url }}"
                                    target="_blank">{{ $ramen->name }}</a></h5>
                        </div>
                    </div>
                    <div class="row justify-content-center p-2">
                        <div class="col-md-12">
                            <p class="card-text" style="white-space: pre-wrap;">{{ $ramen->description }}</p>
                        </div>
                    </div>
                    <div class="row justify-content-center p-2">
                        <div class="col-12 d-flex justify-content-center align-items-center" style="height:400px;">
                            <img src="{{ $ramen->image }}" alt="{{ $ramen->name }}"
                                style="max-width:100%; max-height:100%; object-fit:contain;">
                        </div>
                    </div>
                    <div class="row justify-content-center p-2">
                        <div class="col-12 d-flex justify-content-center gap-2">
                            <a href="{{ route('ramens.show', $ramen->position) }}"
                                class="btn btn-outline-primary">表示</a>
                            <a href="{{ route('ramens.edit', $ramen->position) }}"
                                class="btn btn-outline-warning">編集</a>
                            <form action="{{ route('ramens.destroy', $ramen->position) }}" method="POST"
                                style="display:inline;">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-outline-danger">削除</button>
                            </form>
                        </div>
                    </div>
                </div>
            @endforeach
        </div>
    </div>
@endsection
