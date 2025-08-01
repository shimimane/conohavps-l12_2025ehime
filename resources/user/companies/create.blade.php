@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">会社情報の作成</h1>
    <form action="{{ route('companies.store') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="company_name" class="form-label">会社名</label>
            <input type="text" class="form-control" id="company_name" name="company_name" value="{{ old('company_name', $company->company_name ?? '') }}" required>
        </div>
        <div class="mb-3">
            <label for="address" class="form-label">所在地</label>
            <input type="text" class="form-control" id="address" name="address" value="{{ old('address', $company->address ?? '') }}">
        </div>
        <div class="mb-3">
            <label for="phone_number" class="form-label">電話番号</label>
            <input type="text" class="form-control" id="phone_number" name="phone_number" value="{{ old('phone_number', $company->phone_number ?? '') }}">
        </div>
        <div class="mb-3">
            <label for="fax_number" class="form-label">FAX番号</label>
            <input type="text" class="form-control" id="fax_number" name="fax_number" value="{{ old('fax_number', $company->fax_number ?? '') }}">
        </div>
        <button type="submit" class="btn btn-primary">作成</button>
    </form>
</div>
@endsection