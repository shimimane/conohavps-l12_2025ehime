<section>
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
    <div class="container">
        <div class="row justify-content-start d-flex ">
            @auth
            @if (Auth::user()->role >= 2)
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ url('/members/menu') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/kkrn_icon_user_3.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">メンバーメニュ</span>
                    </div>
                </a>
            </div>
            @endif
            @endauth
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('users.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/groups_50dp_5F6368_FILL0_wght400_GRAD0_opsz48.svg') }}"
                            alt="Logo" class="img-fluid mx-auto d-block">
                        <span class="d-flex text-center">ユーザ一覧</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('companies.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/build003.svg') }}" alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">会社情報</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('departments.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/diversity_3_50dp_5F6368_FILL0_wght400_GRAD0_opsz48.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">部署情報</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('positions.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/trading-svgrepo-com.svg') }}"
                            alt="Logo" class="img-fluid">
                        <span class="d-flex text-center">役職情報</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('iyo-shimizuya') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/home_50dp_000000_FILL1_wght400_GRAD0_opsz48_b.svg') }}"
                            alt="ゲストメニュー" class="img-fluid mx-auto d-block" style="width: 48px; height: 48px; object-fit: contain;">
                        <span class="d-flex justify-content-center text-center mt-1">ゲストメニュー</span>
                    </div>
                </a>
            </div>
            <div class="col-lg-1 col-md-3 col-sm-4 col-6 justify-content-center">
                <a class="nav-link" href="{{ route('photos.index') }}" aria-current="page">
                    <div class="img-figure">
                        <img src="{{ asset('assets/images/svg/photo-camera-with-pixels-symbol-svgrepo-com.svg') }}"
                            alt="写真管理" class="img-fluid mx-auto d-block" style="width: 48px; height: 48px; object-fit: contain;">
                        <span class="d-flex justify-content-center text-center mt-1">写真管理</span>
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
            </div> @endauth
        </div>
    </div>
</section>