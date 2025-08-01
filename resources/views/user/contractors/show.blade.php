@extends('layouts.bs.app')

@section('content')
<div class="container mt-5">
    <h1 class="mb-4">工事業者詳細</h1>
    <div class="card">
        <div class="card-header">
            <h5 class="card-title mb-0">工事業者情報</h5>
        </div>
        <div class="card-body">
            <div class="mb-3">
                <label class="form-label"><strong>工事業者名:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->contractor_name }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>所在地:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->address ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>電話番号:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->phone_number ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>FAX番号:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->fax_number ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>担当者名:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->contact_person ?? '未登録' }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>登録日時:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->created_at }}</p>
            </div>
            <div class="mb-3">
                <label class="form-label"><strong>更新日時:</strong></label>
                <p class="form-control-plaintext">{{ $contractor->updated_at }}</p>
            </div>
        </div>
    </div>
    <div class="mt-4">
        <a href="{{ route('contractors.index') }}" class="btn btn-secondary">戻る</a>
    </div>
</div>
@endsection
