@extends('layouts.bs.app')

@section('content')
<div class="container mt-5">
    <h1 class="mb-4">会社詳細</h1>
    <div class="card">
        <div class="card-header">
            <h5 class="card-title mb-0">会社情報</h5>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label class="form-label"><strong>会社名:</strong></label>
                <p class="form-control-plaintext">{{ $company->company_name }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>所在地:</strong></label>
                <p class="form-control-plaintext">{{ $company->address ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>電話番号:</strong></label>
                <p class="form-control-plaintext">{{ $company->phone_number ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>FAX番号:</strong></label>
                <p class="form-control-plaintext">{{ $company->fax_number ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>登録日時:</strong></label>
                <p class="form-control-plaintext">{{ $company->created_at }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>更新日時:</strong></label>
                <p class="form-control-plaintext">{{ $company->updated_at }}</p>
            </div>
        </div>
    </div>
    <div class="mt-4">
        <a href="{{ route('companies.index') }}" class="btn btn-secondary">戻る</a>
    </div>
</div>
@endsection