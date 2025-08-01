@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')

<main>
    <div id="carouselId-fluid" class="carousel slide" data-bs-ride="carousel">
        <ol class="carousel-indicators">
            <li data-bs-target="#carouselId" data-bs-slide-to="0" class="active" aria-current="true"
                aria-label="First slide"></li>
            <li data-bs-target="#carouselId" data-bs-slide-to="1" aria-label="Second slide"></li>
            <li data-bs-target="#carouselId" data-bs-slide-to="2" aria-label="Third slide"></li>
        </ol>
        <div class="carousel-inner" role="listbox">
            <div class="carousel-item active">
                <img src="assets/images/contents/yokonaga/1200x300_top02.jpg" class="w-100 d-block"
                    alt="First slide"
                    style="height:400px; object-fit:contain; object-position:center center; background:#000;" />
                <div class="carousel-caption d-none d-md-block">
                    <h1>伊予清水屋スタジオ</h1>
                    <p>Description</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="assets/images/contents/yokonaga/toppng1.png" class="w-100 d-block" alt="Second slide"
                    style="height:400px; object-fit:contain; object-position:center center; background:#000;" />
                <div class="carousel-caption d-none d-md-block">
                    <h1>伊予清水屋スタジオ</h1>
                    <p>Description</p>
                </div>
            </div>
            <div class="carousel-item">
                <img src="assets/images/contents/yokonaga/1200x300_top04.jpg" class="w-100 d-block"
                    alt="Third slide"
                    style="height:400px; object-fit:contain; object-position:center center; background:#000;" />
                <div class="carousel-caption d-none d-md-block">
                    <h1>伊予清水屋スタジオ</h1>
                    <p>Description</p>
                </div>
            </div>
        </div>
        <button class="carousel-control-prev" type="button" data-bs-target="#carouselId" data-bs-slide="prev">
            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#carouselId" data-bs-slide="next">
            <span class="carousel-control-next-icon" aria-hidden="true"></span>
            <span class="visually-hidden">Next</span>
        </button>
    </div>
    <section id="TOPGROUP">
        <div class="container my-4">
            <div class="row row-cols-1 row-cols-md-3 g-4">
                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/itlogo/WordPress-logotype-st.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Wordpress WP-Shimizuya</h5>
                            <h3 class="card-subtitle mb-2 text-muted">Web備忘録</h3>
                            <p class="card-text">
                                WordPressは、世界中で広く利用されているオープンソースのCMS（コンテンツ管理システム）です。ブログやWebサイトの作成・管理が簡単にでき、豊富なテーマやプラグインで機能拡張も可能です。
                                https://192.168.0.50/wp-shimizuya/
                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://192.168.0.50/wp-shimizuya" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/itlogo/laravel_logo_icon.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Laravel Ver.12</h5>
                            <h3 class="card-subtitle mb-2 text-muted">l12_shimizuya</h3>
                            <p class="card-text">
                                Laravelは、PHPで書かれた現代的なWebアプリケーションフレームワークです。エレガントな構文とMVCアーキテクチャを採用し、
                                Eloquent ORM、Bladeテンプレートエンジン、Artisanコマンドラインツールなど豊富な機能を提供します。
                                開発効率を向上させる多くの便利な機能が組み込まれており、Web開発者に人気の高いフレームワークです。
                                https://192.168.0.50/l12_shimizuya/photos
                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://192.168.0.50/l12_shimizuya/" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/brand/TOMMOROW.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Free-Hit.online</h5>
                            <h3 class="card-subtitle mb-2 text-muted">伊予清水屋スタジオ</h3>
                            <p class="card-text">Webシステム開発
                                Wordpress
                                Laravel. You can add more
                                description here.
                                https://www.shimizuya.free-hit.online/wp/</p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://www.shimizuya.free-hit.online/wp/" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section id="contents">
        <div class="container my-4">
            <div class="row row-cols-1 row-cols-md-3 g-4">
                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/itlogo/WordPress-logotype-st.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Wordpress WP-Shimizuya</h5>
                            <h3 class="card-subtitle mb-2 text-muted">Web備忘録</h3>
                            <p class="card-text">
                                企業向けWebホームページ
                                ビデオ背景を持つレスポンシブなビジネス向けテンプレート
                                TEMPLATEDによってデザインされリリースされました。


                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://192.168.0.50/industrious/" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/itlogo/laravel_logo_icon.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Laravel Ver.12</h5>
                            <h3 class="card-subtitle mb-2 text-muted">l12_Cycloregaining</h3>
                            <p class="card-text">
                                Laravelは、PHPで書かれた現代的なWebアプリケーションフレームワークです。エレガントな構文とMVCアーキテクチャを採用し、
                                Eloquent ORM、Bladeテンプレートエンジン、Artisanコマンドラインツールなど豊富な機能を提供します。
                                開発効率を向上させる多くの便利な機能が組み込まれており、Web開発者に人気の高いフレームワークです。
                                https://192.168.0.50/l12_Cycloregaining/public/
                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://192.168.0.50/l12_Cycloregaining/public/" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="assets/images/itlogo/laravel_logo_icon.png" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Laravel Ver.12</h5>
                            <h3 class="card-subtitle mb-2 text-muted">l12_cyclor</h3>
                            <p class="card-text">This is the detail text for card. You can add more
                                description here.s
                                https://192.168.0.50/l12_cyclor/public/</p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="https://192.168.0.50/l12_cyclor/public/" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <section id="contents">
        <div class="container my-4">
            <div class="row row-cols-1 row-cols-md-3 g-4">

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="{{ asset('assets/images/svg/onsen_color.svg') }}" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">温泉</h5>
                            <h3 class="card-subtitle mb-2 text-muted">温泉</h3>
                            <p class="card-text">全国　温泉一覧</p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="{{ url('/onsens') }}" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="{{ asset('assets/images/svg/ramen-svgrepo-com.svg') }}" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">ラーメン</h5>
                            <h3 class="card-subtitle mb-2 text-muted">ラーメン</h3>
                            <p class="card-text">
                                ラーメン
                                <br />
                                様々な種類のラーメンを提供するお店です。

                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="{{ url('/ramens') }}" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>

                <div class="col">
                    <div class="card h-100">
                        <div
                            style="width:100%;height:200px;display:flex;align-items:center;justify-content:center;overflow:hidden;background:#fff;">
                            <img src="{{ asset('assets/images/svg/roadside_station-1.svg') }}" class="card-img-top"
                                alt="Card image"
                                style="max-width:100%;max-height:100%;object-fit:contain;object-position:center center;display:block;">
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">道の駅一覧</h5>
                            <h3 class="card-subtitle mb-2 text-muted">道の駅一覧</h3>
                            <p class="card-text">
                                全国　道の駅一覧
                            </p>
                        </div>
                        <div class="card-footer d-flex justify-content-between">
                            <!-- <a href="#" class="btn btn-primary">一覧へ</a> -->
                            <a href="{{ url('/roadstations') }}" class="btn btn-outline-secondary">詳細</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

</main>