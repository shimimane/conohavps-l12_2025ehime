<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;

class MembersMenuController extends Controller
{
    public function index()
    {
        return view('members.menu');
    }
}
