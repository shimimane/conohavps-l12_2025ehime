@extends('layouts/bs/app')

@section('content')
@include('layouts.bs.admin-navigation')
<div class="container">
    <div class="row">
        <div class="col-lg-4 col-sm-12" style="background-color: #f2f2f2;border-radius: 10px;">
            <ul class="list-unstyled">
                <li>
                    <a class="nav-link fs-5" href="{{ url('/home') }}">
                        <div class="d-flex align-items-center">
                            <span class="fs-3">伊予清水屋</span>
                            <span class="badge bg-primary mx-3 d-flex align-items-center justify-content-center"
                                style="height: 100%;">開発物</span>
                        </div>
                    </a>
                    <hr>
                </li>
                <li>
                    <a class="nav-link fs-5" href="http://iyo-shimizuya.com/l12_conohavps/public">
                        会員制サイトLaravel12 breeze bootstrap gate
                    </a>
                    <hr>
                </li>
                <!-- <li>
                        <a class="nav-link fs-5" href="http://localhost/cms/laravel/public">
                            cms laravel
                        </a>
                        <a class="nav-link fs-5" href="http://localhost/cms/wordpress/">
                            cms wordpress
                        </a>
                    </li> -->
                <li>
                    <hr>
                </li>
                <!-- <li>
                        <a class="nav-link fs-5" href="http://localhost/grandjete/public">
                            Wordpress ローカル 株式会社グランジェテ
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/hamasho/wp/public">
                            Wordpress ローカル 濱商
                        </a>
                    </li>
                    <li>
                        <hr>
                    </li> -->
                <!-- <li>
                        <a class="nav-link fs-5" href="http://localhost/industrious/">
                            php industrious
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/creative/">
                            html creative
                        </a>
                    </li>
                    <li>
                        <hr>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/php/php_bs_login/">
                            php php_bs_login
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/cursor-test/">
                            php ランダムにイメージを表示
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/php/hiro-php/home.php">
                            php hiro-php
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/_javascript/index.php">
                            Javascript 画面切り替え
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/php/php-env-email/">
                            php Email送信フォーム
                        </a>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="http://localhost/wk20250407/php/">
                            php 開発用ベース
                        </a>
                    </li>
                    <li>
                        <hr>
                    </li>
                    <li>
                        <a class="nav-link fs-5" href="https://iyo-shimizuya.com/wordpress">
                            Wordpress iyo-shimizuya.com ブログ（備忘録）
                        </a>
                    </li> -->
                <li>
                    <a class="nav-link fs-5" href="https://www.shimizuya.free-hit.online/wp/">
                        Wordpress 姉妹サイト ConohaWing ブログ（備忘録）
                    </a>
                </li>
                <li>
                    <hr>
                </li>
                <li>
                    @if (Gate::allows('role-greater-equal', 3))
                    <a class="nav-link fs-5" href="http://localhost/phpmyadmin/">
                        mariaDB phpmyadmin
                    </a>
                    @endif
                </li>
            </ul>
        </div>
        <div class="col-lg-8 col-sm-12" style="background-color: #fff;">

            <div class="img-box my-1 d-flex justify-content-center" style="width: 100%;">
                <img src="https://iyo-shimizuya.com/assets/images/logo/TOMMOROW.png" alt="伊予清水屋" class="img-fluid">
            </div>
            <div class="text-center">
                <h1 class="mt-4">伊予清水屋スタジオ</h1>
                <p class="lead">ようこそ、伊予清水屋スタジオのウェブサイトへ！</p>
                <p>このサイトは、伊予清水屋スタジオの情報を提供するために作成しました。</p>
                <p>ぜひ、いろいろなコンテンツをお楽しみください。</p>
                <!-- <p>ご意見やご感想がありましたら、お気軽にお問い合わせください。</p>
                <p>今後とも、伊予清水屋システムをよろしくお願いいたします。</p>
                <p>伊予清水屋システム</p>
                <p>〒791-8084 愛媛県松山市石風呂町</p>
                <p>電話番号: 089-000-0000</p> -->
            </div>
        </div>
    </div>
</div>

<style>
    @media (max-width: 768px) {
        .row {
            flex-direction: column;
        }

        .col-lg-4,
        .col-lg-8 {
            width: 100%;
            margin-bottom: 20px;
        }

        nav {
            display: block;
            /* nav を表示させる */
            overflow-y: auto;
            /* 必要に応じてスクロール可能にする */
            max-height: 300px;
            /* 高さを制限 */
        }
    }
</style>
@endsection