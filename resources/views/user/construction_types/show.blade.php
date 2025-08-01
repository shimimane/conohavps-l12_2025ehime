@extends('layouts.bs.app')

@section('content')
<div class="container mt-5">
    <h1 class="mb-4">工事種別詳細</h1>
    <div class="card">
        <div class="card-header">
            <h5 class="card-title mb-0">工事種別情報</h5>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label class="form-label"><strong>工事種別名:</strong></label>
                <p class="form-control-plaintext">{{ $constructionType->construction_type_name }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>登録日時:</strong></label>
                <p class="form-control-plaintext">{{ $constructionType->created_at }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>更新日時:</strong></label>
                <p class="form-control-plaintext">{{ $constructionType->updated_at }}</p>
            </div>
        </div>
    </div>
    <div class="mt-4">
        <a href="{{ route('construction_types.index') }}" class="btn btn-secondary">戻る</a>
    </div>
</div>
@endsection
