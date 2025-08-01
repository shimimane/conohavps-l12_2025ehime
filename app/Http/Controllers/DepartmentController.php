<?php

namespace App\Http\Controllers;

use App\Models\Department;
use App\Models\Company;
use App\Http\Requests\SaveDepartmentRequest;
use Illuminate\Http\Request;

class DepartmentController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $departments = Department::with('company')->get();
        return view('user.departments.index', compact('departments'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $companies = Company::all();
        return view('user.departments.create', compact('companies'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SaveDepartmentRequest $request)
    {
        Department::create($request->validated());
        return redirect()->route('departments.index')->with('success', '部署情報を登録しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Department $department)
    {
        return view('user.departments.show', compact('department'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Department $department)
    {
        $companies = Company::all();
        return view('user.departments.edit', compact('department', 'companies'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SaveDepartmentRequest $request, Department $department)
    {
        $department->update($request->validated());
        return redirect()->route('user.departments.index')->with('success', '部署情報を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Department $department)
    {
        $department->delete();
        return redirect()->route('departments.index')->with('success', '部署情報を削除しました。');
    }
}
