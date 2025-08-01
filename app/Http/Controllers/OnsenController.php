<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Onsen;
use Illuminate\Http\Request;

class OnsenController extends Controller
{
    public function index()
    {
        $onsens = Onsen::all();
        return view('user.onsens.index', compact('onsens'));
    }

    public function create()
    {
        return view('user.onsens.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required',
            'type' => 'nullable|string',
            'fee' => 'nullable|integer',
            'facility' => 'nullable|string',
            'spring_quality' => 'nullable|string',
            'address' => 'nullable|string',
            'urladdress' => 'nullable|url',
        ]);

        Onsen::create($request->all());
        return redirect()->route('onsens.index')->with('success', '温泉が追加されました');
    }

    public function show(Onsen $onsen)
    {
        return view('onsens.show', compact('onsen'));
    }

    public function edit(Onsen $onsen)
    {
        return view('user.onsens.edit', compact('onsen'));
    }

    public function update(Request $request, Onsen $onsen)
    {
        $request->validate([
            'name' => 'required',
            'type' => 'nullable|string',
            'fee' => 'nullable|integer',
            'facility' => 'nullable|string',
            'spring_quality' => 'nullable|string',
            'address' => 'nullable|string',
            'urladdress' => 'nullable|url',
        ]);

        $onsen->update($request->all());
        return redirect()->route('onsens.index')->with('success', '温泉が更新されました');
    }

    public function destroy(Onsen $onsen)
    {
        $onsen->delete();
        return redirect()->route('onsens.index')->with('success', '温泉が削除されました');
    }
}
