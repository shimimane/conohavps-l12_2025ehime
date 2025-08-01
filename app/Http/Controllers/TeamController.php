<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class TeamController extends Controller
{
    public function index()
    {
        $query = \App\Models\Team::with(['event', 'user'])
            ->whereHas('event', function($q) {
                $q->where('event_end', '>=', now());
            });

        // 絞り込み
        if (request('event_id')) {
            $query->where('event_id', request('event_id'));
        }
        if (request('team_name')) {
            $query->where('teams.name', 'like', '%' . request('team_name') . '%');
        }
        if (request('event_start')) {
            $query->whereHas('event', function($q) {
                $q->whereDate('event_start', request('event_start'));
            });
        }

        // 並び替え
        $sort = request('sort', 'event_start');
        $direction = request('direction', 'asc');
        if ($sort === 'event_start') {
            $query->join('events', 'teams.event_id', '=', 'events.id')
                ->orderBy('events.event_start', $direction)
                ->select('teams.*');
        } elseif ($sort === 'event_name') {
            $query->join('events', 'teams.event_id', '=', 'events.id')
                ->orderBy('events.name', $direction)
                ->select('teams.*');
        } elseif ($sort === 'team_name') {
            $query->orderBy('name', $direction);
        }

        $teams = $query->get();
        $events = \App\Models\Event::where('event_end', '>=', now())->get();
        return view('teams.index', compact('teams', 'events'));
    }

    public function create()
    {
        $events = \App\Models\Event::all();
        $users = \App\Models\User::all();
        return view('teams.create', compact('events', 'users'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'event_id' => 'required|exists:events,id',
            'user_id' => 'required|exists:users,id',
            'address' => 'nullable|string|max:255',
            'tel' => 'nullable|string|max:50',
        ]);
        \App\Models\Team::create($validated);
        return redirect()->route('teams.index')->with('success', 'チームを作成しました');
    }

    public function show(\App\Models\Team $team)
    {
        return view('teams.show', compact('team'));
    }

    public function edit(\App\Models\Team $team)
    {
        $events = \App\Models\Event::all();
        $users = \App\Models\User::all();
        return view('teams.edit', compact('team', 'events', 'users'));
    }

    public function update(Request $request, \App\Models\Team $team)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'event_id' => 'required|exists:events,id',
            'user_id' => 'required|exists:users,id',
            'address' => 'nullable|string|max:255',
            'tel' => 'nullable|string|max:50',
        ]);
        $team->update($validated);
        return redirect()->route('teams.index')->with('success', 'チームを更新しました');
    }

    public function destroy(\App\Models\Team $team)
    {
        $team->delete();
        return redirect()->route('teams.index')->with('success', 'チームを削除しました');
    }
// 末尾の余分な閉じカッコを削除
}
