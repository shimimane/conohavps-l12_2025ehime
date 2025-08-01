@extends('layouts.bs.app')

@section('content')
@include('layouts.bs.user-navigation')

<section>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-10">
                <div class="card">
                    <div class="card-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <h4 class="mb-0">{{ $photo->title ?? $photo->original_name }}</h4>
                            <div>
                                <a href="{{ route('photos.index') }}" class="btn btn-outline-secondary me-2">
                                    <i class="fas fa-arrow-left"></i> 一覧に戻る
                                </a>
                                <a href="{{ route('photos.edit', $photo) }}" class="btn btn-outline-primary me-2">
                                    <i class="fas fa-edit"></i> 編集
                                </a>
                                <form action="{{ route('photos.destroy', $photo) }}" method="POST" style="display: inline;"
                                    onsubmit="return confirm('この写真を削除しますか？')">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-outline-danger">
                                        <i class="fas fa-trash"></i> 削除
                                    </button>
                                </form>
                            </div>
                        </div>
                    </div>
                    <div class="card-body">
                        @if(session('success'))
                        <div class="alert alert-success alert-dismissible fade show" role="alert">
                            {{ session('success') }}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                        @endif

                        <div class="row">
                            <!-- 画像表示エリア -->
                            <div class="col-xl-8 col-lg-7 col-md-12 mb-4">
                                <div class="image-display-container">
                                    @php 
                                        $imgUrl = asset('storage/' . $photo->file_path);
                                        $noImageUrl = asset('images/no-image.png');
                                    @endphp
                                    <img src="{{ $imgUrl }}"
                                        alt="{{ $photo->title ?? $photo->original_name }}"
                                        class="img-fluid photo-main-image"
                                        onerror="this.src='{{ asset('images/no-image.png') }}'; this.alt='画像なし';">
                                    <script>
                                        var photoLocation = {!! json_encode(['lat' => $photo->latitude, 'lng' => $photo->longitude]) !!};
                                    </script>
                                </div>

                                <!-- URLコピー -->
                                <div class="mt-3">
                                    <label class="form-label">画像URL</label>
                                    <div class="input-group">
                                        <input type="text"
                                            class="form-control"
                                            id="imageUrl"
                                            value="{{ $photo->image_url }}"
                                            readonly>
                                        <button class="btn btn-outline-secondary"
                                            type="button"
                                            onclick="copyToClipboard()">
                                            <i class="fas fa-copy"></i> コピー
                                        </button>
                                    </div>
                                </div>
                            </div>

                            <!-- 情報表示エリア -->
                            <div class="col-xl-4 col-lg-5 col-md-12">
                                <div class="photo-info-panel">
                                    <h5><i class="fas fa-info-circle me-2"></i>写真情報</h5>

                                    @if($photo->description)
                                    <div class="info-section mb-3">
                                        <div class="info-row">
                                            <span class="info-label">説明:</span>
                                            <span class="info-value">{{ $photo->description }}</span>
                                        </div>
                                    </div>
                                    @endif

                                    <div class="info-section">
                                        <div class="info-row">
                                            <span class="info-label">ファイル名:</span>
                                            <span class="info-value">{{ $photo->original_name }}</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">ファイルサイズ:</span>
                                            <span class="info-value">{{ $photo->formatted_file_size }}</span>
                                        </div>
                                        @if($photo->width && $photo->height)
                                        <div class="info-row">
                                            <span class="info-label">画像サイズ:</span>
                                            <span class="info-value">{{ $photo->width }} × {{ $photo->height }} px</span>
                                        </div>
                                        @endif
                                        <div class="info-row">
                                            <span class="info-label">形式:</span>
                                            <span class="info-value">{{ strtoupper(pathinfo($photo->original_name, PATHINFO_EXTENSION)) }}</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">アップロード日:</span>
                                            <span class="info-value">{{ $photo->created_at->format('Y年m月d日 H:i') }}</span>
                                        </div>
                                        @if($photo->user)
                                        <div class="info-row">
                                            <span class="info-label">投稿者:</span>
                                            <span class="info-value">{{ $photo->user->name }}</span>
                                        </div>
                                        @endif
                                    </div>

                                    <!-- GPS情報 -->
                                    @if($photo->hasGpsData())
                                    <div class="info-section mt-4">
                                        <h6><i class="fas fa-map-marker-alt me-2"></i>GPS位置情報</h6>
                                        <div class="info-row">
                                            <span class="info-label">緯度:</span>
                                            <span class="info-value">
                                                {{ $photo->latitude }}°
                                                <small class="text-muted">({{ $photo->formatted_gps['latitude'] }})</small>
                                            </span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">経度:</span>
                                            <span class="info-value">
                                                {{ $photo->longitude }}°
                                                <small class="text-muted">({{ $photo->formatted_gps['longitude'] }})</small>
                                            </span>
                                        </div>
                                        @if($photo->gps_altitude)
                                        <div class="info-row">
                                            <span class="info-label">高度:</span>
                                            <span class="info-value">{{ $photo->gps_altitude }}</span>
                                        </div>
                                        @endif
                                        @if($photo->gps_timestamp)
                                        <div class="info-row">
                                            <span class="info-label">GPS撮影時刻:</span>
                                            <span class="info-value">{{ $photo->gps_timestamp }}</span>
                                        </div>
                                        @endif
                                    </div>

                                    <!-- 地図表示ボタン -->
                                    <div class="d-grid gap-2 mt-3 mb-3">
                                        <a href="{{ $photo->google_maps_url }}"
                                            target="_blank"
                                            class="btn btn-info btn-sm">
                                            <i class="fas fa-map-marker-alt"></i> Google Mapsで表示
                                        </a>
                                        <button type="button"
                                            class="btn btn-outline-info btn-sm"
                                            onclick="toggleMap()">
                                            <i class="fas fa-map"></i> 地図を表示/非表示
                                        </button>
                                    </div>

                                    <!-- 地図表示エリア -->
                                    <div id="mapContainer" style="display: none;">
                                        <div id="map" style="width: 100%; height: 250px; border-radius: 8px;"></div>
                                    </div>
                                    @endif

                                    <!-- ダウンロードボタン -->
                                    <div class="d-grid mt-3">
                                        <a href="{{ $photo->image_url }}"
                                            download="{{ $photo->original_name }}"
                                            class="btn btn-success btn-sm">
                                            <i class="fas fa-download"></i> ダウンロード
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

@php $photoLocation = ['lat' => $photo->latitude, 'lng' => $photo->longitude]; @endphp
<script>
    var photoLocation = @json($photoLocation);
</script>

@endsection

@push('styles')
<style>
    .image-display-container {
        position: relative;
        width: 100%;
        background-color: #f8f9fa;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        /* 統一されたアスペクト比を設定 */
        aspect-ratio: 16/10;
        min-height: 300px;
        max-height: 600px;
    }

    .photo-main-image {
        width: 100%;
        height: 100%;
        object-fit: contain;
        object-position: center;
        background-color: #f8f9fa;
    }

    .photo-info-panel {
        background-color: #fff;
        border-radius: 8px;
        padding: 1.2rem;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        height: fit-content;
        position: sticky;
        top: 20px;
    }

    .photo-info-panel h5 {
        color: #2c3e50;
        border-bottom: 2px solid #3498db;
        padding-bottom: 0.5rem;
        margin-bottom: 1rem;
        font-size: 1.1rem;
        font-weight: 600;
    }

    .photo-info-panel h6 {
        color: #34495e;
        margin-bottom: 0.8rem;
        font-weight: 600;
        font-size: 1rem;
    }

    /* 新しいコンパクトな情報表示スタイル */
    .info-section {
        margin-bottom: 1rem;
    }

    .info-row {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        padding: 0.4rem 0;
        border-bottom: 1px solid #f1f3f4;
    }

    .info-row:last-child {
        border-bottom: none;
    }

    .info-label {
        font-weight: 500;
        color: #6c757d;
        min-width: 30%;
        font-size: 0.9rem;
        flex-shrink: 0;
    }

    .info-value {
        color: #343a40;
        font-size: 0.9rem;
        text-align: right;
        word-break: break-all;
        line-height: 1.3;
    }

    .info-value small {
        display: block;
        font-size: 0.8rem;
        margin-top: 0.2rem;
    }

    /* テーブルスタイルの削除（使用しない） */
    .table-sm td {
        display: none;
    }

    /* ボタンスタイルの改善 */
    .btn-sm {
        padding: 0.4rem 0.8rem;
        font-size: 0.875rem;
        border-radius: 6px;
        font-weight: 500;
    }

    .btn-info,
    .btn-outline-info {
        border-radius: 6px;
        font-weight: 500;
    }

    .btn-success {
        border-radius: 6px;
        font-weight: 500;
    }

    /* マップコンテナ */
    #mapContainer {
        border-radius: 8px;
        overflow: hidden;
        margin-top: 1rem;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    /* URLコピー入力フィールド */
    .input-group .form-control {
        border-radius: 6px 0 0 6px;
    }

    .input-group .btn {
        border-radius: 0 6px 6px 0;
    }

    /* レスポンシブ対応 */
    @media (max-width: 991.98px) {
        .photo-info-panel {
            position: relative;
            top: auto;
            margin-top: 0;
        }

        .image-display-container {
            aspect-ratio: 4/3;
            margin-bottom: 1rem;
        }
    }

    @media (max-width: 767.98px) {
        .image-display-container {
            aspect-ratio: 1/1;
            min-height: 250px;
        }

        .photo-info-panel {
            padding: 1rem;
        }

        .info-label {
            min-width: 35%;
            font-size: 0.85rem;
        }

        .info-value {
            font-size: 0.85rem;
        }

        .info-row {
            padding: 0.3rem 0;
        }
    }

    /* 大画面での横長レイアウト最適化 */
    @media (min-width: 1200px) {
        .image-display-container {
            aspect-ratio: 16/9;
            max-height: 500px;
        }

        .photo-info-panel {
            padding: 1.5rem;
        }
    }

    /* 長いファイル名の処理 */
    .info-value {
        overflow-wrap: break-word;
        word-wrap: break-word;
        hyphens: auto;
    }
</style>
@endpush

@push('scripts')
<!-- Google Maps API -->
@if($photo->hasGpsData())
<script async defer src="https://maps.googleapis.com/maps/api/js?key={{ env('GOOGLE_MAPS_API_KEY', 'YOUR_API_KEY') }}&callback=initMap"></script>
<script>
let map;
let marker;
let mapInitialized = false;

function toggleMap() {
    const mapContainer = document.getElementById('mapContainer');
    if (mapContainer.style.display === 'none') {
        mapContainer.style.display = 'block';
        if (!mapInitialized) {
            initMap();
            mapInitialized = true;
        }
    } else {
        mapContainer.style.display = 'none';
    }
}

function initMap() {
    @php $photoLocation = ['lat' => $photo->latitude, 'lng' => $photo->longitude]; @endphp
    <script>
        var photoLocation = @json($photoLocation);
    </script>
    map = new google.maps.Map(document.getElementById('map'), {
        zoom: 15,
        center: photoLocation,
    });
    marker = new google.maps.Marker({
        position: photoLocation,
        map: map,
        title: '{{ $photo->title ?? $photo->original_name }}',
        icon: {
            url: 'https://maps.google.com/mapfiles/ms/icons/red-dot.png',
            scaledSize: new google.maps.Size(32, 32)
        }
    });
    const infoWindow = new google.maps.InfoWindow({
        content: `
            <div style=\"text-align: center; min-width: 200px;\">
                <img src=\"{{ $photo->image_url }}\" 
                     style=\"width: 150px; height: 100px; object-fit: cover; border-radius: 4px; margin-bottom: 8px;\"
                     onerror=\"this.style.display='none'\">
                <h6>{{ $photo->title ?? $photo->original_name }}</h6>
                <p style=\"margin: 0; font-size: 12px; color: #666;\">
                    緯度: {{ $photo->latitude }}<br>
                    経度: {{ $photo->longitude }}
                    @if($photo->gps_altitude)
                    <br>高度: {{ $photo->gps_altitude }}
                    @endif
                </p>
            </div>
        `
    });
    marker.addListener('click', () => {
        infoWindow.open(map, marker);
    });
}
</script>
@endif
@endpush