@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')

<div class="container mt-5">
    <h1 class="text-center">LARAVEL開発を解説する</h1>
    <p class="text-center">このページでは、LARAVEL開発について解説します。</p>
    <div class="d-flex justify-content-center">
        <img src="{{ asset('assets/images/itlogo/laravel_logo_icon.png') }}" alt="Laravel Development" class="img-fluid" style="max-width:600px; max-height:600px;">
    </div>
    <div class="mt-4">
        <h2>Laravelとは？</h2>
        <p>Laravelは、PHPで書かれたオープンソースのWebアプリケーションフレームワークです。開発者が効率的に作業できるように設計されており、モダンなWebアプリケーションを簡単に構築できます。</p>
    </div>
</div>
@endsection