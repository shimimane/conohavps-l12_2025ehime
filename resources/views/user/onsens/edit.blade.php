@extends('layouts.bs.app')

@section('content')

@include('layouts.bs.user-navigation')

<div class="container my-3">
    <h1>温泉を編集</h1>
    <form action="{{ route('onsens.update', $onsen->id) }}" method="POST">
        @csrf
        @method('PUT')
        <div class="form-group">
            <label for="name">名前</label>
            <input type="text" name="name" class="form-control" value="{{ $onsen->name }}" required>
        </div>
        <div class="form-group">
            <label for="type">種別</label>
            <input type="text" name="type" class="form-control" value="{{ $onsen->type }}">
        </div>
        <div class="form-group">
            <label for="fee">料金</label>
            <input type="number" name="fee" class="form-control" value="{{ $onsen->fee }}">
        </div>
        <div class="form-group">
            <label for="facility">設備</label>
            <input type="text" name="facility" class="form-control" value="{{ $onsen->facility }}">
        </div>
        <div class="form-group">
            <label for="spring_quality">泉質</label>
            <input type="text" name="spring_quality" class="form-control" value="{{ $onsen->spring_quality }}">
        </div>
        <div class="form-group">
            <label for="address">住所</label>
            <input type="text" name="address" class="form-control" value="{{ $onsen->address }}">
        </div>
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection