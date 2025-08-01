<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Event extends Model
{
    protected $table = 'events';

    protected $fillable = [
        'name',
        'event_datetime',
        'organizer',
        'location',
        'event_start',
        'event_end',
        'detail',
        'memo',
    ];
}
