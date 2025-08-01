@extends('layouts.bs.app')


@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">
        <h1>新しいラーメンを追加</h1>
        <form action="{{ route('ramens.store') }}" method="POST">
            @csrf
            <div class="form-group">
                <label for="position">位置</label>
                <input type="number" name="position" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="url">URL</label>
                <input type="text" name="url" class="form-control">
            </div>
            <div class="form-group">
                <label for="name">名前</label>
                <input type="text" name="name" class="form-control" required>
            </div>
            <div class="form-group">
                <label for="description">説明</label>
                <textarea name="description" class="form-control"></textarea>
            </div>
            <div class="form-group">
                <label for="image">画像</label>
                <input type="text" name="image" class="form-control">
            </div>
            <button type="submit" class="btn btn-primary">追加</button>
        </form>
    </div>
@endsection
