<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class ConstructionType extends Model
{
    use HasFactory;

    protected $primaryKey = 'construction_type_id';

    protected $fillable = [
        'construction_type_name',
    ];
}

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class SaveConstructionTypeRequest extends FormRequest
{
    public function authorize()
    {
        return true;
    }

    public function rules()
    {
        return [
            'construction_type_name' => 'required|string|max:255|unique:construction_types,construction_type_name',
        ];
    }
}
