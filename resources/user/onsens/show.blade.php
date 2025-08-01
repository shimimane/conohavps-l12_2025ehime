@extends('layouts.bs.app')

@section('header')
    <div class="header">
        <h2>Post List</h2>
    </div>
@endsection
@section('content')
    <div class="container my-3">
        <div class="post">
            <h3>{{ $post->title }}</h3>
            <p>{{ $post->content }}</p>
            @if ($post->url)
                <p><a href="{{ $post->url }}">Read more</a></p>
            @endif
            @if ($post->thumbnail)
                <img src="{{ $post->thumbnail }}" alt="Thumbnail">
            @endif
        </div>
        <a href="{{ route('posts.edit', $post->id) }}" class="btn btn-primary">編集</a>
        <a href="{{ route('posts.index') }}" class="btn btn-primary">一覧</a>
        <form action="{{ route('posts.destroy', $post->id) }}" method="POST" style="display:inline;">
            @csrf
            @method('DELETE')
            <button type="submit" class="btn btn-outline-danger">削除</button>
        </form>
    </div>
@endsection
