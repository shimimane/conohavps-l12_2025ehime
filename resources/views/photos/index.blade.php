@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')

<section>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3>写真ギャラリー</h3>
                    <div>
                        <a href="{{ route('photos.missing') }}" class="btn btn-warning me-2">
                            <i class="fas fa-exclamation-triangle"></i> 問題のある写真
                        </a>
                        <a href="{{ route('photos.create') }}" class="btn btn-primary">
                            <i class="fas fa-plus"></i> 写真をアップロード
                        </a>
                    </div>
                </div>

                @if(session('success'))
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    {{ session('success') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                @endif

                @if(session('error'))
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    {{ session('error') }}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
                @endif

                <!-- ローディング表示 -->
                <div id="loading" class="text-center py-5" style="display: none;">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">読み込み中...</span>
                    </div>
                    <p class="mt-2">写真を読み込んでいます...</p>
                </div>

                <!-- コンテンツ表示 -->
                <div id="photo-content">
                    @if($photos && $photos->count() > 0)
                    <div class="row">
                        @foreach($photos as $photo)
                        <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                            <div class="card">
                                <div class="position-relative">
                                    @if($photo->fileExists())
                                    <div class="image-container">
                                        @php $imgUrl = asset('storage/' . $photo->file_path); @endphp
                                        <img src="{{ $imgUrl }}"
                                            class="card-img-top"
                                            alt="{{ $photo->title ?? $photo->original_name }}"
                                            style="opacity: 0; transition: opacity 0.3s;"
                                            onload="this.style.opacity='1'"
                                            onerror="handleImageError(this, '{{ $imgUrl }}', '{{ $photo->file_path }}')"
                                            data-photo-id="{{ $photo->id }}">
                                    </div>
                                    @else
                                    <div class="image-container d-flex align-items-center justify-content-center" style="background-color: #f8f9fa; border: 2px dashed #dee2e6;">
                                        <div class="text-center text-muted">
                                            <i class="fas fa-camera fa-2x mb-2"></i>
                                            <br>画像が見つかりません
                                            <br><small>{{ $photo->file_path }}</small>
                                        </div>
                                    </div>
                                    {{ $photo->image_url }}
                                    @endif
                                    <div class="position-absolute top-0 end-0 p-2">
                                        <div class="dropdown">
                                            <button class="btn btn-sm btn-outline-light dropdown-toggle"
                                                type="button" data-bs-toggle="dropdown">
                                                <i class="fas fa-ellipsis-v"></i>
                                            </button>
                                            <ul class="dropdown-menu">
                                                <li><a class="dropdown-item" href="{{ route('photos.show', $photo) }}">詳細</a></li>
                                                <li><a class="dropdown-item" href="{{ route('photos.edit', $photo) }}">編集</a></li>
                                                <li>
                                                    <hr class="dropdown-divider">
                                                </li>
                                                <li>
                                                    <form action="{{ route('photos.destroy', $photo) }}" method="POST"
                                                        onsubmit="return confirm('この写真を削除しますか？')">
                                                        @csrf
                                                        @method('DELETE')
                                                        <button type="submit" class="dropdown-item text-danger">削除</button>
                                                    </form>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <p class="card-text small text-muted">
                                        {{ $photo->description ? Str::limit($photo->description, 50) : '説明なし' }}
                                    </p>
                                    <div class="d-flex justify-content-between">
                                        <small class="text-muted">
                                            {{ $photo->formatted_file_size }}
                                        </small>
                                        <small class="text-muted">
                                            {{ $photo->created_at->format('Y/m/d') }}
                                        </small>
                                    </div>
                                    @if($photo->user)
                                    <small class="text-muted d-block">
                                        投稿者: {{ $photo->user->name }}
                                    </small>
                                    @endif
                                </div>
                            </div>
                        </div>
                        @endforeach
                    </div>
                    <!-- ページネーション（最下部に1つだけ） -->
                    <nav aria-label="ページナビゲーション" class="mt-4">
                        <ul class="pagination justify-content-center">
                            {!! $photos->links() !!}
                        </ul>
                    </nav>
                    @else
                    <div class="text-center py-5">
                        <i class="fas fa-camera fa-3x text-muted mb-3"></i>
                        <h5 class="text-muted">まだ写真がありません</h5>
                        <p class="text-muted">最初の写真をアップロードしてみましょう</p>
                        <a href="{{ route('photos.create') }}" class="btn btn-primary">
                            <i class="fas fa-plus"></i> 写真をアップロード
                        </a>
                    </div>
                    @endif
                </div>
            </div>
        </div>
    </div>
</section>

@endsection

@push('styles')
<style>
    .card {
        transition: transform 0.2s;
        height: 100%;
        /* カードの高さを統一 */
    }

    .card:hover {
        transform: translateY(-5px);
    }

    .image-container {
        position: relative;
        width: 100%;
        height: 200px;
        overflow: hidden;
        background-color: #f8f9fa;
    }

    .image-container img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        object-position: center;
    }

    .image-loading {
        background: #f8f9fa;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 200px;
    }

    .image-error {
        background: #f8f9fa;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 200px;
        color: #6c757d;
    }

    /* グリッドアイテムの高さを統一 */
    .col-lg-3,
    .col-md-4,
    .col-sm-6 {
        display: flex;
        margin-bottom: 1.5rem;
    }

    .card-body {
        flex-grow: 1;
        display: flex;
        flex-direction: column;
    }

    .card-title {
        margin-bottom: 0.5rem;
        line-height: 1.3;
        height: 2.6em;
        /* 2行分の高さを確保 */
        overflow: hidden;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        line-clamp: 2;
        -webkit-box-orient: vertical;
    }

    .card-text {
        flex-grow: 1;
        margin-bottom: 0.5rem;
    }

    /* レスポンシブ対応の改善 */
    @media (max-width: 768px) {
        .image-container {
            height: 180px;
        }
    }

    @media (max-width: 576px) {
        .image-container {
            height: 160px;
        }

        .card-title {
            font-size: 0.9rem;
            height: 2.4em;
        }
    }
</style>
@endpush

@push('scripts')
<script>
    // 画像エラーハンドリング関数
    function handleImageError(img, originalUrl, filePath) {
        console.error('Image failed to load:', {
            src: img.src,
            originalUrl: originalUrl,
            filePath: filePath,
            photoId: img.dataset.photoId
        });

        // 代替URL を試す（正しいパス形式を含める）
        const alternatives = [
            '{{ config("app.url") }}/public/storage/' + filePath,
            originalUrl,
            '{{ config("app.url") }}/storage/' + filePath,
            '{{ asset("images/no-image.svg") }}'
        ];

        let index = 0;
        const tryNextUrl = () => {
            if (index < alternatives.length) {
                console.log('Trying alternative URL:', alternatives[index]);
                img.src = alternatives[index];
                index++;
            }
        };

        // 最初の代替URLを試す
        img.onerror = () => {
            if (index < alternatives.length - 1) {
                tryNextUrl();
            } else {
                // 最後の代替（no-image）を設定
                img.src = alternatives[alternatives.length - 1];
                img.alt = '画像を読み込めません';
                img.style.opacity = '1';
                img.onerror = null; // 無限ループを防ぐ
            }
        };

        tryNextUrl();
    }

    document.addEventListener('DOMContentLoaded', function() {
        // 画像の遅延読み込みを実装
        const images = document.querySelectorAll('img[data-src]');

        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.classList.remove('lazy');
                    imageObserver.unobserve(img);
                }
            });
        });

        images.forEach(img => imageObserver.observe(img));

        // 画像読み込みエラーハンドリング
        document.querySelectorAll('.card-img-top').forEach(img => {
            img.addEventListener('load', function() {
                this.style.opacity = '1';
            });
        });
    });
</script>
@endpush