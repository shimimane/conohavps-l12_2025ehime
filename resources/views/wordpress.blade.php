@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')

<div class="container mt-5">
    <h1 class="text-center">WordPress開発を解説する</h1>
    <p class="text-center">WordPress開発の基本から応用までを解説します。</p>
    <div class="d-flex justify-content-center">
        <img src="{{ asset('assets/images/itlogo/WordPress-logotype-st.png') }}" alt="WordPress開発" class="img-fluid rounded" style="max-width:600px; max-height:600px;">
    </div>
    <div class="mt-5">
        <h2>WordPressとは？</h2>
        <p>WordPressは、世界中で利用されているオープンソースのコンテンツ管理システム（CMS）です。ブログやウェブサイトの作成が簡単に行えます。</p>

        <h2>開発の基本</h2>
        <p>WordPressテーマやプラグインの開発を始めるには、PHP、HTML、CSS、JavaScriptの基本的な知識が必要です。</p>

        <h2>応用例</h2>
        <p>カスタム投稿タイプやカスタムフィールドを活用することで、より高度なウェブサイトを構築できます。</p>
    </div>
</div>
@endsection