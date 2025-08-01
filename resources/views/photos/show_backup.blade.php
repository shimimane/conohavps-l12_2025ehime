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
                                    <img src="{{ $photo->image_url }}" 
                                         alt="{{ $photo->title ?? $photo->original_name }}"
                                         class="img-fluid photo-main-image"
                                         onerror="this.src='{{ asset('images/no-image.svg') }}'; this.alt='画像なし';">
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
                                    <h5>写真情報</h5>
                                
                                    @if($photo->description)
                                        <div class="mb-3">
                                            <strong>説明:</strong>
                                            <p class="mt-1">{{ $photo->description }}</p>
                                        </div>
                                    @endif
                                    
                                    <table class="table table-sm">
                                        <tr>
                                            <td><strong>ファイル名:</strong></td>
                                            <td>{{ $photo->original_name }}</td>
                                        </tr>
                                        <tr>
                                            <td><strong>ファイルサイズ:</strong></td>
                                            <td>{{ $photo->formatted_file_size }}</td>
                                        </tr>
                                        @if($photo->width && $photo->height)
                                            <tr>
                                                <td><strong>画像サイズ:</strong></td>
                                                <td>{{ $photo->width }} × {{ $photo->height }} px</td>
                                            </tr>
                                        @endif
                                        <tr>
                                            <td><strong>形式:</strong></td>
                                            <td>{{ strtoupper(pathinfo($photo->original_name, PATHINFO_EXTENSION)) }}</td>
                                        </tr>
                                        <tr>
                                            <td><strong>アップロード日:</strong></td>
                                            <td>{{ $photo->created_at->format('Y年m月d日 H:i') }}</td>
                                        </tr>
                                        @if($photo->user)
                                            <tr>
                                                <td><strong>投稿者:</strong></td>
                                                <td>{{ $photo->user->name }}</td>
                                            </tr>
                                        @endif
                                    </table>
                                    
                                    <!-- GPS情報 -->
                                    @if($photo->hasGpsData())
                                        <h6 class="mt-4 mb-3">GPS位置情報</h6>
                                        <table class="table table-sm">
                                            <tr>
                                                <td><strong>緯度:</strong></td>
                                                <td>
                                                    {{ $photo->latitude }}° 
                                                    <small class="text-muted">({{ $photo->formatted_gps['latitude'] }})</small>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td><strong>経度:</strong></td>
                                                <td>
                                                    {{ $photo->longitude }}° 
                                                    <small class="text-muted">({{ $photo->formatted_gps['longitude'] }})</small>
                                                </td>
                                            </tr>
                                            @if($photo->gps_altitude)
                                                <tr>
                                                    <td><strong>高度:</strong></td>
                                                    <td>{{ $photo->gps_altitude }}</td>
                                                </tr>
                                            @endif
                                            @if($photo->gps_timestamp)
                                                <tr>
                                                    <td><strong>GPS撮影時刻:</strong></td>
                                                    <td>{{ $photo->gps_timestamp }}</td>
                                                </tr>
                                            @endif
                                        </table>
                                        
                                        <!-- 地図表示ボタン -->
                                        <div class="d-grid gap-2 mb-3">
                                            <a href="{{ $photo->google_maps_url }}" 
                                               target="_blank" 
                                               class="btn btn-info">
                                                <i class="fas fa-map-marker-alt"></i> Google Mapsで表示
                                            </a>
                                            <button type="button" 
                                                    class="btn btn-outline-info" 
                                                    onclick="toggleMap()">
                                                <i class="fas fa-map"></i> 地図を表示/非表示
                                            </button>
                                        </div>
                                        
                                        <!-- 地図表示エリア -->
                                        <div id="mapContainer" style="display: none;">
                                            <div id="map" style="width: 100%; height: 300px; border-radius: 8px;"></div>
                                        </div>
                                    @endif
                                    
                                    <!-- ダウンロードボタン -->
                                    <div class="d-grid mt-3">
                                        <a href="{{ $photo->image_url }}" 
                                           download="{{ $photo->original_name }}" 
                                           class="btn btn-success">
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

@endsection

@push('styles')
<style>
.image-display-container {
    position: relative;
    width: 100%;
    background-color: #f8f9fa;
    border-radius: 8px;
    overflow: hidden;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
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
    padding: 1.5rem;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    height: fit-content;
    position: sticky;
    top: 20px;
}

.photo-info-panel h5 {
    color: #2c3e50;
    border-bottom: 2px solid #3498db;
    padding-bottom: 0.5rem;
    margin-bottom: 1rem;
}

.photo-info-panel h6 {
    color: #34495e;
    margin-top: 1.5rem;
    margin-bottom: 1rem;
    font-weight: 600;
}

.table-sm td {
    padding: 0.5rem 0.5rem;
    border-top: 1px solid #dee2e6;
    vertical-align: top;
}

.table-sm td:first-child {
    width: 40%;
    font-weight: 500;
    color: #6c757d;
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
    
    .table-sm td:first-child {
        width: 35%;
        font-size: 0.9rem;
    }
    
    .table-sm td {
        padding: 0.4rem 0.3rem;
        font-size: 0.9rem;
    }
}

/* 大画面での横長レイアウト最適化 */
@media (min-width: 1200px) {
    .image-display-container {
        aspect-ratio: 16/9;
        max-height: 500px;
    }
}

/* ボタンスタイルの改善 */
.btn-info, .btn-outline-info {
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
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
}

/* URLコピー入力フィールド */
.input-group .form-control {
    border-radius: 6px 0 0 6px;
}

.input-group .btn {
    border-radius: 0 6px 6px 0;
}
</style>
@endpush

@push('scripts')
<!-- Google Maps API -->
@if($photo->hasGpsData())
<script async defer src="https://maps.googleapis.com/maps/api/js?key={{ env('GOOGLE_MAPS_API_KEY', 'YOUR_API_KEY') }}&callback=initMap"></script>
@endif

<script>
function copyToClipboard() {
    const urlInput = document.getElementById('imageUrl');
    urlInput.select();
    urlInput.setSelectionRange(0, 99999); // モバイル対応
    
    try {
        document.execCommand('copy');
        // 成功メッセージ
        const button = event.target.closest('button');
        const originalText = button.innerHTML;
        button.innerHTML = '<i class="fas fa-check"></i> コピー済み';
        button.classList.remove('btn-outline-secondary');
        button.classList.add('btn-success');
        
        setTimeout(() => {
            button.innerHTML = originalText;
            button.classList.remove('btn-success');
            button.classList.add('btn-outline-secondary');
        }, 2000);
    } catch (err) {
        console.error('コピーに失敗しました:', err);
    }
}

@if($photo->hasGpsData())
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
    const photoLocation = { lat: {{ $photo->latitude }}, lng: {{ $photo->longitude }} };
    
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
    
    // 情報ウィンドウ
    const infoWindow = new google.maps.InfoWindow({
        content: `
            <div style="text-align: center; min-width: 200px;">
                <img src="{{ $photo->image_url }}" 
                     style="width: 150px; height: 100px; object-fit: cover; border-radius: 4px; margin-bottom: 8px;"
                     onerror="this.style.display='none'">
                <h6>{{ $photo->title ?? $photo->original_name }}</h6>
                <p style="margin: 0; font-size: 12px; color: #666;">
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
@endif
</script>
@endpush
