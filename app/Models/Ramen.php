<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Ramen extends Model
{
    use HasFactory;

    protected $primaryKey = 'position';
    public $incrementing = false;
    protected $keyType = 'int';

    protected $fillable = [
        'position', 'url', 'name', 'description', 'image'
    ];
}
