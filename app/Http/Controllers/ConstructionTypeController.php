<?php

namespace App\Http\Controllers;

use App\Models\ConstructionType;
use App\Http\Requests\SaveConstructionTypeRequest;
use Illuminate\Http\Request;

class ConstructionTypeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $constructionTypes = ConstructionType::all();
        return view('user.construction_types.index', compact('constructionTypes'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('user.construction_types.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SaveConstructionTypeRequest $request)
    {
        ConstructionType::create($request->validated());
        return redirect()->route('user.construction_types.index')->with('success', '工事種別を登録しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(ConstructionType $constructionType)
    {
        return view('user.construction_types.show', compact('constructionType'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(ConstructionType $constructionType)
    {
        return view('user.construction_types.edit', compact('constructionType'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SaveConstructionTypeRequest $request, ConstructionType $constructionType)
    {
        $constructionType->update($request->validated());
        return redirect()->route('user.construction_types.index')->with('success', '工事種別を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(ConstructionType $constructionType)
    {
        $constructionType->delete();
        return redirect()->route('user.construction_types.index')->with('success', '工事種別を削除しました。');
    }
}
