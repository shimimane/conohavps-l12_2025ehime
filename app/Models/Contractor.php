<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Contractor extends Model
{
    use HasFactory;

    protected $primaryKey = 'contractor_id';

    protected $fillable = [
        'contractor_name',
        'address',
        'phone_number',
        'fax_number',
        'contact_person',
    ];
}
php artisan make:controller ContractorController --resource
