<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;


class CalendarController extends Controller
{
    // Return a view or data for the calendar
    public function index()
    {
        $events = [
            [
                'title' => 'All Day Event',
                'start' => '2025-03-01',
            ],
            [
                'title' => 'Long Event',
                'start' => '2025-03-07',
                'end' => '2025-03-10',
            ],
            [
                'groupId' => 999,
                'title' => 'Repeating Event',
                'start' => '2025-03-09T16:00:00',
            ],
            [
                'groupId' => 999,
                'title' => 'Repeating Event',
                'start' => '2025-03-16T16:00:00',
            ],
        ];
        return view('calendars.index', compact('events'));
    }

    public function show($id)
    {
        // Show a specific calendar event
        return view('calendars.show', compact('id'));
    }

    public function create()
    {
        // Show form to create a new calendar event
        return view('calendars.create');
    }

    public function store(Request $request)
    {
        // Validate and store the new calendar event
        $validatedData = $request->validate([
            'title' => 'required|string|max:255',
            'date' => 'required|date',
            'description' => 'nullable|string',
        ]);

        // Store the event in the database
        // CalendarEvent::create($validatedData);

        return redirect()->route('calendars.index');
    }

    public function edit($id)
    {
        // Show form to edit an existing calendar event
        return view('calendars.edit', compact('id'));
    }

    public function update(Request $request, $id)
    {
        // Validate and update the calendar event
        $validatedData = $request->validate([
            'title' => 'required|string|max:255',
            'date' => 'required|date',
            'description' => 'nullable|string',
        ]);

        // Update the event in the database
        // CalendarEvent::where('id', $id)->update($validatedData);

        return redirect()->route('calendars.index');
    }

    public function destroy($id)
    {
        // Delete the calendar event
        // CalendarEvent::destroy($id);

        return redirect()->route('calendars.index');
    }
}
