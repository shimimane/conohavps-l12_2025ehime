<?php

namespace App\Http\Controllers;

use App\Models\Position;
use App\Http\Requests\SavePositionRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;

class PositionController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $positions = Position::all();
        return view('user.positions.index', compact('positions'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('user.positions.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(SavePositionRequest $request)
    {
        Log::info('リクエストデータ:', $request->all());

        Position::create([
            'name' => $request->input('name'),
        ]);

        return redirect()->route('positions.index')->with('success', '役職が作成されました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Position $position)
    {
        return view('user.positions.show', compact('position'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Position $position)
    {
        return view('user.positions.edit', compact('position'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(SavePositionRequest $request, Position $position)
    {
        $position->update($request->validated());
        return redirect()->route('user.positions.index')->with('success', '役職情報を更新しました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Position $position)
    {
        $position->delete();
        return redirect()->route('user.positions.index')->with('success', '役職情報を削除しました。');
    }
}
