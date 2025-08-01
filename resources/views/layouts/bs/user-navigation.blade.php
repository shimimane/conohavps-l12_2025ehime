<style>
    .img-figure {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        text-align: center;
        margin-bottom: 20px;
    }

    .img-figure img {
        width: 100px;
        height: 50px;
    }

    .img-figure span {
        margin-top: 5px;
    }

    .nav-link {
        text-decoration: none;
        color: #000;
        font-size: 14px;
    }

    .nav-link:hover {
        text-decoration: none;
        font-size: 1.2rem;
        color: #007bff;
    }

    .nav-link.active {
        font-size: 1.2rem;
        color: #007bff;
    }

    .nav-link.disabled {
        color: #6c757d;
    }
</style>
<section>
    <div class="container">
        <div class="row justify-content-start d-flex ">
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ URL('/') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/home_50dp_000000_FILL1_wght400_GRAD0_opsz48_b.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">Home</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ URL('/websystem') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/i_02.svg') }}" alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">WebSystem</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ URL('/laravel') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/itlogo/laravel_logo_icon.png') }}" alt="Logo"
                            class="img-fluid">
                        <span class="d-flex text-center">Laravel</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ URL('/wordpress') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/itlogo/WordPress-logotype-st.png') }}" alt="Logo"
                            class="img-fluid">
                        <span class="d-flex text-center">Wordpress</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="https://iyo-shimizuya.com/wordpress/" target="_blank" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/itlogo/computer-programming-software-developer-software-engineering-application-software-software-development-internet-computer-technology-a71f0c211b7c1aff2a3fa738a9d2f46d.png') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">備忘録</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('front-page') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">伊予清水屋スタジオ</span>
                    </div>
                </a>
            </div>
            @auth
            @if (Auth::user()->role >= 2)
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('members.menu') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">メンバーメニュー</span>
                    </div>
                </a>
            </div>
            @endif
            @endauth
            @auth
            @if (Auth::user()->role >= 2)
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('events.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">イベントメニュー</span>
                    </div>
                </a>
            </div>
            @endif
            @endauth
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('login') }}">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/logout_48dp_5F6368_FILL0_wght400_GRAD0_opsz48.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">会員ログイン</span>
                    </div>
                </a>
            </div>
            @auth
            <div class="col-lg-2 col-md-4 col-sm-6 col-12 justify-content-center">
                <div class="img-figure" style="height: 70px; display: flex; flex-direction: column; justify-content: center;">
                    <span class="d-flex flex-column text-center align-items-center justify-content-center" style="height: 100%;">
                        <small style="display: flex; align-items: center; height: 50px;">
                            @switch(Auth::user()->role)
                            @case(0)
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="ゲスト" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            ゲスト
                            @break
                            @case(1)
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="メンバー" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            メンバー
                            @break
                            @case(2)
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="管理者" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            管理者
                            @break
                            @case(3)
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="オーナー" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            オーナー
                            @break
                            @case(9)
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="システム" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            システム
                            @break
                            @default
                            <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}" alt="不明" style="width:100px;height:50px;object-fit:contain;vertical-align:middle; margin-right: 8px;">
                            不明
                            @endswitch
                        </small>
                        <strong style="line-height: 1;">{{ Auth::user()->name }}</strong>
                    </span>
                </div>
            </div>
            @endauth
        </div>
    </div>
</section>