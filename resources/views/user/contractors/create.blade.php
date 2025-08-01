@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">工事業者の作成</h1>
    <form action="{{ route('contractors.store') }}" method="POST">
        @csrf
        <div class="mb-3">
            <label for="contractor_name" class="form-label">工事業者名</label>
            <input type="text" class="form-control" id="contractor_name" name="contractor_name" value="{{ old('contractor_name') }}" required>
        </div>
        <div class="mb-3">
            <label for="address" class="form-label">所在地</label>
            <input type="text" class="form-control" id="address" name="address" value="{{ old('address') }}">
        </div>
        <div class="mb-3">
            <label for="phone_number" class="form-label">電話番号</label>
            <input type="text" class="form-control" id="phone_number" name="phone_number" value="{{ old('phone_number') }}">
        </div>
        <div class="mb-3">
            <label for="fax_number" class="form-label">FAX番号</label>
            <input type="text" class="form-control" id="fax_number" name="fax_number" value="{{ old('fax_number') }}">
        </div>
        <div class="mb-3">
            <label for="contact_person" class="form-label">担当者名</label>
            <input type="text" class="form-control" id="contact_person" name="contact_person" value="{{ old('contact_person') }}">
        </div>
        <button type="submit" class="btn btn-primary">作成</button>
    </form>
</div>
@endsection
