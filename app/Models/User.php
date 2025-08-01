<?php

namespace App\Models;

// use Illuminate\Contracts\Auth\MustVerifyEmail;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;

class User extends Authenticatable
{

    public const ROLE_GUEST = 0;
    public const ROLE_MEMBER = 1;
    public const ROLE_ADMINMEMBER = 2;
    public const ROLE_OWNER = 3;
    public const ROLE_SYSTEM = 9;
    public const ROLES = [
        self::ROLE_GUEST => 'ゲスト',
        self::ROLE_MEMBER => '会員',
        self::ROLE_ADMINMEMBER => '管理者',
        self::ROLE_OWNER => 'オーナー',
        self::ROLE_SYSTEM => 'システム管理者',
    ];
    /** @use HasFactory<\Database\Factories\UserFactory> */
    use HasFactory, Notifiable;

    /**
     * The attributes that are mass assignable.
     *
     * @var list<string>
     */
    protected $fillable = [
        'name',
        'email',
        'password',
        'role', // 追加
    ];

    /**
     * The attributes that should be hidden for serialization.
     *
     * @var list<string>
     */
    protected $hidden = [
        'password',
        'remember_token',
    ];

    /**
     * Get the attributes that should be cast.
     *
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'password' => 'hashed',
            'role' => 'integer', // 追加
        ];
    }
}
