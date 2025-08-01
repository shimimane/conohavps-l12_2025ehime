<?php

namespace App\Http\Controllers;

use App\Http\Requests\SaveContractorsRequest;
use App\Models\Contractor;
use Illuminate\Http\Request;

class ContractorController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $contractors = Contractor::all();
        return view('user.contractors.index', compact('contractors'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('user.contractors.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SaveContractorsRequest $request)
    {
        Contractor::create($request->validated());
        return redirect()->route('user.contractors.index')->with('success', '工事業者を登録しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Contractor $contractor)
    {
        return view('user.contractors.show', compact('contractor'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Contractor $contractor)
    {
        return view('user.contractors.edit', compact('contractor'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SaveContractorsRequest $request, Contractor $contractor)
    {
        $contractor->update($request->validated());
        return redirect()->route('user.contractors.index')->with('success', '工事業者を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Contractor $contractor)
    {
        $contractor->delete();
        return redirect()->route('user.contractors.index')->with('success', '工事業者を削除しました。');
    }
}
