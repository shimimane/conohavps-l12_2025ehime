@extends('layouts.bs.app')
@section('title', '道の駅一覧')
@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">
        <h1>道の駅一覧</h1>
        <a href="{{ route('roadstations.create') }}" class="btn btn-primary mb-3">新規作成</a>
        <div class="serch-area w-50 justify-end">
            <form action="{{ route('roadstations.search') }}" method="get">
                <div class="form-group d-flex">
                    <input type="text" name="keyword" class="form-control" value="{{ $keyword ?? '' }}"
                        placeholder="検索キーワード">
                    <button type="submit" class="btn btn-primary ml-2 w-25">検索</button>
                </div>
            </form>
        </div>

        <div class="table-responsive my-3">
            <table class="table table-bordered table-hover">
                <thead class="thead-light">
                    <tr class="text-center">
                        <th>ID</th>
                        <th style="width:200px;">県名/駅名</th>
                        <th>所在地/ホームページアドレス</th>
                        <th>操作</th>
                    </tr>
                </thead>
                <tbody>
                    @forelse ($roadstations as $roadstation)
                        <tr>
                            <td>{{ $roadstation->id }}</td>
                            <td>{{ $roadstation->prefectures }}<br>{{ $roadstation->Stationname }}</td>
                            <td>{{ $roadstation->Location }}<br><a href="{{ $roadstation->Hpaddress }}" target="_blank"
                                    style="word-break: break-all;">{{ $roadstation->Hpaddress }}</a></td>
                            <td class="d-flex justify-content-around">
                                <div class="btn-1" style="width:80px;">
                                    <a href="{{ route('roadstations.show', $roadstation->id) }}"
                                        class="btn btn-outline-primary btn-sm">表示</a>
                                </div>
                                <div class="btn-2" style="width:80px;">
                                    <a href="{{ route('roadstations.edit', $roadstation->id) }}"
                                        class="btn btn-outline-warning btn-sm">編集</a>
                                </div>
                            </td>
                        </tr>
                    @empty
                        <tr>
                            <td colspan="4" class="text-center">データがありません。</td>
                        </tr>
                    @endforelse
                </tbody>
            </table>
        </div>
    </div>
@endsection
