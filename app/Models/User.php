<?php

namespace App\Models;

use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Sanctum\HasApiTokens;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable;

    protected $table = 'users';
    protected $primaryKey = 'user_id';
    public $incrementing = true;
    protected $keyType = 'int';

    protected $fillable = [
        'nik',
        'nama_lengkap',
        'email',
        'password',
        'nomor_hp',
        'alamat',
        'tanggal_lahir',
        'foto_profil',
        'role',
        'jenis_kelamin',
        'status_aktif',
        'keluarga_id',
        'puskesmas_id',
        'email_verified_at',
        'remember_token',
    ];

    protected $hidden = [
        'password',
        'remember_token',
    ];

    protected $casts = [
        'status_aktif' => 'boolean',
        'email_verified_at' => 'datetime',
    ];
}
