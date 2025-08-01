@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">工事種別の編集</h1>
    <form action="{{ route('construction_types.update', $constructionType->construction_type_id) }}" method="POST">
        @csrf
        @method('PUT')
        <div class="mb-3">
            <label for="construction_type_name" class="form-label">工事種別名</label>
            <input type="text" class="form-control" id="construction_type_name" name="construction_type_name" value="{{ old('construction_type_name', $constructionType->construction_type_name) }}" required>
        </div>
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection
