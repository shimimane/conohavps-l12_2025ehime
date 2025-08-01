@extends('layouts.bs.app')

@section('content')
    @include('layouts.bs.user-navigation')

<section>
    <div class="container">
        <div class="row">
            <div class="col-md-12">
                <div class="d-flex justify-content-between align-items-center mb-3">
                    <h3>ファイルが見つからない写真</h3>
                    <div>
                        @if($missingPhotos->count() > 0)
                            <form action="{{ route('photos.cleanup') }}" method="POST" class="d-inline" 
                                  onsubmit="return confirm('ファイルが存在しない{{ $missingPhotos->count() }}件の写真データを削除しますか？この操作は元に戻せません。')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-danger me-2">
                                    <i class="fas fa-trash"></i> 全て削除
                                </button>
                            </form>
                        @endif
                        <a href="{{ route('photos.index') }}" class="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left"></i> 戻る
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

                @if($missingPhotos->count() > 0)
                    <div class="alert alert-warning">
                        <i class="fas fa-exclamation-triangle"></i>
                        <strong>{{ $missingPhotos->count() }}件</strong>の写真でファイルが見つかりません。
                    </div>

                    <div class="row">
                        @foreach($missingPhotos as $photo)
                            <div class="col-lg-3 col-md-4 col-sm-6 mb-4">
                                <div class="card border-warning">
                                    <div class="position-relative">
                                        <div class="image-error d-flex align-items-center justify-content-center" 
                                             style="height: 200px; background-color: #fff3cd; border: 2px dashed #ffc107;">
                                            <div class="text-center text-warning">
                                                <i class="fas fa-exclamation-triangle fa-2x mb-2"></i>
                                                <br>ファイルが見つかりません
                                            </div>
                                        </div>
                                    </div>
                                    <div class="card-body">
                                        <h6 class="card-title">{{ $photo->title ?? '無題' }}</h6>
                                        <p class="card-text small text-muted">
                                            ファイルパス: <code>{{ $photo->file_path }}</code>
                                        </p>
                                        <p class="card-text small text-muted">
                                            {{ $photo->description ? Str::limit($photo->description, 50) : '説明なし' }}
                                        </p>
                                        <div class="d-flex justify-content-between mb-2">
                                            <small class="text-muted">
                                                {{ $photo->formatted_file_size }}
                                            </small>
                                            <small class="text-muted">
                                                {{ $photo->created_at->format('Y/m/d') }}
                                            </small>
                                        </div>
                                        @if($photo->user)
                                            <small class="text-muted d-block mb-2">
                                                投稿者: {{ $photo->user->name }}
                                            </small>
                                        @endif
                                        
                                        <!-- 個別操作ボタン -->
                                        <div class="btn-group w-100" role="group">
                                            <form action="{{ route('photos.fix', $photo) }}" method="POST" class="d-inline w-50">
                                                @csrf
                                                @method('PUT')
                                                <input type="hidden" name="action" value="delete">
                                                <button type="submit" class="btn btn-sm btn-outline-danger w-100" 
                                                        onclick="return confirm('この写真データを削除しますか？')">
                                                    <i class="fas fa-trash"></i> 削除
                                                </button>
                                            </form>
                                            <button type="button" class="btn btn-sm btn-outline-primary w-50" 
                                                    data-bs-toggle="modal" data-bs-target="#editModal{{ $photo->id }}">
                                                <i class="fas fa-edit"></i> 修正
                                            </button>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- 修正モーダル -->
                            <div class="modal fade" id="editModal{{ $photo->id }}" tabindex="-1">
                                <div class="modal-dialog">
                                    <div class="modal-content">
                                        <div class="modal-header">
                                            <h5 class="modal-title">写真データの修正</h5>
                                            <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                                        </div>
                                        <form action="{{ route('photos.fix', $photo) }}" method="POST">
                                            @csrf
                                            @method('PUT')
                                            <div class="modal-body">
                                                <input type="hidden" name="action" value="update_path">
                                                <div class="mb-3">
                                                    <label class="form-label">現在のファイルパス</label>
                                                    <input type="text" class="form-control" value="{{ $photo->file_path }}" readonly>
                                                </div>
                                                <div class="mb-3">
                                                    <label class="form-label">新しいファイルパス</label>
                                                    <input type="text" name="new_file_path" class="form-control" 
                                                           placeholder="photos/new_filename.jpg">
                                                    <div class="form-text">storage/app/public/ からの相対パスを入力してください</div>
                                                </div>
                                            </div>
                                            <div class="modal-footer">
                                                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">キャンセル</button>
                                                <button type="submit" class="btn btn-primary">更新</button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>
                        @endforeach
                    </div>
                @else
                    <div class="text-center py-5">
                        <i class="fas fa-check-circle fa-3x text-success mb-3"></i>
                        <h5 class="text-success">すべての写真ファイルが正常です</h5>
                        <p class="text-muted">ファイルが見つからない写真はありません</p>
                        <a href="{{ route('photos.index') }}" class="btn btn-primary">
                            <i class="fas fa-arrow-left"></i> 写真ギャラリーに戻る
                        </a>
                    </div>
                @endif
            </div>
        </div>
    </div>
</section>

@endsection

@push('styles')
<style>
.card.border-warning {
    border-color: #ffc107 !important;
}

.image-error {
    border-radius: 8px 8px 0 0;
}
</style>
@endpush
