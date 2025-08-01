@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">役職の編集</h1>
    <form action="{{ route('positions.update', $position->id) }}" method="POST">
        @csrf
        @method('PUT')
        <div class="mb-3">
            <label for="name" class="form-label">役職名</label>
            <input type="text" class="form-control" id="name" name="name" value="{{ old('name', $position->name) }}" required>
        </div>
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection
