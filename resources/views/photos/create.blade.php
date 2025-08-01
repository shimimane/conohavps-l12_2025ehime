@extends('layouts.bs.app')

@section('content')
    @include('layouts.bs.user-navigation')

<section>
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8">
                <div class="card">
                    <div class="card-header">
                        <div class="d-flex justify-content-between align-items-center">
                            <h4 class="mb-0">写真をアップロード</h4>
                            <a href="{{ route('photos.index') }}" class="btn btn-outline-secondary">
                                <i class="fas fa-arrow-left"></i> 戻る
                            </a>
                        </div>
                    </div>
                    <div class="card-body">
                        @if ($errors->any())
                            <div class="alert alert-danger">
                                <ul class="mb-0">
                                    @foreach ($errors->all() as $error)
                                        <li>{{ $error }}</li>
                                    @endforeach
                                </ul>
                            </div>
                        @endif

                        <form action="{{ route('photos.store') }}" method="POST" enctype="multipart/form-data" id="photoForm">
                            @csrf
                            
                            <div class="mb-3">
                                <label for="photo" class="form-label">写真を選択 <span class="text-danger">*</span></label>
                                <input type="file" 
                                       class="form-control @error('photo') is-invalid @enderror" 
                                       id="photo" 
                                       name="photo" 
                                       accept="image/*"
                                       capture="camera"
                                       required>
                                <div class="form-text">
                                    対応形式: JPEG, PNG, JPG, GIF (最大10MB)<br>
                                    <i class="fas fa-map-marker-alt text-info"></i> GPS情報付きの写真は位置情報が自動的に記録されます
                                </div>
                                @error('photo')
                                    <div class="invalid-feedback">{{ $message }}</div>
                                @enderror
                            </div>
                            
                            <!-- GPS情報に関する説明 -->
                            <div class="alert alert-info" role="alert">
                                <h6><i class="fas fa-info-circle"></i> GPS位置情報について</h6>
                                <ul class="mb-0 small">
                                    <li>スマホで撮影時は<strong>位置情報サービス</strong>と<strong>カメラの位置情報許可</strong>をONにしてください</li>
                                    <li>屋外で撮影すると、より正確なGPS情報が記録されます</li>
                                    <li>GPS情報が含まれる写真は、詳細画面で地図表示が可能です</li>
                                </ul>
                            </div>

                            <!-- プレビュー -->
                            <div class="mb-3" id="previewContainer" style="display: none;">
                                <label class="form-label">プレビュー</label>
                                <div class="text-center">
                                    <img id="preview" src="" alt="プレビュー" class="img-fluid" style="max-height: 300px; border: 1px solid #ddd; border-radius: 8px;">
                                </div>
                            </div>

                            <div class="mb-3">
                                <label for="title" class="form-label">タイトル</label>
                                <input type="text" 
                                       class="form-control @error('title') is-invalid @enderror" 
                                       id="title" 
                                       name="title" 
                                       value="{{ old('title') }}"
                                       placeholder="写真のタイトルを入力（任意）">
                                @error('title')
                                    <div class="invalid-feedback">{{ $message }}</div>
                                @enderror
                            </div>

                            <div class="mb-3">
                                <label for="description" class="form-label">説明</label>
                                <textarea class="form-control @error('description') is-invalid @enderror" 
                                          id="description" 
                                          name="description" 
                                          rows="3" 
                                          placeholder="写真の説明を入力（任意）">{{ old('description') }}</textarea>
                                @error('description')
                                    <div class="invalid-feedback">{{ $message }}</div>
                                @enderror
                            </div>

                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="{{ route('photos.index') }}" class="btn btn-outline-secondary me-md-2">キャンセル</a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-upload"></i> アップロード
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

@endsection

@push('scripts')
<script>
document.getElementById('photo').addEventListener('change', function(e) {
    const file = e.target.files[0];
    if (file) {
        const reader = new FileReader();
        reader.onload = function(e) {
            const preview = document.getElementById('preview');
            const previewContainer = document.getElementById('previewContainer');
            preview.src = e.target.result;
            previewContainer.style.display = 'block';
        };
        reader.readAsDataURL(file);
    } else {
        document.getElementById('previewContainer').style.display = 'none';
    }
});

// フォーム送信時の処理
document.getElementById('photoForm').addEventListener('submit', function(e) {
    const submitBtn = this.querySelector('button[type="submit"]');
    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> アップロード中...';
    submitBtn.disabled = true;
});
</script>
@endpush
