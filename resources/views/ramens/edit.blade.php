@extends('layouts.bs.app')


@section('content')
    @include('layouts.bs.user-navigation')
    <div class="container my-3">
        <h1>ラーメンを編集</h1>
        <form action="{{ route('ramens.update', $ramen->position) }}" method="POST">
            @csrf
            @method('PUT')
            <div class="form-group">
                <label for="position">Position</label>
                <input type="number" name="position" class="form-control" value="{{ $ramen->position }}" required>
            </div>
            <div class="form-group">
                <label for="url">URL</label>
                <input type="text" name="url" class="form-control" value="{{ $ramen->url }}">
            </div>
            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" name="name" class="form-control" value="{{ $ramen->name }}">
            </div>
            <div class="form-group">
                <label for="description">Description</label>
                <textarea name="description" class="form-control">{{ $ramen->description }}</textarea>
            </div>
            <div class="form-group">
                <label for="image">Image</label>
                <input type="text" name="image" class="form-control" value="{{ $ramen->image }}">
            </div>
            <button type="submit" class="btn btn-primary">更新</button>
        </form>
    </div>
@endsection
