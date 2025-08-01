<?php

namespace App\Http\Controllers;

use App\Models\Employee;
use App\Models\Company;
use App\Models\Department;
use App\Models\Position;
use App\Http\Requests\SaveEmployeeRequest;
use Illuminate\Http\Request;

class EmployeeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $employees = Employee::with(['company', 'department', 'position'])->get();
        return view('user.employees.index', compact('employees'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $companies = Company::all();
        $departments = Department::all();
        $positions = Position::all();
        return view('user.employees.create', compact('companies', 'departments', 'positions'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SaveEmployeeRequest $request)
    {
        Employee::create($request->validated());
        return redirect()->route('user.employees.index')->with('success', '社員情報を登録しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Employee $employee)
    {
        return view('user.employees.show', compact('employee'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Employee $employee)
    {
        $companies = Company::all();
        $departments = Department::all();
        $positions = Position::all();
        return view('user.employees.edit', compact('employee', 'companies', 'departments', 'positions'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SaveEmployeeRequest $request, Employee $employee)
    {
        $employee->update($request->validated());
        return redirect()->route('user.employees.index')->with('success', '社員情報を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Employee $employee)
    {
        $employee->delete();
        return redirect()->route('user.employees.index')->with('success', '社員情報を削除しました。');
    }
}
