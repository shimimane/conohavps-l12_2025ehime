@extends('layouts.bs.app')
@section('content')
    <div class="container my-3">
        <h1>Edit Post</h1>
        <section class="mt-3">
            <form method="post" action="{{ route('blogs.update', $blog->id) }}" enctype="multipart/form-data">
                @csrf
                @method('PUT')
                <!-- データ未入力時のエラーメッセージ -->
                @if ($errors->any())
                    <div class="alert alert-danger">
                        <ul>
                            @foreach ($errors->all() as $error)
                                <li>{{ $error }}</li>
                            @endforeach
                        </ul>
                    </div>
                @endif
                <div class="card p-3">
                    <div class="form-group">
                        <label for="floatingInput">Title</label>
                        <input class="form-control" type="text" name="title" value="{{ old('title', $blog->title) }}">
                    </div>
                    <div class="form-group">
                        <label for="floatingTextArea">Description</label>
                        <textarea class="form-control" name="description" id="floatingTextarea" cols="30" rows="10">{{ old('description', $blog->description) }}</textarea>
                    </div>
                    <div class="form-group">
                        <label for="formFile" class="form-label">Add Image</label>
                        <input class="form-control" type="text" name="image" placeholder="Enter image URL"
                            value="{{ old('image', $blog->image) }}">
                        <img src="{{ old('image', $blog->image) }}" alt="" class="img-blog mt-2" id="imagePreview">
                        <script>
                            function previewImage(event) {
                                var reader = new FileReader();
                                reader.onload = function() {
                                    var output = document.getElementById('imagePreview');
                                    output.src = reader.result;
                                };
                                reader.readAsDataURL(event.target.files[0]);
                            }
                        </script>
                    </div>
                    <div class="form-group">
                        <label for="formFile" class="form-label">Add Image</label>
                        <input class="form-control" type="text" name="url" placeholder="Enter Homepage URL"
                            value="{{ old('url') }}">
                    </div>
                </div>
                <div class="form-group">
                    <button class="btn btn-secondary m-3">Save</button>
                </div>
            </form>
        </section>
    </div>
@endsection
