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
                            <h4 class="mb-0">写真情報を編集</h4>
                            <div>
                                <a href="{{ route('photos.show', $photo) }}" class="btn btn-outline-secondary">
                                    <i class="fas fa-arrow-left"></i> 戻る
                                </a>
                            </div>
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

                        <div class="row">
                            <div class="col-md-6">
                                <!-- 写真プレビュー -->
                                <div class="mb-3">
                                    <label class="form-label">現在の写真</label>
                                    <div class="text-center">
                                        <img src="{{ asset($photo->file_url) }}" 
                                             alt="{{ $photo->title ?? $photo->original_name }}"
                                             class="img-fluid"
                                             style="max-height: 300px; border: 1px solid #ddd; border-radius: 8px;">
                                    </div>
                                </div>
                                
                                <!-- 写真情報 -->
                                <div class="mb-3">
                                    <small class="text-muted">
                                        <strong>ファイル名:</strong> {{ $photo->original_name }}<br>
                                        <strong>サイズ:</strong> {{ $photo->formatted_file_size }}<br>
                                        @if($photo->width && $photo->height)
                                            <strong>画像サイズ:</strong> {{ $photo->width }} × {{ $photo->height }} px<br>
                                        @endif
                                        <strong>アップロード日:</strong> {{ $photo->created_at->format('Y年m月d日 H:i') }}
                                    </small>
                                </div>
                            </div>
                            
                            <div class="col-md-6">
                                <form action="{{ route('photos.update', $photo) }}" method="POST">
                                    @csrf
                                    @method('PUT')
                                    
                                    <div class="mb-3">
                                        <label for="title" class="form-label">タイトル</label>
                                        <input type="text" 
                                               class="form-control @error('title') is-invalid @enderror" 
                                               id="title" 
                                               name="title" 
                                               value="{{ old('title', $photo->title) }}"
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
                                                  rows="4" 
                                                  placeholder="写真の説明を入力（任意）">{{ old('description', $photo->description) }}</textarea>
                                        @error('description')
                                            <div class="invalid-feedback">{{ $message }}</div>
                                        @enderror
                                    </div>

                                    <div class="d-grid gap-2">
                                        <button type="submit" class="btn btn-primary">
                                            <i class="fas fa-save"></i> 保存
                                        </button>
                                        <a href="{{ route('photos.show', $photo) }}" class="btn btn-outline-secondary">
                                            キャンセル
                                        </a>
                                    </div>
                                </form>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

@endsection
