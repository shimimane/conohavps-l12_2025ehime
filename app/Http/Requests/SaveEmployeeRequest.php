<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class SaveEmployeeRequest extends FormRequest
{
    /**
     * Determine if the user is authorized to make this request.
     */
    public function authorize(): bool
    {
        return true;
    }

    /**
     * Get the validation rules that apply to the request.
     *
     * @return array<string, \Illuminate\Contracts\Validation\ValidationRule|array<mixed>|string>
     */
    public function rules(): array
    {
        return [
            'company_id' => 'required|exists:companies,company_id',
            'department_id' => 'nullable|exists:departments,department_id',
            'position_id' => 'nullable|exists:positions,position_id',
            'employee_code' => 'required|string|max:50|unique:employees,employee_code',
            'employee_name' => 'required|string|max:255',
            'email' => 'nullable|string|email|max:255|unique:employees,email',
            'phone_number' => 'nullable|string|max:20',
            'hire_date' => 'nullable|date',
        ];
    }
}
