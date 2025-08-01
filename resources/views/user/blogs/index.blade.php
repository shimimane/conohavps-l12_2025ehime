@extends('layouts.bs.app')
@section('content')
    <div class="container my-3">
        <div class="titlebar">
            <a class="btn btn-secondary float-end mt-3" href="{{ route('blogs.create') }}" role="button">Add Post</a>
            <h1>ミニ投稿リスト</h1>
        </div>
        <div class="serch-area w-50 justify-end">
            <form action="{{ route('blogs.search') }}" method="get">
                <div class="form-group d-flex">
                    <input type="text" name="keyword" class="form-control" value="{{ $keyword ?? '' }}"
                        placeholder="検索キーワード">
                    <button type="submit" class="btn btn-primary ml-2 w-25">検索</button>
                </div>
            </form>
        </div>

        <hr>

        @if ($message = Session::get('success'))
            <div class="alert alert-success">
                <p>{{ $message }}</p>
            </div>
        @endif
        @if (count($blogs) > 0)
            @foreach ($blogs as $blog)
                <div class="row">
                    <div class="col-12">
                        <div class="row">
                            <div class="col-2">
                                <img class="img-fluid" style="max-width:50%;" src="{{ $blog->image }}" alt="">
                            </div>
                            <div class="col-10">
                                <h4>{{ $blog->title }}</h4>
                            </div>
                        </div>
                        <p>{{ $blog->description }}</p>
                        <a href="{{ $blog->url }}"><p>{{ $blog->url }}</p></a>
                        {{-- <a class="btn btn-primary" href="{{ route('blogs.show', $blog->id) }}">Show</a> --}}
                        <a class="btn btn-primary" href="{{ route('blogs.edit', $blog->id) }}">Edit</a>
                        <form action="{{ route('blogs.destroy', $blog->id) }}" method="POST" style="display:inline;">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-outline-danger">Delete</button>
                            <hr>
                        </form>
                    </div>
                </div>
            @endforeach
        @else
            <p>No blogs found</p>
        @endif
    </div>
@endsection
