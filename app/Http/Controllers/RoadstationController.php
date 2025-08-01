<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use App\Models\Roadstation;
use Illuminate\Http\Request;

class RoadstationController extends Controller
{
    public function index(Request $request)
    {
        $keyword = $request->input('keyword', '');
        $roadstations = Roadstation::where('prefectures', 'LIKE', "%{$keyword}%")
            ->orWhere('Stationname', 'LIKE', "%{$keyword}%")
            ->orWhere('Location', 'LIKE', "%{$keyword}%")
            ->orWhere('Hpaddress', 'LIKE', "%{$keyword}%")
            ->get();
        return view('roadstations.index', compact('roadstations', 'keyword'));
    }

    public function create()
    {
        return view('roadstations.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'prefectures' => 'required|string|max:70',
            'Stationname' => 'required|string|max:26',
            // 他のバリデーションルールも追加
        ]);

        Roadstation::create($request->all());
        return redirect()->route('roadstations.index');
    }

    public function show(Roadstation $roadstation)
    {
        return view('roadstations.show', compact('roadstation'));
    }

    public function edit(Roadstation $roadstation)
    {
        return view('roadstations.edit', compact('roadstation'));
    }

    public function update(Request $request, Roadstation $roadstation)
    {
        $request->validate([
            'prefectures' => 'required|string|max:70',
            'Stationname' => 'required|string|max:26',
            // 他のバリデーションルールも追加
        ]);

        $roadstation->update($request->all());
        return redirect()->route('roadstations.index');
    }

    public function destroy(Roadstation $roadstation)
    {
        $roadstation->delete();
        return redirect()->route('roadstations.index');
    }

    public function search(Request $request)
    {
        $keyword = $request->input('keyword');
        $roadstations = Roadstation::where('prefectures', 'LIKE', "%{$keyword}%")
            ->orWhere('Stationname', 'LIKE', "%{$keyword}%")
            ->orWhere('Location', 'LIKE', "%{$keyword}%")
            ->orWhere('Hpaddress', 'LIKE', "%{$keyword}%")
            ->get();

        return view('roadstations.index', compact('roadstations', 'keyword'));
    }
}
