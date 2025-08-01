<?php

namespace App\Http\Controllers;

use App\Models\Company;
use App\Http\Requests\SaveCompanyRequest;
use Illuminate\Http\Request;

class CompanyController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $companies = Company::all();
        return view('user.companies.index', compact('companies'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        $company = new Company(); // 空のインスタンスを作成
        return view('user.companies.create', compact('company'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SaveCompanyRequest $request)
    {
        Company::create($request->validated());
        return redirect()->route('companies.index')->with('success', '会社情報を登録しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Company $company)
    {
        return view('user.companies.show', compact('company'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Company $company)
    {
        return view('user.companies.edit', compact('company'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SaveCompanyRequest $request, Company $company)
    {
        $company->update($request->validated());
        return redirect()->route('user.companies.index')->with('success', '会社情報を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Company $company)
    {
        $company->delete();
        return redirect()->route('companies.index')->with('success', '会社情報を削除しました。');
    }
}
