@extends('layouts.admin')

@section('content')
    <div class="container my-3">
        <h1>Edit User</h1>
        <form action="{{ route('admin.users.update', $user->id) }}" method="POST">
            @csrf
            @method('PUT')
            <div class="form-group">
                <label for="name">Name</label>
                <input type="text" name="name" class="form-control" value="{{ $user->name }}" required>
            </div>
            <div class="form-group">
                <label for="email">Email</label>
                <input type="email" name="email" class="form-control" value="{{ $user->email }}" required>
            </div>
            <div class="form-group">
                <label for="role">Role</label>
                <select name="role" class="form-control">
                    <option value="0" {{ $user->role == 0 ? 'selected' : '' }}>Guest</option>
                    <option value="1" {{ $user->role == 1 ? 'selected' : '' }}>User</option>
                    <option value="2" {{ $user->role == 2 ? 'selected' : '' }}>Admin</option>
                    <option value="3" {{ $user->role == 3 ? 'selected' : '' }}>Owner</option>
                    <option value="9" {{ $user->role == 9 ? 'selected' : '' }}>System</option>
                </select>
            </div>
            <button type="submit" class="btn btn-primary">Update</button>
        </form>
    </div>
@endsection
