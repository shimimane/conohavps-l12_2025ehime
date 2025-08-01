<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Photo extends Model
{
    protected $fillable = [
        'title',
        'description',
        'filename',
        'original_name',
        'file_path',
        'file_url',
        'mime_type',
        'file_size',
        'width',
        'height',
        'latitude',
        'longitude',
        'gps_altitude',
        'gps_timestamp',
        'location_name',
        'user_id',
    ];

    protected $casts = [
        'file_size' => 'integer',
        'width' => 'integer',
        'height' => 'integer',
        'latitude' => 'decimal:8',
        'longitude' => 'decimal:8',
    ];

    /**
     * 写真をアップロードしたユーザー
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * ファイルサイズを人間が読みやすい形式で取得
     */
    public function getFormattedFileSizeAttribute(): string
    {
        $bytes = $this->file_size;
        $units = ['B', 'KB', 'MB', 'GB'];
        
        for ($i = 0; $bytes > 1024 && $i < count($units) - 1; $i++) {
            $bytes /= 1024;
        }
        
        return round($bytes, 2) . ' ' . $units[$i];
    }

    /**
     * 動的に画像URLを取得
     */
    public function getImageUrlAttribute(): string
    {
        $filePath = $this->file_path;
        // 先頭にpublic/があれば除去
        if (strpos($filePath, 'public/') === 0) {
            $filePath = substr($filePath, 7);
        }
        $fullPath = storage_path('app/public/' . $filePath);
        $baseUrl = rtrim(config('app.url'), '/');
        if (file_exists($fullPath)) {
            // /storage/～ で返す
            return $baseUrl . '/storage/' . $filePath;
        }
        // ファイルが存在しない場合はno-imageを返す
        return $baseUrl . '/images/no-image.svg';
    }

    /**
     * ファイルが存在するかチェック
     */
    public function fileExists(): bool
    {
        $fullPath = storage_path('app/public/' . $this->file_path);
        return file_exists($fullPath);
    }

    /**
     * GPS情報があるかチェック
     */
    public function hasGpsData(): bool
    {
        return !is_null($this->latitude) && !is_null($this->longitude);
    }

    /**
     * Google Mapsリンクを生成
     */
    public function getGoogleMapsUrlAttribute(): string
    {
        if ($this->hasGpsData()) {
            return "https://www.google.com/maps?q={$this->latitude},{$this->longitude}";
        }
        return '';
    }

    /**
     * GPS座標をDMS形式（度分秒）で取得
     */
    public function getFormattedGpsAttribute(): array
    {
        if (!$this->hasGpsData()) {
            return ['latitude' => '', 'longitude' => ''];
        }

        return [
            'latitude' => $this->decimalToDms($this->latitude, 'latitude'),
            'longitude' => $this->decimalToDms($this->longitude, 'longitude'),
        ];
    }

    /**
     * 10進数座標をDMS形式に変換
     */
    private function decimalToDms($decimal, $type): string
    {
        $degrees = floor(abs($decimal));
        $minutes = floor((abs($decimal) - $degrees) * 60);
        $seconds = round(((abs($decimal) - $degrees) * 60 - $minutes) * 60, 2);
        
        $direction = '';
        if ($type === 'latitude') {
            $direction = $decimal >= 0 ? 'N' : 'S';
        } else {
            $direction = $decimal >= 0 ? 'E' : 'W';
        }
        
        return "{$degrees}°{$minutes}'{$seconds}\"{$direction}";
    }
}
