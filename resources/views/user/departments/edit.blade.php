@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container mt-5" style="max-width: 600px;">
    <h1 class="mb-4">部署の編集</h1>
    <form action="{{ route('departments.update', $department->department_id) }}" method="POST">
        @csrf
        @method('PUT')
        <div class="mb-3">
            <label for="company_id" class="form-label">会社ID</label>
            <select class="form-select" id="company_id" name="company_id" required>
            <option value="" disabled style="color: gray;">会社を選択してください</option>
            @if ($companies && $companies->count() > 0)
                @foreach ($companies as $company)
                <option value="{{ $company->company_id }}" {{ old('company_id', $department->company_id) == $company->company_id ? 'selected' : '' }}>
                    {{ $company->company_name ?? '空白です' }}
                </option>
                @endforeach
            @else
                <option value="" disabled>利用可能な会社がありません</option>
            @endif
            </select>
        </div>
        <div class="mb-3">
            <label for="department_name" class="form-label">部署名</label>
            <input type="text" class="form-control" id="department_name" name="department_name" value="{{ old('department_name', $department->department_name) }}" required>
        </div>
        <button type="submit" class="btn btn-primary">更新</button>
    </form>
</div>
@endsection
