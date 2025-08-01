<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Ramen;
use Illuminate\Http\Request;

class RamenController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $ramens = Ramen::all();
        return view('ramens.index', compact('ramens'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('ramens.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'position' => 'required|integer|unique:ramens',
            'url' => 'nullable|string|max:255',
            'name' => 'nullable|string|max:255',
            'description' => 'nullable|string',
            'image' => 'nullable|string|max:255',
        ]);

        Ramen::create($request->all());
        return redirect()->route('ramens.index');
    }

    /**
     * Display the specified resource.
     */
    public function show(Ramen $ramen)
    {
        return view('ramens.show', compact('ramen'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Ramen $ramen)
    {
        return view('ramens.edit', compact('ramen'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Ramen $ramen)
    {
        $request->validate([
            'position' => 'required|integer|unique:ramens,position,' . $ramen->position,
            'url' => 'nullable|string|max:255',
            'name' => 'nullable|string|max:255',
            'description' => 'nullable|string',
            'image' => 'nullable|string|max:255',
        ]);

        $ramen->update($request->all());
        return redirect()->route('ramens.index');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Ramen $ramen)
    {
        $ramen->delete();
        return redirect()->route('ramens.index');
    }
}
