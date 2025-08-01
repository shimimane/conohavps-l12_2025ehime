<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Onsen extends Model
{
    use HasFactory;

    protected $fillable = [
        'name', 'type', 'fee', 'facility', 'spring_quality', 'address', 'urladdress'
    ];
}
