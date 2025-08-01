<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Event;

class EventController extends Controller
{
    public function index()
    {
        $events = Event::all();
        return view('events.index', compact('events'));
    }

    public function create()
    {
        return view('events.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'event_datetime' => 'nullable|date',
            'organizer' => 'nullable|string|max:256',
            'location' => 'nullable|string|max:256',
            'event_start' => 'nullable|date',
            'event_end' => 'nullable|date',
            'detail' => 'nullable|string',
            'memo' => 'nullable|string',
        ]);
        Event::create($validated);
        return redirect()->route('events.index')->with('success', 'イベントを作成しました');
    }

    public function show(Event $event)
    {
        return view('events.show', compact('event'));
    }

    public function edit(Event $event)
    {
        return view('events.edit', compact('event'));
    }

    public function update(Request $request, Event $event)
    {
        $validated = $request->validate([
            'name' => 'required|string|max:255',
            'event_datetime' => 'nullable|date',
            'organizer' => 'nullable|string|max:256',
            'location' => 'nullable|string|max:256',
            'event_start' => 'nullable|date',
            'event_end' => 'nullable|date',
            'detail' => 'nullable|string',
            'memo' => 'nullable|string',
        ]);
        $event->update($validated);
        return redirect()->route('events.index')->with('success', 'イベントを更新しました');
    }

    public function destroy(Event $event)
    {
        $event->delete();
        return redirect()->route('events.index')->with('success', 'イベントを削除しました');
    }
}
