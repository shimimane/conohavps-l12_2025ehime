@extends('layouts.admin')

@section('content')
    <div class="container my-3">
        <h1>User Details</h1>
        <div class="form-group">
            <label for="name">Name</label>
            <input type="text" name="name" class="form-control" value="{{ $user->name }}" readonly>
        </div>
        <div class="form-group">
            <label for="email">Email</label>
            <input type="email" name="email" class="form-control" value="{{ $user->email }}" readonly>
        </div>
        <div class="form-group">
            <label for="role">Role</label>
            <input type="text" name="role" class="form-control" value="{{ $user->role }}" readonly>
        </div>
        <a href="{{ route('admin.users.index') }}" class="btn btn-secondary">Back</a>
    </div>
@endsection
