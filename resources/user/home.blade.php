@extends('layouts.bs.app')

@section('content')
    <div class="container my-3">
        <section>
            <div class="row justify-content-center">
                <div id="carouselId" class="carousel slide" data-bs-ride="carousel">
                    <ol class="carousel-indicators">
                        <li data-bs-target="#carouselId" data-bs-slide-to="0" class="active" aria-current="true"
                            aria-label="First slide"></li>
                        <li data-bs-target="#carouselId" data-bs-slide-to="1" aria-label="Second slide"></li>
                        <li data-bs-target="#carouselId" data-bs-slide-to="2" aria-label="Third slide"></li>
                    </ol>
                    <div class="carousel-inner" role="listbox">
                        <div class="carousel-item active">
                            <img src="{{ asset('assets/images/top/11.jpg') }}" class="w-100 d-block" alt="First slide" />
                            <div class="carousel-caption d-none d-md-block">
                                <h3>Title</h3>
                                <p>Description</p>
                            </div>
                        </div>
                        <div class="carousel-item">
                            <img src="{{ asset('assets/images/top/12.jpg') }}" class="w-100 d-block" alt="Second slide" />
                            <div class="carousel-caption d-none d-md-block">
                                <h3>Title</h3>
                                <p>Description</p>
                            </div>
                        </div>
                        <div class="carousel-item">
                            <img src="{{ asset('assets/images/top/13.jpg') }}" class="w-100 d-block" alt="Third slide" />
                            <div class="carousel-caption d-none d-md-block">
                                <h3>Title</h3>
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

            </div>
        </section>
        <section>
            <div class="row justify-content-center my-5">
                <div class="col-md-3">
                    <div class="card">
                        <img src="{{ asset('assets/images/svg/onsens.svg') }}" class="card-img-top" alt="温泉"  style="width: 50%; height: auto; object-fit: cover;"/>
                        <div class="card-body">
                            <h5 class="温泉">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of
                                the card's content.</p>
                            <a href="{{ route('onsens.index' ) }}" class="btn btn-outline-primary">温泉一覧へ</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <img src="{{ asset('assets/images/svg/ramen-svgrepo-com.svg') }}" class="card-img-top" alt="ラーメン" style="width: 50%; height: auto; object-fit: cover;"/>
                        <div class="card-body">
                            <h5 class="ラーメン">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of
                                the card's content.</p>
                            <a href="{{ route('ramens.index' ) }}" class="btn btn-outline-primary">ラーメン店一覧へ</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <img src="{{ asset('assets/images/svg/roadstation.svg') }}" class="card-img-top" alt="道の駅" style="width: 50%; height: auto; object-fit: cover;"/>
                        <div class="card-body">
                            <h5 class="道の駅">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of
                                the card's content.</p>
                            <a href="{{ route('roadstations.index' ) }}" class="btn btn-outline-primary">道の駅一覧へ</a>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card">
                        <img src="{{ asset('assets/images/svg/post_add_24dp_5F6368_FILL0_wght400_GRAD0_opsz24.svg') }}" class="card-img-top" alt="ブログ" style="width: 50%; height: auto; object-fit: cover;"/>
                        <div class="card-body">
                            <h5 class="道の駅">Card title</h5>
                            <p class="card-text">Some quick example text to build on the card title and make up the bulk of
                                the card's content.</p>
                            <a href="{{ url('/wordpress' ) }}" class="btn btn-outline-primary">ブログ一覧へ</a>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    </div>
@endsection
