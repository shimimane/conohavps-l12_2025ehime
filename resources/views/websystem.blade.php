@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')
<div class="container mt-5">

    <h1 class="text-center">Webシステム開発</h1>
    <p class="text-center">Webシステム開発について解説するページです。</p>
    <div class="d-flex justify-content-center">
        <img src="{{ asset('assets/images/itlogo/computer-programming-software-developer-software-engineering-application-software-software-development-internet-computer-technology-a71f0c211b7c1aff2a3fa738a9d2f46d.png') }}" alt="Webシステム開発" class="img-fluid mt-4" style="max-width:600px; max-height:600px;">
    </div>
    <div class="mt-4">
        <h2>Webシステム開発とは？</h2>
        <p>Webシステム開発は、インターネットを通じて利用できるアプリケーションやサービスを構築するプロセスです。これには、フロントエンド、バックエンド、データベース設計などが含まれます。</p>
    </div>
</div>
@endsection
