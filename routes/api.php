<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Api\{
    AlatAntropometriController,
    AnakController,
    AssessmentBalitaController,
    CacheController,
    CadanganImunisasiController,
    DataKeluargaController,
    DesaController,
    FailedJobController,
    FaktorRisikoController,
    ImunisasiController,
    IndikatorGiziController,
    IntervensiTrackingController,
    JobController,
    KaderController,
    KlasifikasiMlController,
    MediaKampanyeController,
    PasswordResetTokenController,
    PenggunaController,
    PetugasController,
    PetugasPuskesmasController,
    PosyanduController,
    // PosyAnduController,
    PosyandualatAntropometriController,
    ProyeksiController,
    PuskesmasController,
    RekonendasiGiziController,
    RiwayatMenuController,
    RujukanMedisController,
    SanitasiLingkunganController,
    SessionController,
    SurveyHarianOrangtuaController,
    UserController,
    ValidasiDataController
};

// Authentication routes (gunakan Laravel Sanctum)
Route::post('login', [UserController::class, 'login']);
Route::post('register', [UserController::class, 'register']);

// Protected routes
Route::middleware('auth:sanctum')->group(function () {
    Route::post('logout', [UserController::class, 'logout']);
    
    // Alat Antropometri
    Route::apiResource('alat-antropometri', AlatAntropometriController::class);
    
    // Anak
    Route::apiResource('anak', AnakController::class);
    Route::get('anak/{id}/history', [AnakController::class, 'history']);
    
    // Assessment Balita
    Route::apiResource('assessment-balita', AssessmentBalitaController::class);
    Route::get('assessment-balita/anak/{anakId}', [AssessmentBalitaController::class, 'byAnak']);
    
    // Cache (admin only)
    Route::middleware('role:admin')->group(function () {
        Route::get('cache', [CacheController::class, 'index']);
        Route::delete('cache/clear', [CacheController::class, 'clear']);
    });
    
    // Cadangan Imunisasi
    Route::apiResource('cadangan-imunisasi', CadanganImunisasiController::class);
    
    // Data Keluarga
    Route::apiResource('data-keluarga', DataKeluargaController::class);
    Route::get('data-keluarga/{id}/members', [DataKeluargaController::class, 'members']);
    
    // Desa
    Route::apiResource('desa', DesaController::class);
    Route::get('desa/{id}/posyandu', [DesaController::class, 'posyandu']);
    
    // Failed Jobs (admin only)
    Route::middleware('role:admin')->group(function () {
        Route::apiResource('failed-jobs', FailedJobController::class)->only(['index', 'show', 'destroy']);
        Route::post('failed-jobs/{id}/retry', [FailedJobController::class, 'retry']);
    });
    
    // Faktor Risiko
    Route::apiResource('faktor-risiko', FaktorRisikoController::class);
    Route::get('faktor-risiko/anak/{anakId}', [FaktorRisikoController::class, 'byAnak']);
    
    // Imunisasi
    Route::apiResource('imunisasi', ImunisasiController::class);
    Route::get('imunisasi/anak/{anakId}', [ImunisasiController::class, 'byAnak']);
    Route::get('imunisasi/jadwal/{anakId}', [ImunisasiController::class, 'schedule']);
    
    // Indikator Gizi
    Route::apiResource('indikator-gizi', IndikatorGiziController::class);
    Route::get('indikator-gizi/anak/{anakId}/latest', [IndikatorGiziController::class, 'latestByAnak']);
    
    // Intervensi Tracking
    Route::apiResource('intervensi-tracking', IntervensiTrackingController::class);
    Route::get('intervensi-tracking/anak/{anakId}', [IntervensiTrackingController::class, 'byAnak']);
    
    // Jobs (admin only)
    Route::middleware('role:admin')->apiResource('jobs', JobController::class)->only(['index', 'show', 'destroy']);
    
    // Kader
    Route::apiResource('kader', KaderController::class);
    Route::get('kader/posyandu/{posyanduId}', [KaderController::class, 'byPosyandu']);
    
    // Klasifikasi ML
    Route::apiResource('klasifikasi-ml', KlasifikasiMlController::class);
    Route::post('klasifikasi-ml/predict', [KlasifikasiMlController::class, 'predict']);
    
    // Media Kampanye
    Route::apiResource('media-kampanye', MediaKampanyeController::class);
    Route::get('media-kampanye/active', [MediaKampanyeController::class, 'active']);
    
    // Migrations (admin only)
    Route::middleware('role:admin')->get('migrations', function () {
        return response()->json(['message' => 'Migration info']);
    });
    
    // Password Reset Tokens (handled by Laravel default)
    Route::post('password/email', [PasswordResetTokenController::class, 'sendResetLink']);
    Route::post('password/reset', [PasswordResetTokenController::class, 'reset']);
    
    // Pengguna (Users Management)
    Route::apiResource('pengguna', PenggunaController::class);
    Route::post('pengguna/{id}/change-password', [PenggunaController::class, 'changePassword']);
    
    // Petugas
    Route::apiResource('petugas', PetugasController::class);
    
    // Petugas Puskesmas
    Route::apiResource('petugas-puskesmas', PetugasPuskesmasController::class);
    Route::get('petugas-puskesmas/puskesmas/{puskesmasId}', [PetugasPuskesmasController::class, 'byPuskesmas']);
    
    // Posyandu
    Route::apiResource('posyandu', PosyanduController::class);
    Route::get('posyandu/{id}/kader', [PosyanduController::class, 'kader']);
    Route::get('posyandu/{id}/anak', [PosyanduController::class, 'anak']);
    Route::get('posyandu/{id}/jadwal', [PosyanduController::class, 'schedule']);
    
    // Posyandu Alat Antropometri (junction table)
    Route::apiResource('posyandu-alat', PosyandualatAntropometriController::class);
    
    // Proyeksi
    Route::apiResource('proyeksi', ProyeksiController::class);
    Route::get('proyeksi/generate/{anakId}', [ProyeksiController::class, 'generate']);
    
    // Puskesmas
    Route::apiResource('puskesmas', PuskesmasController::class);
    Route::get('puskesmas/{id}/petugas', [PuskesmasController::class, 'petugas']);
    Route::get('puskesmas/{id}/statistics', [PuskesmasController::class, 'statistics']);
    
    // Rekomendasi Gizi
    Route::apiResource('rekomendasi-gizi', RekonendasiGiziController::class);
    Route::get('rekomendasi-gizi/anak/{anakId}', [RekonendasiGiziController::class, 'byAnak']);
    
    // Riwayat Menu
    Route::apiResource('riwayat-menu', RiwayatMenuController::class);
    Route::get('riwayat-menu/anak/{anakId}', [RiwayatMenuController::class, 'byAnak']);
    
    // Rujukan Medis
    Route::apiResource('rujukan-medis', RujukanMedisController::class);
    Route::get('rujukan-medis/anak/{anakId}', [RujukanMedisController::class, 'byAnak']);
    Route::patch('rujukan-medis/{id}/status', [RujukanMedisController::class, 'updateStatus']);
    
    // Sanitasi Lingkungan
    Route::apiResource('sanitasi-lingkungan', SanitasiLingkunganController::class);
    Route::get('sanitasi-lingkungan/keluarga/{keluargaId}', [SanitasiLingkunganController::class, 'byKeluarga']);
    
    // Sessions (admin monitoring)
    Route::middleware('role:admin')->apiResource('sessions', SessionController::class)->only(['index', 'show', 'destroy']);
    
    // Survey Harian Orangtua
    Route::apiResource('survey-harian-orangtua', SurveyHarianOrangtuaController::class);
    Route::get('survey-harian-orangtua/anak/{anakId}', [SurveyHarianOrangtuaController::class, 'byAnak']);
    Route::get('survey-harian-orangtua/range', [SurveyHarianOrangtuaController::class, 'byDateRange']);
    
    // Users
    Route::apiResource('users', UserController::class);
    Route::get('users/me', [UserController::class, 'me']);
    
    // Validasi Data
    Route::apiResource('validasi-data', ValidasiDataController::class);
    Route::post('validasi-data/{id}/approve', [ValidasiDataController::class, 'approve']);
    Route::post('validasi-data/{id}/reject', [ValidasiDataController::class, 'reject']);
    
    // Dashboard & Statistics
    Route::get('dashboard/stats', function () {
        return response()->json([
            'total_anak' => \App\Models\Anak::count(),
            'total_posyandu' => \App\Models\Posyandu::count(),
            'total_kader' => \App\Models\Kader::count(),
            'anak_stunting' => \App\Models\IndikatorGizi::where('status_stunting', true)->count(),
        ]);
    });
    
    // Laporan
    Route::prefix('laporan')->group(function () {
        Route::get('bulanan', [AssessmentBalitaController::class, 'monthlyReport']);
        Route::get('tahunan', [AssessmentBalitaController::class, 'yearlyReport']);
        Route::get('stunting', [IndikatorGiziController::class, 'stuntingReport']);
        Route::get('imunisasi', [ImunisasiController::class, 'coverageReport']);
    });
});

// Public routes (jika ada)
Route::get('info', function () {
    return response()->json([
        'app' => config('app.name'),
        'version' => '1.0.0',
        'status' => 'running'
    ]);
});