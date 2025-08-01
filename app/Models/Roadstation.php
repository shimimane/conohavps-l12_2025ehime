<?php
namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Roadstation extends Model
{
    use HasFactory;

    protected $fillable = [
        'prefectures', 'Stationname', 'Registrationtimes', 'Registrationdate', 'Location', 'Hpaddress', 'memo', 'address', 'tel', 'businesshours', 'holiday', 'parking', 'access', 'facilities', 'service', 'event', 'product', 'food', 'souvenir', 'onsen', 'campsite', 'experience', 'other', 'image1', 'image2', 'image3', 'image4', 'image5'
    ];
}
