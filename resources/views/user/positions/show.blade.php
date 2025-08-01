@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')

<div class="container mt-5">
    <h1 class="mb-4">役職詳細</h1>
    <div class="card">
        <div class="card-header">
            <h5 class="card-title mb-0">役職情報</h5>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label class="form-label"><strong>ID:</strong></label>
                <p class="form-control-plaintext">{{ $position->id }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>役職名:</strong></label>
                <p class="form-control-plaintext">{{ $position->name }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>登録日時:</strong></label>
                <p class="form-control-plaintext">{{ $position->created_at }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>更新日時:</strong></label>
                <p class="form-control-plaintext">{{ $position->updated_at }}</p>
            </div>
        </div>
    </div>
    <div class="mt-4">
        <a href="{{ route('positions.index') }}" class="btn btn-secondary">戻る</a>
    </div>
</div>
@endsection
