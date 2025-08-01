@extends('layouts.bs.app')

@section('content')
    <div class="container my-5">
        <div class="row">
            <div class="col-lg-3">
                <div class="card">
                    <div class="card-header">{{ __('User Dashboard') }}</div>

                    <div class="card-body">
                        <ul>
                            <li><a href="{{ route('ramens.index') }}">ラーメン</a></li>
                            <li><a href="{{ route('onsens.index') }}">温泉</a></li>
                            <li><a href="{{ route('roadstations.index') }}">道の駅</a></li>
                        </ul>
                    </div>
                </div>

            </div>
            <div class="col-lg-9">
                <section>
                    <div id="carouselId" class="carousel slide" data-bs-ride="carousel">
                        <ol class="carousel-indicators">
                            <li
                                data-bs-target="#carouselId"
                                data-bs-slide-to="0"
                                class="active"
                                aria-current="true"
                                aria-label="First slide"
                            ></li>
                            <li
                                data-bs-target="#carouselId"
                                data-bs-slide-to="1"
                                aria-label="Second slide"
                            ></li>
                            <li
                                data-bs-target="#carouselId"
                                data-bs-slide-to="2"
                                aria-label="Third slide"
                            ></li>
                        </ol>
                        <div class="carousel-inner" role="listbox">
                            <div class="carousel-item active">
                                <img
                                    src="{{ asset('assets/images/top/01.jpg') }}"
                                    class="w-100 d-block"
                                    alt="First slide"
                                />
                            </div>
                            <div class="carousel-item">
                                <img
                                    src="{{ asset('assets/images/top/02.jpg') }}"
                                    class="w-100 d-block"
                                    alt="Second slide"
                                />
                            </div>
                            <div class="carousel-item">
                                <img
                                    src="{{ asset('assets/images/top/03.jpg') }}"
                                    class="w-100 d-block"
                                    alt="Third slide"
                                />
                            </div>
                        </div>
                        <button
                            class="carousel-control-prev"
                            type="button"
                            data-bs-target="#carouselId"
                            data-bs-slide="prev"
                        >
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Previous</span>
                        </button>
                        <button
                            class="carousel-control-next"
                            type="button"
                            data-bs-target="#carouselId"
                            data-bs-slide="next"
                        >
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Next</span>
                        </button>
                    </div>
                </section>
            </div>
        </div>
    </div>
@endsection
