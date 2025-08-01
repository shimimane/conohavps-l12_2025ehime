@extends('layouts.bs.app')

@section('content')

@include('layouts.bs.user-navigation')

<div class="container my-3">
    <h1>新しい温泉を追加</h1>
    <form action="{{ route('onsens.store') }}" method="POST">
        @csrf
        <div class="form-group">
            <label for="name">名前</label>
            <input type="text" name="name" class="form-control" required>
        </div>
        <div class="form-group">
            <label for="type">種別</label>
            <input type="text" name="type" class="form-control">
        </div>
        <div class="form-group">
            <label for="fee">料金</label>
            <input type="number" name="fee" class="form-control">
        </div>
        <div class="form-group">
            <label for="facility">設備</label>
            <input type="text" name="facility" class="form-control">
        </div>
        <div class="form-group">
            <label for="spring_quality">泉質</label>
            <input type="text" name="spring_quality" class="form-control">
        </div>
        <div class="form-group">
            <label for="address">住所</label>
            <input type="text" name="address" class="form-control">
        </div>
        <button type="submit" class="btn btn-primary">追加</button>
    </form>
</div>
@endsection