@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container mt-5">
    <h1 class="mb-4">部署詳細</h1>
    <div class="card">
        <div class="card-header">
            <h5 class="card-title mb-0">部署情報</h5>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label class="form-label"><strong>部署ID:</strong></label>
                <p class="form-control-plaintext">{{ $department->department_id }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>会社ID:</strong></label>
                <p class="form-control-plaintext">{{ $department->company_id }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>部署名:</strong></label>
                <p class="form-control-plaintext">{{ $department->department_name }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>登録日時:</strong></label>
                <p class="form-control-plaintext">{{ $department->created_at }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>更新日時:</strong></label>
                <p class="form-control-plaintext">{{ $department->updated_at }}</p>
            </div>
        </div>
    </div>
    <div class="mt-4">
        <a href="{{ route('departments.index') }}" class="btn btn-secondary">戻る</a>
    </div>
</div>
@endsection
