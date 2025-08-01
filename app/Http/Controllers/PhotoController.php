<?php

namespace App\Http\Controllers;

use App\Models\Photo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use Intervention\Image\Facades\Image;

class PhotoController extends Controller
{
    /**
     * 問題のある写真（ファイルが存在しないもの）を一覧表示
     */
    public function missing()
    {
        $photos = Photo::all()->filter(function ($photo) {
            return !$photo->fileExists();
        });
        return view('photos.missing', ['missingPhotos' => $photos]);
    }
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        try {
            $user = Auth::user();
            if ($user && in_array($user->role, [3,4,9])) {
                // role=2,3,4,9: 全写真
                $photos = Photo::with('user')
                    ->orderBy('created_at', 'desc')
                    ->paginate(12);
            } else {
                // それ以外: 自分の写真のみ
                $photos = Photo::with('user')
                    ->where('user_id', $user ? $user->id : null)
                    ->orderBy('created_at', 'desc')
                    ->paginate(12);
            }

            // デバッグ用：写真の数をログに出力
            Log::info('Photos found: ' . $photos->count());
            Log::info('APP_URL: ' . config('app.url'));
            Log::info('Storage path: ' . storage_path('app/public'));
            Log::info('Public storage link exists: ' . (is_link(public_path('storage')) ? 'Yes' : 'No'));

            // 存在しないファイルがあるかチェックし、動的にURLを生成
            foreach ($photos as $photo) {
                $filePath = storage_path('app/public/' . $photo->file_path);
                $fileExists = file_exists($filePath);

                Log::info("Photo ID {$photo->id}: Path={$photo->file_path}, Exists={$fileExists}");

                if (!$fileExists) {
                    Log::warning("Missing photo file: {$photo->file_path} (ID: {$photo->id})");
                }

                // 動的にファイルURLを生成
                $photo->dynamic_url = $this->generateFileUrl($photo->file_path);
                Log::info("Generated URL for photo {$photo->id}: {$photo->dynamic_url}");
            }

            return view('photos.index', compact('photos'));
        } catch (\Exception $e) {
            // エラーをログに記録
            Log::error('Error in PhotoController@index: ' . $e->getMessage());
            Log::error('Stack trace: ' . $e->getTraceAsString());

            // 空のコレクションでページを表示
            $photos = new \Illuminate\Pagination\LengthAwarePaginator(
                collect([]), 0, 12, 1, ['path' => request()->url()]
            );

            return view('photos.index', compact('photos'))
                ->with('error', '写真を読み込む際にエラーが発生しました。管理者にお問い合わせください。');
        }
    }
    
    /**
     * ファイルURLを動的に生成
     */
    private function generateFileUrl($filePath)
    {
        // 先頭にpublic/があれば除去
        $urlPath = $filePath;
        if (strpos($urlPath, 'public/') === 0) {
            $urlPath = substr($urlPath, 7);
        }
        $fullPath = storage_path('app/public/' . $urlPath);
        if (file_exists($fullPath)) {
            $baseUrl = rtrim(config('app.url'), '/');
            return $baseUrl . '/storage/' . $urlPath;
        }
        $baseUrl = rtrim(config('app.url'), '/');
        return $baseUrl . '/images/no-image.svg';
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        return view('photos.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'title' => 'nullable|string|max:255',
            'description' => 'nullable|string|max:1000',
            'photo' => 'required|image|mimes:jpeg,png,jpg,gif|max:10240', // 最大10MB
        ]);

        if ($request->hasFile('photo')) {
            $file = $request->file('photo');
            $originalName = $file->getClientOriginalName();
            $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();
            
            // 画像をpublic/storage/photosディレクトリに保存
            $filePath = $file->storeAs('photos', $filename, 'public');
            // 先頭にpublic/があれば除去
            $urlPath = $filePath;
            if (strpos($urlPath, 'public/') === 0) {
                $urlPath = substr($urlPath, 7);
            }
            $fileUrl = asset('storage/' . $urlPath);
            
            // 画像のサイズを取得
            $imageInfo = getimagesize($file->getPathname());
            $width = $imageInfo[0] ?? null;
            $height = $imageInfo[1] ?? null;
            
            // EXIF情報からGPSデータを抽出
            $gpsData = $this->extractGpsFromExif($file->getPathname());
            
            // データベースに保存
            $photoData = [
                'title' => $request->title,
                'description' => $request->description,
                'filename' => $filename,
                'original_name' => $originalName,
                'file_path' => $filePath,
                'file_url' => $fileUrl,
                'mime_type' => $file->getMimeType(),
                'file_size' => $file->getSize(),
                'width' => $width,
                'height' => $height,
                'latitude' => $gpsData['latitude'],
                'longitude' => $gpsData['longitude'],
                'gps_altitude' => $gpsData['altitude'],
                'gps_timestamp' => $gpsData['timestamp'],
                'user_id' => Auth::id(),
            ];
            
            Photo::create($photoData);
            
            return redirect()->route('photos.index')->with('success', '写真が正常にアップロードされました。');
        }
        
        return back()->with('error', '写真のアップロードに失敗しました。');
    }

    /**
     * Display the specified resource.
     */
    public function show(Photo $photo)
    {
        return view('photos.show', compact('photo'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Photo $photo)
    {
        return view('photos.edit', compact('photo'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Photo $photo)
    {
        $request->validate([
            'title' => 'nullable|string|max:255',
            'description' => 'nullable|string|max:1000',
        ]);

        $photo->update($request->only(['title', 'description']));
        
        return redirect()->route('photos.show', $photo)->with('success', '写真情報が更新されました。');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Photo $photo)
    {
        // ストレージからファイルを削除
        if (Storage::disk('public')->exists($photo->file_path)) {
            Storage::disk('public')->delete($photo->file_path);
        }
        
        // データベースから削除
        $photo->delete();
        
        return redirect()->route('photos.index')->with('success', '写真が削除されました。');
    }

    /**
     * 画像ファイルが存在しない写真レコードを一覧表示
     */
    public function showMissingFiles()
    {
        $missingPhotos = collect();
        $photos = Photo::all();
        
        foreach ($photos as $photo) {
            $filePath = storage_path('app/public/' . $photo->file_path);
            if (!file_exists($filePath)) {
                $missingPhotos->push($photo);
            }
        }
        
        return view('photos.missing', compact('missingPhotos'));
    }

    /**
     * 画像ファイルが存在しない写真レコードを一括削除
     */
    public function cleanupMissingFiles()
    {
        $deletedCount = 0;
        $photos = Photo::all();
        
        foreach ($photos as $photo) {
            $filePath = storage_path('app/public/' . $photo->file_path);
            if (!file_exists($filePath)) {
                $photo->delete();
                $deletedCount++;
                Log::info("Deleted missing photo record: {$photo->id} - {$photo->file_path}");
            }
        }
        
        return redirect()->route('photos.index')
            ->with('success', "{$deletedCount}件の画像ファイルが存在しない写真レコードを削除しました。");
    }

    /**
     * 個別の写真レコードを修正または削除
     */
    public function fixPhoto(Request $request, Photo $photo)
    {
        $action = $request->input('action');
        
        if ($action === 'delete') {
            $photo->delete();
            return redirect()->route('photos.missing')
                ->with('success', '写真レコードを削除しました。');
        } elseif ($action === 'update_path') {
            // ファイルパスのみ更新
            $request->validate([
                'new_file_path' => 'required|string',
            ]);
            
            $newFilePath = $request->input('new_file_path');
            $fullPath = storage_path('app/public/' . $newFilePath);
            $urlPath = $newFilePath;
            if (strpos($urlPath, 'public/') === 0) {
                $urlPath = substr($urlPath, 7);
            }
            if (file_exists($fullPath)) {
                $photo->update([
                    'file_path' => $newFilePath,
                    'file_url' => asset('storage/' . $urlPath),
                ]);
                
                return redirect()->route('photos.missing')
                    ->with('success', '写真のファイルパスを更新しました。');
            } else {
                return redirect()->route('photos.missing')
                    ->with('error', '指定されたファイルが存在しません。');
            }
        } elseif ($action === 'update') {
            $request->validate([
                'title' => 'nullable|string|max:255',
                'description' => 'nullable|string|max:1000',
                'new_photo' => 'nullable|image|mimes:jpeg,png,jpg,gif|max:10240',
            ]);
            
            // 新しい画像がアップロードされた場合
            if ($request->hasFile('new_photo')) {
                $file = $request->file('new_photo');
                $filename = time() . '_' . uniqid() . '.' . $file->getClientOriginalExtension();
                $filePath = $file->storeAs('photos', $filename, 'public');
                $urlPath = $filePath;
                if (strpos($urlPath, 'public/') === 0) {
                    $urlPath = substr($urlPath, 7);
                }
                // 画像のサイズを取得
                $imageInfo = getimagesize($file->getPathname());
                $width = $imageInfo[0] ?? null;
                $height = $imageInfo[1] ?? null;
                // EXIF情報からGPSデータを抽出
                $gpsData = $this->extractGpsFromExif($file->getPathname());
                $photo->update([
                    'title' => $request->title,
                    'description' => $request->description,
                    'filename' => $filename,
                    'original_name' => $file->getClientOriginalName(),
                    'file_path' => $filePath,
                    'file_url' => asset('storage/' . $urlPath),
                    'mime_type' => $file->getMimeType(),
                    'file_size' => $file->getSize(),
                    'width' => $width,
                    'height' => $height,
                    'latitude' => $gpsData['latitude'],
                    'longitude' => $gpsData['longitude'],
                    'gps_altitude' => $gpsData['altitude'],
                    'gps_timestamp' => $gpsData['timestamp'],
                ]);
            } else {
                // タイトルと説明のみ更新
                $photo->update($request->only(['title', 'description']));
            }
            
            return redirect()->route('photos.missing')
                ->with('success', '写真レコードを更新しました。');
        }
        
        return redirect()->route('photos.missing')
            ->with('error', '無効なアクションです。');
    }

    /**
     * EXIF情報からGPS情報を抽出
     */
    private function extractGpsFromExif($filePath)
    {
        $gpsData = [
            'latitude' => null,
            'longitude' => null,
            'altitude' => null,
            'timestamp' => null
        ];
        
        // EXIF情報を取得
        $exif = @exif_read_data($filePath);
        
        // デバッグ情報をログに出力
        Log::info('EXIF GPS Debug Info:', [
            'file_path' => $filePath,
            'exif_exists' => !empty($exif),
            'gps_exists' => isset($exif['GPS']),
            'all_exif_keys' => $exif ? array_keys($exif) : [],
            'gps_data' => $exif['GPS'] ?? null
        ]);
        
        if ($exif) {
            // GPS情報が直接EXIFルートにある場合の処理
            if (isset($exif['GPSLatitude']) && isset($exif['GPSLatitudeRef'])) {
                $latitude = $this->gpsToDecimal($exif['GPSLatitude'], $exif['GPSLatitudeRef']);
                $gpsData['latitude'] = $latitude;
                Log::info('Latitude from root EXIF:', ['raw' => $exif['GPSLatitude'], 'ref' => $exif['GPSLatitudeRef'], 'decimal' => $latitude]);
            }
            
            if (isset($exif['GPSLongitude']) && isset($exif['GPSLongitudeRef'])) {
                $longitude = $this->gpsToDecimal($exif['GPSLongitude'], $exif['GPSLongitudeRef']);
                $gpsData['longitude'] = $longitude;
                Log::info('Longitude from root EXIF:', ['raw' => $exif['GPSLongitude'], 'ref' => $exif['GPSLongitudeRef'], 'decimal' => $longitude]);
            }
            
            if (isset($exif['GPSAltitude'])) {
                $altitude = $this->fractionToDecimal($exif['GPSAltitude']);
                $gpsData['altitude'] = round($altitude, 2) . 'm';
                Log::info('Altitude from root EXIF:', ['raw' => $exif['GPSAltitude'], 'decimal' => $altitude]);
            }
            
            if (isset($exif['GPSTimeStamp'])) {
                $time = $exif['GPSTimeStamp'];
                if (is_array($time) && count($time) >= 3) {
                    $hours = $this->fractionToDecimal($time[0]);
                    $minutes = $this->fractionToDecimal($time[1]);
                    $seconds = $this->fractionToDecimal($time[2]);
                    
                    $gpsData['timestamp'] = sprintf('%02d:%02d:%02d UTC', $hours, $minutes, $seconds);
                    Log::info('Timestamp from root EXIF:', ['raw' => $time, 'formatted' => $gpsData['timestamp']]);
                }
            }
            
            // 従来のGPSサブセクションもチェック
            if (isset($exif['GPS'])) {
                $gps = $exif['GPS'];
                Log::info('GPS Sub-section found:', $gps);
                
                // 緯度の取得
                if (isset($gps['GPSLatitude']) && isset($gps['GPSLatitudeRef'])) {
                    $latitude = $this->gpsToDecimal($gps['GPSLatitude'], $gps['GPSLatitudeRef']);
                    $gpsData['latitude'] = $latitude;
                    Log::info('Latitude from GPS section:', ['raw' => $gps['GPSLatitude'], 'ref' => $gps['GPSLatitudeRef'], 'decimal' => $latitude]);
                }
                
                // 経度の取得
                if (isset($gps['GPSLongitude']) && isset($gps['GPSLongitudeRef'])) {
                    $longitude = $this->gpsToDecimal($gps['GPSLongitude'], $gps['GPSLongitudeRef']);
                    $gpsData['longitude'] = $longitude;
                    Log::info('Longitude from GPS section:', ['raw' => $gps['GPSLongitude'], 'ref' => $gps['GPSLongitudeRef'], 'decimal' => $longitude]);
                }
                
                // 高度の取得
                if (isset($gps['GPSAltitude'])) {
                    $altitude = $this->fractionToDecimal($gps['GPSAltitude']);
                    $gpsData['altitude'] = round($altitude, 2) . 'm';
                    Log::info('Altitude from GPS section:', ['raw' => $gps['GPSAltitude'], 'decimal' => $altitude]);
                }
                
                // GPS時刻の取得
                if (isset($gps['GPSTimeStamp'])) {
                    $time = $gps['GPSTimeStamp'];
                    if (is_array($time) && count($time) >= 3) {
                        $hours = $this->fractionToDecimal($time[0]);
                        $minutes = $this->fractionToDecimal($time[1]);
                        $seconds = $this->fractionToDecimal($time[2]);
                        
                        $gpsData['timestamp'] = sprintf('%02d:%02d:%02d UTC', $hours, $minutes, $seconds);
                        Log::info('Timestamp from GPS section:', ['raw' => $time, 'formatted' => $gpsData['timestamp']]);
                    }
                }
            }
        } else {
            Log::warning('No EXIF data found', ['file_path' => $filePath]);
        }
        
        // GPS情報が見つからない場合の詳細ログ
        if (is_null($gpsData['latitude']) || is_null($gpsData['longitude'])) {
            Log::warning('No GPS coordinates found in EXIF', [
                'file_path' => $filePath,
                'has_exif' => !empty($exif),
                'exif_keys' => $exif ? array_keys($exif) : [],
                'gps_related_keys' => $exif ? array_filter(array_keys($exif), function($key) {
                    return strpos(strtolower($key), 'gps') !== false;
                }) : []
            ]);
        }
        
        Log::info('Final GPS Data:', $gpsData);
        
        return $gpsData;
    }
    
    /**
     * GPS座標を10進数に変換（改善版）
     */
    private function gpsToDecimal($coordinate, $hemisphere)
    {
        if (!is_array($coordinate) || count($coordinate) < 3) {
            Log::warning('Invalid GPS coordinate format:', ['coordinate' => $coordinate, 'hemisphere' => $hemisphere]);
            return null;
        }
        
        $degrees = $this->fractionToDecimal($coordinate[0]);
        $minutes = $this->fractionToDecimal($coordinate[1]);
        $seconds = $this->fractionToDecimal($coordinate[2]);
        
        $decimal = $degrees + ($minutes / 60) + ($seconds / 3600);
        
        // 南緯または西経の場合は負の値にする
        if (in_array($hemisphere, ['S', 'W'])) {
            $decimal = -$decimal;
        }
        
        Log::info('GPS coordinate conversion:', [
            'raw_coordinate' => $coordinate,
            'hemisphere' => $hemisphere,
            'degrees' => $degrees,
            'minutes' => $minutes,
            'seconds' => $seconds,
            'decimal' => $decimal
        ]);
        
        return $decimal;
    }
    
    /**
     * 分数文字列を10進数に変換（改善版）
     */
    private function fractionToDecimal($fraction)
    {
        if (is_numeric($fraction)) {
            return (float)$fraction;
        }
        
        if (is_string($fraction) && strpos($fraction, '/') !== false) {
            $parts = explode('/', $fraction);
            if (count($parts) == 2 && is_numeric($parts[0]) && is_numeric($parts[1]) && $parts[1] != 0) {
                return (float)$parts[0] / (float)$parts[1];
            }
        }
        
        // 配列の場合（一部のEXIF実装）
        if (is_array($fraction) && count($fraction) >= 2) {
            $numerator = (float)$fraction[0];
            $denominator = (float)$fraction[1];
            if ($denominator != 0) {
                return $numerator / $denominator;
            }
        }
        
        return (float)$fraction;
    }
}
