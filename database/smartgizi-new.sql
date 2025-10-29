--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2025-08-24 19:32:40

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 921 (class 1247 OID 50499)
-- Name: jenis_kelamin_type; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.jenis_kelamin_type AS ENUM (
    'L',
    'P'
);


ALTER TYPE public.jenis_kelamin_type OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 232 (class 1259 OID 350515)
-- Name: alat_antropometri; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.alat_antropometri (
    alat_id bigint NOT NULL,
    nama_alat character varying(255) NOT NULL,
    deskripsi text,
    satuan character varying(255),
    is_active boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.alat_antropometri OWNER TO postgres;

--
-- TOC entry 5374 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN alat_antropometri.nama_alat; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alat_antropometri.nama_alat IS 'Nama alat antropometri';


--
-- TOC entry 5375 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN alat_antropometri.deskripsi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alat_antropometri.deskripsi IS 'Deskripsi alat';


--
-- TOC entry 5376 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN alat_antropometri.satuan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alat_antropometri.satuan IS 'Satuan pengukuran';


--
-- TOC entry 5377 (class 0 OID 0)
-- Dependencies: 232
-- Name: COLUMN alat_antropometri.is_active; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.alat_antropometri.is_active IS 'Status aktif alat';


--
-- TOC entry 231 (class 1259 OID 350514)
-- Name: alat_antropometri_alat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.alat_antropometri_alat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.alat_antropometri_alat_id_seq OWNER TO postgres;

--
-- TOC entry 5378 (class 0 OID 0)
-- Dependencies: 231
-- Name: alat_antropometri_alat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.alat_antropometri_alat_id_seq OWNED BY public.alat_antropometri.alat_id;


--
-- TOC entry 245 (class 1259 OID 350610)
-- Name: anak; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.anak (
    anak_id bigint NOT NULL,
    keluarga_id bigint,
    nama_lengkap character varying(255),
    jenis_kelamin character varying(255),
    tanggal_lahir date,
    tempat_lahir character varying(255),
    nik character varying(255),
    berat_lahir double precision,
    panjang_lahir double precision,
    lingkar_kepala_lahir double precision,
    golongan_darah character varying(255),
    alamat text,
    status_aktif boolean,
    foto character varying(255),
    imd_status boolean DEFAULT false,
    status_kia boolean DEFAULT false,
    status_kia_bayi_kecil boolean DEFAULT false,
    taburia boolean DEFAULT false,
    riwayat_penyakit_menular text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.anak OWNER TO postgres;

--
-- TOC entry 5379 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN anak.imd_status; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.anak.imd_status IS 'IMD - Inisiasi Menyusu Dini: ya/tidak';


--
-- TOC entry 5380 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN anak.status_kia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.anak.status_kia IS 'Punya KIA: ya/tidak';


--
-- TOC entry 5381 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN anak.status_kia_bayi_kecil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.anak.status_kia_bayi_kecil IS 'Punya KIA Bayi Kecil: ya/tidak';


--
-- TOC entry 5382 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN anak.taburia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.anak.taburia IS 'Dapat Taburia: ya/tidak';


--
-- TOC entry 5383 (class 0 OID 0)
-- Dependencies: 245
-- Name: COLUMN anak.riwayat_penyakit_menular; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.anak.riwayat_penyakit_menular IS 'Riwayat penyakit menular balita';


--
-- TOC entry 244 (class 1259 OID 350609)
-- Name: anak_anak_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.anak_anak_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.anak_anak_id_seq OWNER TO postgres;

--
-- TOC entry 5384 (class 0 OID 0)
-- Dependencies: 244
-- Name: anak_anak_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.anak_anak_id_seq OWNED BY public.anak.anak_id;


--
-- TOC entry 262 (class 1259 OID 350800)
-- Name: assessment_balita; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.assessment_balita (
    assessment_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    pengukuran_id bigint NOT NULL,
    petugas_id bigint NOT NULL,
    tanggal_assessment date NOT NULL,
    riwayat_bb_turun boolean DEFAULT false,
    masalah_gizi_akut boolean DEFAULT false,
    gangguan_pertumbuhan boolean DEFAULT false,
    riwayat_sakit boolean DEFAULT false,
    asi_eksklusif boolean DEFAULT false,
    mp_asi_tepat_waktu boolean DEFAULT false,
    akses_air_bersih boolean DEFAULT false,
    sanitasi_layak boolean DEFAULT false,
    pola_asuh_baik boolean DEFAULT false,
    komunikasi_keluarga boolean DEFAULT false,
    screen_time_berlebih boolean DEFAULT false,
    frekuensi_jajan boolean DEFAULT false,
    skor_spesifik integer,
    skor_sensitif integer,
    kategori_risiko character varying(255) NOT NULL,
    rekomendasi_utama text,
    catatan text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.assessment_balita OWNER TO postgres;

--
-- TOC entry 5385 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.riwayat_bb_turun; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.riwayat_bb_turun IS 'Riwayat berat badan turun';


--
-- TOC entry 5386 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.masalah_gizi_akut; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.masalah_gizi_akut IS 'Masalah gizi akut';


--
-- TOC entry 5387 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.gangguan_pertumbuhan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.gangguan_pertumbuhan IS 'Gangguan pertumbuhan';


--
-- TOC entry 5388 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.riwayat_sakit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.riwayat_sakit IS 'Riwayat sakit';


--
-- TOC entry 5389 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.asi_eksklusif; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.asi_eksklusif IS 'ASI eksklusif';


--
-- TOC entry 5390 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.mp_asi_tepat_waktu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.mp_asi_tepat_waktu IS 'MP-ASI tepat waktu';


--
-- TOC entry 5391 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.akses_air_bersih; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.akses_air_bersih IS 'Akses air bersih';


--
-- TOC entry 5392 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.sanitasi_layak; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.sanitasi_layak IS 'Sanitasi layak';


--
-- TOC entry 5393 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.pola_asuh_baik; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.pola_asuh_baik IS 'Pola asuh baik';


--
-- TOC entry 5394 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.komunikasi_keluarga; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.komunikasi_keluarga IS 'Komunikasi keluarga';


--
-- TOC entry 5395 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.screen_time_berlebih; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.screen_time_berlebih IS 'Screen time berlebih';


--
-- TOC entry 5396 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.frekuensi_jajan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.frekuensi_jajan IS 'Frekuensi jajan';


--
-- TOC entry 5397 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.skor_spesifik; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.skor_spesifik IS 'Skor faktor spesifik';


--
-- TOC entry 5398 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.skor_sensitif; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.skor_sensitif IS 'Skor faktor sensitif';


--
-- TOC entry 5399 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.kategori_risiko; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.kategori_risiko IS 'Kategori risiko: rendah/sedang/tinggi';


--
-- TOC entry 5400 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.rekomendasi_utama; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.rekomendasi_utama IS 'Rekomendasi utama';


--
-- TOC entry 5401 (class 0 OID 0)
-- Dependencies: 262
-- Name: COLUMN assessment_balita.catatan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.assessment_balita.catatan IS 'Catatan tambahan';


--
-- TOC entry 261 (class 1259 OID 350799)
-- Name: assessment_balita_assessment_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.assessment_balita_assessment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.assessment_balita_assessment_id_seq OWNER TO postgres;

--
-- TOC entry 5402 (class 0 OID 0)
-- Dependencies: 261
-- Name: assessment_balita_assessment_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.assessment_balita_assessment_id_seq OWNED BY public.assessment_balita.assessment_id;


--
-- TOC entry 227 (class 1259 OID 350491)
-- Name: cache; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache (
    key character varying(255) NOT NULL,
    value text NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache OWNER TO postgres;

--
-- TOC entry 228 (class 1259 OID 350498)
-- Name: cache_locks; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cache_locks (
    key character varying(255) NOT NULL,
    owner character varying(255) NOT NULL,
    expiration integer NOT NULL
);


ALTER TABLE public.cache_locks OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 350696)
-- Name: catatan_imunisasi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.catatan_imunisasi (
    catatan_imunisasi_id bigint NOT NULL,
    anak_id bigint,
    imunisasi_id bigint,
    tanggal_pemberian date,
    petugas_id bigint,
    lokasi_pemberian character varying(255),
    nomor_batch character varying(255),
    sertifikat_file character varying(255),
    catatan text,
    verification_code character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.catatan_imunisasi OWNER TO postgres;

--
-- TOC entry 251 (class 1259 OID 350695)
-- Name: catatan_imunisasi_catatan_imunisasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.catatan_imunisasi_catatan_imunisasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.catatan_imunisasi_catatan_imunisasi_id_seq OWNER TO postgres;

--
-- TOC entry 5403 (class 0 OID 0)
-- Dependencies: 251
-- Name: catatan_imunisasi_catatan_imunisasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.catatan_imunisasi_catatan_imunisasi_id_seq OWNED BY public.catatan_imunisasi.catatan_imunisasi_id;


--
-- TOC entry 234 (class 1259 OID 350527)
-- Name: data_keluarga; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.data_keluarga (
    keluarga_id bigint NOT NULL,
    nama_ayah character varying(255),
    tanggal_lahir_ayah date,
    pendidikan_ayah character varying(255),
    pekerjaan_ayah character varying(255),
    nama_ibu character varying(255),
    tanggal_lahir_ibu date,
    pendidikan_ibu character varying(255),
    pekerjaan_ibu character varying(255),
    alamat text,
    kb character varying(255),
    tahapan_ks character varying(255),
    ekonomi character varying(255),
    no_kk character varying(255),
    agama_ayah character varying(255),
    agama_ibu character varying(255),
    posyandu_id bigint,
    puskesmas_id bigint,
    desa_id bigint,
    rt character varying(10),
    rw character varying(10),
    pendapatan_per_bulan numeric(15,2),
    tinggi_badan_ibu double precision,
    ibu_kek boolean DEFAULT false,
    latitude double precision,
    longitude double precision,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.data_keluarga OWNER TO postgres;

--
-- TOC entry 5404 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.rt; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.rt IS 'RT tempat tinggal';


--
-- TOC entry 5405 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.rw; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.rw IS 'RW tempat tinggal';


--
-- TOC entry 5406 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.pendapatan_per_bulan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.pendapatan_per_bulan IS 'Pendapatan keluarga per bulan';


--
-- TOC entry 5407 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.tinggi_badan_ibu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.tinggi_badan_ibu IS 'Tinggi badan ibu (parameter ML)';


--
-- TOC entry 5408 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.ibu_kek; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.ibu_kek IS 'Status KEK ibu (Kurang Energi Kronis)';


--
-- TOC entry 5409 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.latitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.latitude IS 'Koordinat GPS latitude';


--
-- TOC entry 5410 (class 0 OID 0)
-- Dependencies: 234
-- Name: COLUMN data_keluarga.longitude; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.data_keluarga.longitude IS 'Koordinat GPS longitude';


--
-- TOC entry 233 (class 1259 OID 350526)
-- Name: data_keluarga_keluarga_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.data_keluarga_keluarga_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.data_keluarga_keluarga_id_seq OWNER TO postgres;

--
-- TOC entry 5411 (class 0 OID 0)
-- Dependencies: 233
-- Name: data_keluarga_keluarga_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.data_keluarga_keluarga_id_seq OWNED BY public.data_keluarga.keluarga_id;


--
-- TOC entry 230 (class 1259 OID 350506)
-- Name: desa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.desa (
    desa_id bigint NOT NULL,
    nama_desa character varying(255),
    puskesmas_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.desa OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 350505)
-- Name: desa_desa_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.desa_desa_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.desa_desa_id_seq OWNER TO postgres;

--
-- TOC entry 5412 (class 0 OID 0)
-- Dependencies: 229
-- Name: desa_desa_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.desa_desa_id_seq OWNED BY public.desa.desa_id;


--
-- TOC entry 282 (class 1259 OID 351003)
-- Name: failed_jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.failed_jobs (
    id bigint NOT NULL,
    uuid character varying(255) NOT NULL,
    connection text NOT NULL,
    queue text NOT NULL,
    payload text NOT NULL,
    exception text NOT NULL,
    failed_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.failed_jobs OWNER TO postgres;

--
-- TOC entry 281 (class 1259 OID 351002)
-- Name: failed_jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.failed_jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.failed_jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5413 (class 0 OID 0)
-- Dependencies: 281
-- Name: failed_jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.failed_jobs_id_seq OWNED BY public.failed_jobs.id;


--
-- TOC entry 264 (class 1259 OID 350824)
-- Name: faktor_risiko; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.faktor_risiko (
    faktor_id bigint NOT NULL,
    nama_faktor character varying(255) NOT NULL,
    kategori character varying(255) NOT NULL,
    deskripsi text,
    bobot_skor numeric(4,2) DEFAULT '1'::numeric,
    aktif boolean DEFAULT true,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.faktor_risiko OWNER TO postgres;

--
-- TOC entry 5414 (class 0 OID 0)
-- Dependencies: 264
-- Name: COLUMN faktor_risiko.nama_faktor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.faktor_risiko.nama_faktor IS 'Nama faktor risiko';


--
-- TOC entry 5415 (class 0 OID 0)
-- Dependencies: 264
-- Name: COLUMN faktor_risiko.kategori; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.faktor_risiko.kategori IS 'Kategori faktor: spesifik/sensitif';


--
-- TOC entry 5416 (class 0 OID 0)
-- Dependencies: 264
-- Name: COLUMN faktor_risiko.deskripsi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.faktor_risiko.deskripsi IS 'Deskripsi faktor risiko';


--
-- TOC entry 5417 (class 0 OID 0)
-- Dependencies: 264
-- Name: COLUMN faktor_risiko.bobot_skor; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.faktor_risiko.bobot_skor IS 'Bobot skor untuk perhitungan';


--
-- TOC entry 5418 (class 0 OID 0)
-- Dependencies: 264
-- Name: COLUMN faktor_risiko.aktif; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.faktor_risiko.aktif IS 'Status aktif faktor';


--
-- TOC entry 263 (class 1259 OID 350823)
-- Name: faktor_risiko_faktor_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.faktor_risiko_faktor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.faktor_risiko_faktor_id_seq OWNER TO postgres;

--
-- TOC entry 5419 (class 0 OID 0)
-- Dependencies: 263
-- Name: faktor_risiko_faktor_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.faktor_risiko_faktor_id_seq OWNED BY public.faktor_risiko.faktor_id;


--
-- TOC entry 250 (class 1259 OID 350685)
-- Name: imunisasi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.imunisasi (
    imunisasi_id bigint NOT NULL,
    nama_imunisasi character varying(255),
    deskripsi text,
    usia_rekomendasi integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.imunisasi OWNER TO postgres;

--
-- TOC entry 249 (class 1259 OID 350684)
-- Name: imunisasi_imunisasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.imunisasi_imunisasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.imunisasi_imunisasi_id_seq OWNER TO postgres;

--
-- TOC entry 5420 (class 0 OID 0)
-- Dependencies: 249
-- Name: imunisasi_imunisasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.imunisasi_imunisasi_id_seq OWNED BY public.imunisasi.imunisasi_id;


--
-- TOC entry 274 (class 1259 OID 350920)
-- Name: indikator_gizi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.indikator_gizi (
    indikator_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    tanggal_pencatatan date NOT NULL,
    ketersediaan_makanan_hewani boolean DEFAULT false,
    frekuensi_protein_per_minggu integer DEFAULT 0,
    frekuensi_karbohidrat_per_hari integer DEFAULT 0,
    praktik_diet_seimbang boolean DEFAULT false,
    suplementasi_vitamin_a boolean DEFAULT false,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.indikator_gizi OWNER TO postgres;

--
-- TOC entry 5421 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.tanggal_pencatatan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.tanggal_pencatatan IS 'Tanggal pencatatan indikator gizi';


--
-- TOC entry 5422 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.ketersediaan_makanan_hewani; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.ketersediaan_makanan_hewani IS 'Ketersediaan sumber makanan hewani';


--
-- TOC entry 5423 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.frekuensi_protein_per_minggu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.frekuensi_protein_per_minggu IS 'Frekuensi konsumsi protein per minggu';


--
-- TOC entry 5424 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.frekuensi_karbohidrat_per_hari; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.frekuensi_karbohidrat_per_hari IS 'Frekuensi konsumsi karbohidrat per hari';


--
-- TOC entry 5425 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.praktik_diet_seimbang; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.praktik_diet_seimbang IS 'Praktik diet seimbang';


--
-- TOC entry 5426 (class 0 OID 0)
-- Dependencies: 274
-- Name: COLUMN indikator_gizi.suplementasi_vitamin_a; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.indikator_gizi.suplementasi_vitamin_a IS 'Mendapat suplementasi vitamin A';


--
-- TOC entry 273 (class 1259 OID 350919)
-- Name: indikator_gizi_indikator_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.indikator_gizi_indikator_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.indikator_gizi_indikator_id_seq OWNER TO postgres;

--
-- TOC entry 5427 (class 0 OID 0)
-- Dependencies: 273
-- Name: indikator_gizi_indikator_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.indikator_gizi_indikator_id_seq OWNED BY public.indikator_gizi.indikator_id;


--
-- TOC entry 266 (class 1259 OID 350838)
-- Name: intervensi_tracking; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.intervensi_tracking (
    intervensi_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    assessment_id bigint NOT NULL,
    petugas_id bigint NOT NULL,
    tanggal_intervensi date NOT NULL,
    jenis_intervensi character varying(255) NOT NULL,
    kategori_intervensi character varying(255) NOT NULL,
    pemberian_pmt boolean DEFAULT false,
    jenis_pmt character varying(255),
    rujukan_puskesmas boolean DEFAULT false,
    konseling_gizi boolean DEFAULT false,
    edukasi_mpasi boolean DEFAULT false,
    edukasi_pola_asuh boolean DEFAULT false,
    bantuan_ekonomi boolean DEFAULT false,
    perbaikan_sanitasi boolean DEFAULT false,
    akses_air_bersih boolean DEFAULT false,
    konseling_keluarga boolean DEFAULT false,
    target_outcome text,
    status_intervensi character varying(255) NOT NULL,
    tanggal_mulai date,
    tanggal_selesai date,
    outcome_hasil text,
    efektivitas character varying(255),
    jadwal_followup date,
    catatan_followup text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.intervensi_tracking OWNER TO postgres;

--
-- TOC entry 5428 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.jenis_intervensi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.jenis_intervensi IS 'Jenis intervensi yang diberikan';


--
-- TOC entry 5429 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.kategori_intervensi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.kategori_intervensi IS 'Kategori intervensi';


--
-- TOC entry 5430 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.pemberian_pmt; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.pemberian_pmt IS 'Pemberian PMT';


--
-- TOC entry 5431 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.jenis_pmt; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.jenis_pmt IS 'Jenis PMT yang diberikan';


--
-- TOC entry 5432 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.rujukan_puskesmas; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.rujukan_puskesmas IS 'Rujukan ke Puskesmas';


--
-- TOC entry 5433 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.konseling_gizi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.konseling_gizi IS 'Konseling gizi';


--
-- TOC entry 5434 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.edukasi_mpasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.edukasi_mpasi IS 'Edukasi MP-ASI';


--
-- TOC entry 5435 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.edukasi_pola_asuh; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.edukasi_pola_asuh IS 'Edukasi pola asuh';


--
-- TOC entry 5436 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.bantuan_ekonomi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.bantuan_ekonomi IS 'Bantuan ekonomi';


--
-- TOC entry 5437 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.perbaikan_sanitasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.perbaikan_sanitasi IS 'Perbaikan sanitasi';


--
-- TOC entry 5438 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.akses_air_bersih; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.akses_air_bersih IS 'Akses air bersih';


--
-- TOC entry 5439 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.konseling_keluarga; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.konseling_keluarga IS 'Konseling keluarga';


--
-- TOC entry 5440 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.target_outcome; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.target_outcome IS 'Target outcome intervensi';


--
-- TOC entry 5441 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.status_intervensi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.status_intervensi IS 'Status: ongoing/completed/stopped';


--
-- TOC entry 5442 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.tanggal_mulai; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.tanggal_mulai IS 'Tanggal mulai intervensi';


--
-- TOC entry 5443 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.tanggal_selesai; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.tanggal_selesai IS 'Tanggal selesai intervensi';


--
-- TOC entry 5444 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.outcome_hasil; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.outcome_hasil IS 'Hasil outcome intervensi';


--
-- TOC entry 5445 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.efektivitas; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.efektivitas IS 'Efektivitas intervensi';


--
-- TOC entry 5446 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.jadwal_followup; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.jadwal_followup IS 'Jadwal follow-up';


--
-- TOC entry 5447 (class 0 OID 0)
-- Dependencies: 266
-- Name: COLUMN intervensi_tracking.catatan_followup; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.intervensi_tracking.catatan_followup IS 'Catatan follow-up';


--
-- TOC entry 265 (class 1259 OID 350837)
-- Name: intervensi_tracking_intervensi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.intervensi_tracking_intervensi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.intervensi_tracking_intervensi_id_seq OWNER TO postgres;

--
-- TOC entry 5448 (class 0 OID 0)
-- Dependencies: 265
-- Name: intervensi_tracking_intervensi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.intervensi_tracking_intervensi_id_seq OWNED BY public.intervensi_tracking.intervensi_id;


--
-- TOC entry 280 (class 1259 OID 350993)
-- Name: jobs; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.jobs (
    id bigint NOT NULL,
    queue character varying(255) NOT NULL,
    payload text NOT NULL,
    attempts smallint NOT NULL,
    reserved_at integer,
    available_at integer NOT NULL,
    created_at integer NOT NULL
);


ALTER TABLE public.jobs OWNER TO postgres;

--
-- TOC entry 279 (class 1259 OID 350992)
-- Name: jobs_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.jobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.jobs_id_seq OWNER TO postgres;

--
-- TOC entry 5449 (class 0 OID 0)
-- Dependencies: 279
-- Name: jobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.jobs_id_seq OWNED BY public.jobs.id;


--
-- TOC entry 246 (class 1259 OID 350626)
-- Name: kader; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.kader (
    kader_id bigint NOT NULL,
    tipe_kader character varying(255) DEFAULT 'Kader Purwa'::character varying NOT NULL,
    pendidikan_kader character varying(255),
    nomor_sk character varying(255),
    tanggal_sk date,
    status_kader character varying(255) DEFAULT 'aktif'::character varying NOT NULL,
    desa_id bigint,
    posyandu_id bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT kader_pendidikan_kader_check CHECK (((pendidikan_kader)::text = ANY ((ARRAY['sd'::character varying, 'smp'::character varying, 'sma'::character varying, 'smk'::character varying, 'd1'::character varying, 'd2'::character varying, 'd3'::character varying, 'd4'::character varying, 's1'::character varying, 's2'::character varying, 's3'::character varying])::text[]))),
    CONSTRAINT kader_status_kader_check CHECK (((status_kader)::text = ANY ((ARRAY['aktif'::character varying, 'non_aktif'::character varying, 'cuti'::character varying])::text[]))),
    CONSTRAINT kader_tipe_kader_check CHECK (((tipe_kader)::text = ANY ((ARRAY['Kader Utama'::character varying, 'Kader Purwa'::character varying, 'Kader Madya'::character varying])::text[])))
);


ALTER TABLE public.kader OWNER TO postgres;

--
-- TOC entry 5450 (class 0 OID 0)
-- Dependencies: 246
-- Name: COLUMN kader.pendidikan_kader; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.kader.pendidikan_kader IS 'Tingkat pendidikan kader';


--
-- TOC entry 221 (class 1259 OID 50813)
-- Name: kader_kader_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.kader_kader_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.kader_kader_id_seq OWNER TO postgres;

--
-- TOC entry 284 (class 1259 OID 351015)
-- Name: klasifikasi_ml; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.klasifikasi_ml (
    klasifikasi_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    pengukuran_id bigint,
    petugas_id bigint,
    analysis_timestamp timestamp(0) without time zone NOT NULL,
    analysis_type character varying(100) DEFAULT 'comprehensive'::character varying NOT NULL,
    service_version character varying(10) DEFAULT '3.0'::character varying NOT NULL,
    input_parameters json NOT NULL,
    xgb_gizi_status character varying(50),
    xgb_gizi_confidence numeric(8,6),
    xgb_stunting_status character varying(50),
    xgb_stunting_confidence numeric(8,6),
    xgb_is_primary boolean DEFAULT true NOT NULL,
    svm_gizi_status character varying(50),
    svm_gizi_confidence numeric(8,6),
    svm_stunting_status character varying(50),
    svm_stunting_confidence numeric(8,6),
    svm_is_primary boolean DEFAULT false NOT NULL,
    z_score_bb_u numeric(8,4),
    z_score_tb_u numeric(8,4),
    z_score_bb_tb numeric(8,4),
    bb_u_status character varying(50),
    tb_u_status character varying(50),
    bb_tb_status character varying(50),
    calculation_method character varying(50) DEFAULT 'XGBoost'::character varying NOT NULL,
    final_status_gizi character varying(50),
    final_confidence_gizi numeric(8,6),
    final_status_stunting character varying(50),
    final_confidence_stunting numeric(8,6),
    final_algorithm character varying(50) DEFAULT 'XGBoost'::character varying NOT NULL,
    risk_level character varying(20),
    risk_score integer,
    total_risk_score integer,
    risk_analysis json,
    recommendations json,
    unified_recommendations json,
    priority_level character varying(20),
    standar_pertumbuhan character varying(50) DEFAULT 'Kemenkes RI'::character varying NOT NULL,
    raw_api_response json,
    is_active boolean DEFAULT true NOT NULL,
    notes text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.klasifikasi_ml OWNER TO postgres;

--
-- TOC entry 283 (class 1259 OID 351014)
-- Name: klasifikasi_ml_klasifikasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.klasifikasi_ml_klasifikasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.klasifikasi_ml_klasifikasi_id_seq OWNER TO postgres;

--
-- TOC entry 5451 (class 0 OID 0)
-- Dependencies: 283
-- Name: klasifikasi_ml_klasifikasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.klasifikasi_ml_klasifikasi_id_seq OWNED BY public.klasifikasi_ml.klasifikasi_id;


--
-- TOC entry 254 (class 1259 OID 350722)
-- Name: menu_makanan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu_makanan (
    menu_id bigint NOT NULL,
    nama_menu character varying(255),
    waktu_makan character varying(255),
    status_gizi character varying(255),
    level_ekonomi character varying(255),
    resep text,
    langkah_pembuatan text,
    gambar_makanan character varying(255),
    energi integer,
    protein double precision,
    lemak double precision,
    aktif boolean DEFAULT true NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.menu_makanan OWNER TO postgres;

--
-- TOC entry 5452 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN menu_makanan.gambar_makanan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.menu_makanan.gambar_makanan IS 'URL atau path gambar makanan';


--
-- TOC entry 5453 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN menu_makanan.energi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.menu_makanan.energi IS 'Energi per porsi dalam kkal';


--
-- TOC entry 5454 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN menu_makanan.protein; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.menu_makanan.protein IS 'Protein per porsi dalam gram';


--
-- TOC entry 5455 (class 0 OID 0)
-- Dependencies: 254
-- Name: COLUMN menu_makanan.lemak; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.menu_makanan.lemak IS 'Lemak per porsi dalam gram';


--
-- TOC entry 253 (class 1259 OID 350721)
-- Name: menu_makanan_menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_makanan_menu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_makanan_menu_id_seq OWNER TO postgres;

--
-- TOC entry 5456 (class 0 OID 0)
-- Dependencies: 253
-- Name: menu_makanan_menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_makanan_menu_id_seq OWNED BY public.menu_makanan.menu_id;


--
-- TOC entry 223 (class 1259 OID 50819)
-- Name: menu_makanan_menu_makanan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_makanan_menu_makanan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_makanan_menu_makanan_id_seq OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 350485)
-- Name: migrations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.migrations (
    id integer NOT NULL,
    migration character varying(255) NOT NULL,
    batch integer NOT NULL
);


ALTER TABLE public.migrations OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 350484)
-- Name: migrations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.migrations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.migrations_id_seq OWNER TO postgres;

--
-- TOC entry 5457 (class 0 OID 0)
-- Dependencies: 225
-- Name: migrations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.migrations_id_seq OWNED BY public.migrations.id;


--
-- TOC entry 240 (class 1259 OID 350582)
-- Name: password_reset_tokens; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.password_reset_tokens (
    email character varying(255) NOT NULL,
    token character varying(255) NOT NULL,
    created_at timestamp(0) without time zone
);


ALTER TABLE public.password_reset_tokens OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 350659)
-- Name: pengukuran; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.pengukuran (
    pengukuran_id bigint NOT NULL,
    anak_id bigint,
    petugas_id bigint,
    tanggal_pengukuran date,
    usia_bulan integer,
    berat_badan double precision,
    tinggi_badan double precision,
    lingkar_kepala double precision,
    lingkar_lengan double precision,
    z_score_bb_u double precision,
    z_score_tb_u double precision,
    z_score_bb_tb double precision,
    status_stunting character varying(255),
    status_gizi character varying(255),
    naik_berat_badan boolean,
    pmt_diterima numeric(8,2),
    cara_ukur character varying(255) DEFAULT 'terlentang/berdiri'::character varying NOT NULL,
    catatan text,
    foto_pengukuran character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.pengukuran OWNER TO postgres;

--
-- TOC entry 5458 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN pengukuran.naik_berat_badan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pengukuran.naik_berat_badan IS 'Naik berat badan (N/T), dikalkulasi sistem dari pengukuran terakhir';


--
-- TOC entry 5459 (class 0 OID 0)
-- Dependencies: 248
-- Name: COLUMN pengukuran.pmt_diterima; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.pengukuran.pmt_diterima IS 'PMT Diterima dalam Kg, diinput user kader posyandu';


--
-- TOC entry 247 (class 1259 OID 350658)
-- Name: pengukuran_pengukuran_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.pengukuran_pengukuran_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pengukuran_pengukuran_id_seq OWNER TO postgres;

--
-- TOC entry 5460 (class 0 OID 0)
-- Dependencies: 247
-- Name: pengukuran_pengukuran_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.pengukuran_pengukuran_id_seq OWNED BY public.pengukuran.pengukuran_id;


--
-- TOC entry 224 (class 1259 OID 50820)
-- Name: perkembangan_balita_perkembangan_balita_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.perkembangan_balita_perkembangan_balita_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.perkembangan_balita_perkembangan_balita_id_seq OWNER TO postgres;

--
-- TOC entry 237 (class 1259 OID 350552)
-- Name: petugas_puskesmas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.petugas_puskesmas (
    petugas_id bigint NOT NULL,
    puskesmas_id bigint,
    desa_penempatan_id bigint,
    spesialisasi character varying(255) DEFAULT 'Administrasi'::character varying NOT NULL,
    status_penempatan character varying(255) DEFAULT 'aktif'::character varying NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone,
    CONSTRAINT petugas_puskesmas_spesialisasi_check CHECK (((spesialisasi)::text = ANY ((ARRAY['Kebidanan'::character varying, 'Gizi'::character varying, 'KIA'::character varying, 'Administrasi'::character varying])::text[]))),
    CONSTRAINT petugas_puskesmas_status_penempatan_check CHECK (((status_penempatan)::text = ANY ((ARRAY['aktif'::character varying, 'non_aktif'::character varying, 'pindah'::character varying])::text[])))
);


ALTER TABLE public.petugas_puskesmas OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 50815)
-- Name: petugas_puskesmas_petugas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.petugas_puskesmas_petugas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.petugas_puskesmas_petugas_id_seq OWNER TO postgres;

--
-- TOC entry 243 (class 1259 OID 350599)
-- Name: posyandu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posyandu (
    posyandu_id bigint NOT NULL,
    nama_posyandu character varying(255) NOT NULL,
    alamat text NOT NULL,
    kecamatan character varying(255) NOT NULL,
    puskesmas_id bigint NOT NULL,
    desa_id bigint,
    kontak_kader character varying(255),
    status_aktif boolean DEFAULT true NOT NULL,
    alat_antropometri boolean DEFAULT false NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.posyandu OWNER TO postgres;

--
-- TOC entry 5461 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN posyandu.status_aktif; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu.status_aktif IS 'Status aktif posyandu';


--
-- TOC entry 5462 (class 0 OID 0)
-- Dependencies: 243
-- Name: COLUMN posyandu.alat_antropometri; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu.alat_antropometri IS 'Ketersediaan alat antropometri';


--
-- TOC entry 260 (class 1259 OID 350773)
-- Name: posyandu_alat_antropometri; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.posyandu_alat_antropometri (
    id bigint NOT NULL,
    posyandu_id bigint NOT NULL,
    alat_id bigint NOT NULL,
    tersedia boolean DEFAULT true NOT NULL,
    kondisi character varying(255) DEFAULT 'baik'::character varying NOT NULL,
    tanggal_pengadaan date,
    keterangan text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.posyandu_alat_antropometri OWNER TO postgres;

--
-- TOC entry 5463 (class 0 OID 0)
-- Dependencies: 260
-- Name: COLUMN posyandu_alat_antropometri.tersedia; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu_alat_antropometri.tersedia IS 'Status ketersediaan alat di posyandu';


--
-- TOC entry 5464 (class 0 OID 0)
-- Dependencies: 260
-- Name: COLUMN posyandu_alat_antropometri.kondisi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu_alat_antropometri.kondisi IS 'Kondisi alat: baik, rusak, perlu_perbaikan';


--
-- TOC entry 5465 (class 0 OID 0)
-- Dependencies: 260
-- Name: COLUMN posyandu_alat_antropometri.tanggal_pengadaan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu_alat_antropometri.tanggal_pengadaan IS 'Tanggal pengadaan alat';


--
-- TOC entry 5466 (class 0 OID 0)
-- Dependencies: 260
-- Name: COLUMN posyandu_alat_antropometri.keterangan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.posyandu_alat_antropometri.keterangan IS 'Keterangan tambahan';


--
-- TOC entry 259 (class 1259 OID 350772)
-- Name: posyandu_alat_antropometri_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posyandu_alat_antropometri_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posyandu_alat_antropometri_id_seq OWNER TO postgres;

--
-- TOC entry 5467 (class 0 OID 0)
-- Dependencies: 259
-- Name: posyandu_alat_antropometri_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posyandu_alat_antropometri_id_seq OWNED BY public.posyandu_alat_antropometri.id;


--
-- TOC entry 242 (class 1259 OID 350598)
-- Name: posyandu_posyandu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.posyandu_posyandu_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.posyandu_posyandu_id_seq OWNER TO postgres;

--
-- TOC entry 5468 (class 0 OID 0)
-- Dependencies: 242
-- Name: posyandu_posyandu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.posyandu_posyandu_id_seq OWNED BY public.posyandu.posyandu_id;


--
-- TOC entry 268 (class 1259 OID 350874)
-- Name: prevalensi_wilayah; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.prevalensi_wilayah (
    prevalensi_id bigint NOT NULL,
    desa_id bigint NOT NULL,
    puskesmas_id bigint NOT NULL,
    periode_bulan date NOT NULL,
    total_balita integer NOT NULL,
    total_stunting integer NOT NULL,
    total_gizi_buruk integer NOT NULL,
    total_bb_kurang integer NOT NULL,
    prevalensi_stunting double precision,
    prevalensi_gizi_buruk double precision,
    prevalensi_bb_kurang double precision,
    stunting_baru integer,
    stunting_sembuh integer,
    gizi_buruk_baru integer,
    gizi_buruk_sembuh integer,
    tanggal_hitung timestamp(0) without time zone NOT NULL,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.prevalensi_wilayah OWNER TO postgres;

--
-- TOC entry 5469 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.periode_bulan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.periode_bulan IS 'Periode bulan perhitungan';


--
-- TOC entry 5470 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.total_balita; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.total_balita IS 'Total balita di wilayah';


--
-- TOC entry 5471 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.total_stunting; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.total_stunting IS 'Total kasus stunting';


--
-- TOC entry 5472 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.total_gizi_buruk; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.total_gizi_buruk IS 'Total kasus gizi buruk';


--
-- TOC entry 5473 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.total_bb_kurang; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.total_bb_kurang IS 'Total kasus berat badan kurang';


--
-- TOC entry 5474 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.prevalensi_stunting; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.prevalensi_stunting IS 'Prevalensi stunting (%)';


--
-- TOC entry 5475 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.prevalensi_gizi_buruk; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.prevalensi_gizi_buruk IS 'Prevalensi gizi buruk (%)';


--
-- TOC entry 5476 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.prevalensi_bb_kurang; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.prevalensi_bb_kurang IS 'Prevalensi BB kurang (%)';


--
-- TOC entry 5477 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.stunting_baru; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.stunting_baru IS 'Kasus stunting baru';


--
-- TOC entry 5478 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.stunting_sembuh; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.stunting_sembuh IS 'Kasus stunting sembuh';


--
-- TOC entry 5479 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.gizi_buruk_baru; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.gizi_buruk_baru IS 'Kasus gizi buruk baru';


--
-- TOC entry 5480 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.gizi_buruk_sembuh; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.gizi_buruk_sembuh IS 'Kasus gizi buruk sembuh';


--
-- TOC entry 5481 (class 0 OID 0)
-- Dependencies: 268
-- Name: COLUMN prevalensi_wilayah.tanggal_hitung; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.prevalensi_wilayah.tanggal_hitung IS 'Tanggal perhitungan prevalensi';


--
-- TOC entry 267 (class 1259 OID 350873)
-- Name: prevalensi_wilayah_prevalensi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.prevalensi_wilayah_prevalensi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.prevalensi_wilayah_prevalensi_id_seq OWNER TO postgres;

--
-- TOC entry 5482 (class 0 OID 0)
-- Dependencies: 267
-- Name: prevalensi_wilayah_prevalensi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.prevalensi_wilayah_prevalensi_id_seq OWNED BY public.prevalensi_wilayah.prevalensi_id;


--
-- TOC entry 236 (class 1259 OID 350544)
-- Name: puskesmas; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.puskesmas (
    puskesmas_id bigint NOT NULL,
    nama_puskesmas character varying(255) NOT NULL,
    alamat text NOT NULL,
    kecamatan character varying(255) NOT NULL,
    kabupaten character varying(255) NOT NULL,
    kontak character varying(255),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.puskesmas OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 350543)
-- Name: puskesmas_puskesmas_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.puskesmas_puskesmas_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.puskesmas_puskesmas_id_seq OWNER TO postgres;

--
-- TOC entry 5483 (class 0 OID 0)
-- Dependencies: 235
-- Name: puskesmas_puskesmas_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.puskesmas_puskesmas_id_seq OWNED BY public.puskesmas.puskesmas_id;


--
-- TOC entry 258 (class 1259 OID 350757)
-- Name: rekomendasi_gizi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rekomendasi_gizi (
    rekomendasi_id bigint NOT NULL,
    anak_id bigint,
    pengukuran_id bigint,
    rekomendasi_text text,
    saran_makanan text,
    saran_aktivitas text,
    gambar_makanan character varying(255),
    waktu_rekomendasi timestamp(0) without time zone,
    menu_sarapan bigint,
    menu_makan_siang bigint,
    menu_makan_malam bigint,
    menu_camilan bigint,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.rekomendasi_gizi OWNER TO postgres;

--
-- TOC entry 5484 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN rekomendasi_gizi.gambar_makanan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rekomendasi_gizi.gambar_makanan IS 'Path gambar makanan untuk rekomendasi';


--
-- TOC entry 5485 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN rekomendasi_gizi.menu_sarapan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rekomendasi_gizi.menu_sarapan IS 'ID menu sarapan';


--
-- TOC entry 5486 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN rekomendasi_gizi.menu_makan_siang; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rekomendasi_gizi.menu_makan_siang IS 'ID menu makan siang';


--
-- TOC entry 5487 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN rekomendasi_gizi.menu_makan_malam; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rekomendasi_gizi.menu_makan_malam IS 'ID menu makan malam';


--
-- TOC entry 5488 (class 0 OID 0)
-- Dependencies: 258
-- Name: COLUMN rekomendasi_gizi.menu_camilan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rekomendasi_gizi.menu_camilan IS 'ID menu camilan';


--
-- TOC entry 257 (class 1259 OID 350756)
-- Name: rekomendasi_gizi_rekomendasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rekomendasi_gizi_rekomendasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rekomendasi_gizi_rekomendasi_id_seq OWNER TO postgres;

--
-- TOC entry 5489 (class 0 OID 0)
-- Dependencies: 257
-- Name: rekomendasi_gizi_rekomendasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rekomendasi_gizi_rekomendasi_id_seq OWNED BY public.rekomendasi_gizi.rekomendasi_id;


--
-- TOC entry 256 (class 1259 OID 350736)
-- Name: riwayat_menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.riwayat_menu (
    riwayat_id bigint NOT NULL,
    anak_id bigint,
    tanggal date,
    waktu_makan character varying(255),
    menu_id bigint,
    created_at timestamp(0) without time zone DEFAULT CURRENT_TIMESTAMP NOT NULL
);


ALTER TABLE public.riwayat_menu OWNER TO postgres;

--
-- TOC entry 255 (class 1259 OID 350735)
-- Name: riwayat_menu_riwayat_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.riwayat_menu_riwayat_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.riwayat_menu_riwayat_id_seq OWNER TO postgres;

--
-- TOC entry 5490 (class 0 OID 0)
-- Dependencies: 255
-- Name: riwayat_menu_riwayat_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.riwayat_menu_riwayat_id_seq OWNED BY public.riwayat_menu.riwayat_id;


--
-- TOC entry 270 (class 1259 OID 350894)
-- Name: rujukan_medis; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rujukan_medis (
    rujukan_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    pengukuran_id bigint NOT NULL,
    intervensi_id bigint,
    petugas_pengirim_id bigint NOT NULL,
    petugas_penerima_id bigint,
    jenis_rujukan character varying(255) NOT NULL,
    tujuan_rujukan character varying(255) NOT NULL,
    alasan_rujukan text NOT NULL,
    diagnosa_awal character varying(255),
    ml_confidence_score double precision,
    triggered_by_ml boolean DEFAULT false,
    alert_sent_to text,
    status_rujukan character varying(255) NOT NULL,
    tanggal_rujukan date NOT NULL,
    tanggal_validasi date,
    tanggal_jadwal date,
    tanggal_selesai date,
    slot_waktu character varying(255),
    ruang_periksa character varying(255),
    nomor_antrian character varying(255),
    hasil_pemeriksaan text,
    rekomendasi_lanjutan text,
    perlu_followup boolean DEFAULT false,
    jadwal_kontrol date,
    catatan text,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.rujukan_medis OWNER TO postgres;

--
-- TOC entry 5491 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.jenis_rujukan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.jenis_rujukan IS 'Jenis rujukan: konsultasi/rawat_jalan/rawat_inap';


--
-- TOC entry 5492 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.tujuan_rujukan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.tujuan_rujukan IS 'Tujuan rujukan: puskesmas/rumah_sakit';


--
-- TOC entry 5493 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.alasan_rujukan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.alasan_rujukan IS 'Alasan rujukan medis';


--
-- TOC entry 5494 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.diagnosa_awal; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.diagnosa_awal IS 'Diagnosa awal';


--
-- TOC entry 5495 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.ml_confidence_score; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.ml_confidence_score IS 'Skor kepercayaan ML';


--
-- TOC entry 5496 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.triggered_by_ml; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.triggered_by_ml IS 'Dipicu oleh ML';


--
-- TOC entry 5497 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.alert_sent_to; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.alert_sent_to IS 'Alert dikirim ke';


--
-- TOC entry 5498 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.status_rujukan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.status_rujukan IS 'Status: pending/scheduled/completed/cancelled';


--
-- TOC entry 5499 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.tanggal_rujukan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.tanggal_rujukan IS 'Tanggal rujukan';


--
-- TOC entry 5500 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.tanggal_validasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.tanggal_validasi IS 'Tanggal validasi rujukan';


--
-- TOC entry 5501 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.tanggal_jadwal; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.tanggal_jadwal IS 'Tanggal jadwal pemeriksaan';


--
-- TOC entry 5502 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.tanggal_selesai; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.tanggal_selesai IS 'Tanggal selesai pemeriksaan';


--
-- TOC entry 5503 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.slot_waktu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.slot_waktu IS 'Slot waktu pemeriksaan';


--
-- TOC entry 5504 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.ruang_periksa; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.ruang_periksa IS 'Ruang pemeriksaan';


--
-- TOC entry 5505 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.nomor_antrian; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.nomor_antrian IS 'Nomor antrian';


--
-- TOC entry 5506 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.hasil_pemeriksaan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.hasil_pemeriksaan IS 'Hasil pemeriksaan';


--
-- TOC entry 5507 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.rekomendasi_lanjutan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.rekomendasi_lanjutan IS 'Rekomendasi lanjutan';


--
-- TOC entry 5508 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.perlu_followup; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.perlu_followup IS 'Perlu follow-up';


--
-- TOC entry 5509 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.jadwal_kontrol; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.jadwal_kontrol IS 'Jadwal kontrol';


--
-- TOC entry 5510 (class 0 OID 0)
-- Dependencies: 270
-- Name: COLUMN rujukan_medis.catatan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.rujukan_medis.catatan IS 'Catatan tambahan';


--
-- TOC entry 269 (class 1259 OID 350893)
-- Name: rujukan_medis_rujukan_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.rujukan_medis_rujukan_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.rujukan_medis_rujukan_id_seq OWNER TO postgres;

--
-- TOC entry 5511 (class 0 OID 0)
-- Dependencies: 269
-- Name: rujukan_medis_rujukan_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.rujukan_medis_rujukan_id_seq OWNED BY public.rujukan_medis.rujukan_id;


--
-- TOC entry 278 (class 1259 OID 350964)
-- Name: sanitasi_lingkungan; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sanitasi_lingkungan (
    sanitasi_id bigint NOT NULL,
    keluarga_id bigint NOT NULL,
    tanggal_assessment date NOT NULL,
    kebiasaan_cuci_tangan_sabun boolean DEFAULT false,
    kemudahan_jamur_bangunan integer,
    kemudahan_bersihkan_dinding integer,
    ruang_tamu boolean DEFAULT false,
    ruang_keluarga boolean DEFAULT false,
    ruang_makan boolean DEFAULT false,
    kamar_tidur boolean DEFAULT false,
    dapur boolean DEFAULT false,
    kamar_mandi boolean DEFAULT false,
    ruang_bermain_anak boolean DEFAULT false,
    kehadiran_tikus boolean DEFAULT false,
    kehadiran_kecoa boolean DEFAULT false,
    kehadiran_lalat boolean DEFAULT false,
    ventilasi_memadai boolean DEFAULT false,
    pengelolaan_sampah_baik boolean DEFAULT false,
    air_bersih_cukup boolean DEFAULT false,
    tempat_simpan_makanan_aman boolean DEFAULT false,
    akses_cahaya_masuk integer,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.sanitasi_lingkungan OWNER TO postgres;

--
-- TOC entry 5512 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.tanggal_assessment; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.tanggal_assessment IS 'Tanggal assessment sanitasi';


--
-- TOC entry 5513 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kebiasaan_cuci_tangan_sabun; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kebiasaan_cuci_tangan_sabun IS 'Kebiasaan cuci tangan pakai sabun';


--
-- TOC entry 5514 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kemudahan_jamur_bangunan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kemudahan_jamur_bangunan IS 'Kemudahan bahan bangunan ditumbuhi jamur (1-5)';


--
-- TOC entry 5515 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kemudahan_bersihkan_dinding; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kemudahan_bersihkan_dinding IS 'Kemudahan membersihkan dinding rumah (1-5)';


--
-- TOC entry 5516 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.ruang_tamu; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.ruang_tamu IS 'Ketersediaan ruang tamu';


--
-- TOC entry 5517 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.ruang_keluarga; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.ruang_keluarga IS 'Ketersediaan ruang keluarga';


--
-- TOC entry 5518 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.ruang_makan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.ruang_makan IS 'Ketersediaan ruang makan';


--
-- TOC entry 5519 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kamar_tidur; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kamar_tidur IS 'Ketersediaan kamar tidur';


--
-- TOC entry 5520 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.dapur; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.dapur IS 'Ketersediaan dapur';


--
-- TOC entry 5521 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kamar_mandi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kamar_mandi IS 'Ketersediaan kamar mandi';


--
-- TOC entry 5522 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.ruang_bermain_anak; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.ruang_bermain_anak IS 'Ketersediaan ruang bermain anak';


--
-- TOC entry 5523 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kehadiran_tikus; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kehadiran_tikus IS 'Kehadiran hewan penular: tikus';


--
-- TOC entry 5524 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kehadiran_kecoa; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kehadiran_kecoa IS 'Kehadiran hewan penular: kecoa';


--
-- TOC entry 5525 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.kehadiran_lalat; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.kehadiran_lalat IS 'Kehadiran hewan penular: lalat';


--
-- TOC entry 5526 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.ventilasi_memadai; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.ventilasi_memadai IS 'Ketersediaan ventilasi yang memadai';


--
-- TOC entry 5527 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.pengelolaan_sampah_baik; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.pengelolaan_sampah_baik IS 'Pengelolaan sampah rumah tangga baik';


--
-- TOC entry 5528 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.air_bersih_cukup; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.air_bersih_cukup IS 'Ketersediaan air bersih cukup';


--
-- TOC entry 5529 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.tempat_simpan_makanan_aman; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.tempat_simpan_makanan_aman IS 'Tempat penyimpanan makanan aman';


--
-- TOC entry 5530 (class 0 OID 0)
-- Dependencies: 278
-- Name: COLUMN sanitasi_lingkungan.akses_cahaya_masuk; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.sanitasi_lingkungan.akses_cahaya_masuk IS 'Akses cahaya masuk skala 1-5, 1=sangat kurang, 5=sangat baik';


--
-- TOC entry 277 (class 1259 OID 350963)
-- Name: sanitasi_lingkungan_sanitasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.sanitasi_lingkungan_sanitasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.sanitasi_lingkungan_sanitasi_id_seq OWNER TO postgres;

--
-- TOC entry 5531 (class 0 OID 0)
-- Dependencies: 277
-- Name: sanitasi_lingkungan_sanitasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.sanitasi_lingkungan_sanitasi_id_seq OWNED BY public.sanitasi_lingkungan.sanitasi_id;


--
-- TOC entry 241 (class 1259 OID 350589)
-- Name: sessions; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.sessions (
    id character varying(255) NOT NULL,
    user_id bigint,
    ip_address character varying(45),
    user_agent text,
    payload text NOT NULL,
    last_activity integer NOT NULL
);


ALTER TABLE public.sessions OWNER TO postgres;

--
-- TOC entry 276 (class 1259 OID 350939)
-- Name: survey_harian_orangtua; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.survey_harian_orangtua (
    survey_id bigint NOT NULL,
    anak_id bigint NOT NULL,
    tanggal_survey date NOT NULL,
    total_jam_tidur numeric(3,1),
    makan_pagi boolean DEFAULT false,
    makan_siang boolean DEFAULT false,
    makan_malam boolean DEFAULT false,
    frekuensi_minum_air integer DEFAULT 0,
    bermain_aktif_menit integer DEFAULT 0,
    screen_time_orangtua_menit integer DEFAULT 0,
    penyakit character varying(100) DEFAULT 'sehat'::character varying,
    nafsu_makan character varying(20) DEFAULT 'baik'::character varying,
    diisi_oleh character varying(50),
    created_at timestamp(0) without time zone
);


ALTER TABLE public.survey_harian_orangtua OWNER TO postgres;

--
-- TOC entry 5532 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.tanggal_survey; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.tanggal_survey IS 'Tanggal survey harian';


--
-- TOC entry 5533 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.total_jam_tidur; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.total_jam_tidur IS 'Total jam tidur balita (cth: 8.5, 10.2)';


--
-- TOC entry 5534 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.makan_pagi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.makan_pagi IS 'Sudah makan pagi';


--
-- TOC entry 5535 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.makan_siang; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.makan_siang IS 'Sudah makan siang';


--
-- TOC entry 5536 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.makan_malam; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.makan_malam IS 'Sudah makan malam';


--
-- TOC entry 5537 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.frekuensi_minum_air; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.frekuensi_minum_air IS 'Berapa kali minum dalam sehari';


--
-- TOC entry 5538 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.bermain_aktif_menit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.bermain_aktif_menit IS 'Durasi bermain aktif (menit)';


--
-- TOC entry 5539 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.screen_time_orangtua_menit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.screen_time_orangtua_menit IS 'Screen time orangtua di depan anak (menit)';


--
-- TOC entry 5540 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.penyakit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.penyakit IS 'Status kesehatan: sehat, demam, batuk_pilek, diare, kombinasi';


--
-- TOC entry 5541 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.nafsu_makan; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.nafsu_makan IS 'Nafsu makan: baik, berkurang, tidak_ada';


--
-- TOC entry 5542 (class 0 OID 0)
-- Dependencies: 276
-- Name: COLUMN survey_harian_orangtua.diisi_oleh; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.survey_harian_orangtua.diisi_oleh IS 'Siapa yang mengisi: ayah, ibu, pengasuh';


--
-- TOC entry 275 (class 1259 OID 350938)
-- Name: survey_harian_orangtua_survey_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.survey_harian_orangtua_survey_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.survey_harian_orangtua_survey_id_seq OWNER TO postgres;

--
-- TOC entry 5543 (class 0 OID 0)
-- Dependencies: 275
-- Name: survey_harian_orangtua_survey_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.survey_harian_orangtua_survey_id_seq OWNED BY public.survey_harian_orangtua.survey_id;


--
-- TOC entry 239 (class 1259 OID 350564)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    user_id bigint NOT NULL,
    nik character varying(255) NOT NULL,
    nama_lengkap character varying(255),
    email character varying(255) NOT NULL,
    password character varying(255),
    nomor_hp character varying(255),
    alamat text,
    tanggal_lahir date,
    foto_profil character varying(255),
    role character varying(255),
    jenis_kelamin character varying(255),
    status_aktif boolean DEFAULT true NOT NULL,
    keluarga_id bigint,
    puskesmas_id bigint,
    email_verified_at timestamp(0) without time zone,
    remember_token character varying(100),
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 350563)
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_user_id_seq OWNER TO postgres;

--
-- TOC entry 5544 (class 0 OID 0)
-- Dependencies: 238
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- TOC entry 272 (class 1259 OID 350908)
-- Name: validasi_data; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.validasi_data (
    validasi_id bigint NOT NULL,
    pengukuran_id bigint NOT NULL,
    kader_id bigint NOT NULL,
    validator_id bigint,
    status_validasi character varying(255) NOT NULL,
    catatan_validasi text,
    tanggal_submit timestamp(0) without time zone NOT NULL,
    tanggal_validasi timestamp(0) without time zone,
    created_at timestamp(0) without time zone,
    updated_at timestamp(0) without time zone
);


ALTER TABLE public.validasi_data OWNER TO postgres;

--
-- TOC entry 5545 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.kader_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.kader_id IS 'Kader yang input data';


--
-- TOC entry 5546 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.validator_id; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.validator_id IS 'Petugas yang validasi';


--
-- TOC entry 5547 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.status_validasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.status_validasi IS 'Status: pending/approved/rejected';


--
-- TOC entry 5548 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.catatan_validasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.catatan_validasi IS 'Catatan validasi';


--
-- TOC entry 5549 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.tanggal_submit; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.tanggal_submit IS 'Tanggal submit data';


--
-- TOC entry 5550 (class 0 OID 0)
-- Dependencies: 272
-- Name: COLUMN validasi_data.tanggal_validasi; Type: COMMENT; Schema: public; Owner: postgres
--

COMMENT ON COLUMN public.validasi_data.tanggal_validasi IS 'Tanggal validasi';


--
-- TOC entry 271 (class 1259 OID 350907)
-- Name: validasi_data_validasi_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.validasi_data_validasi_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.validasi_data_validasi_id_seq OWNER TO postgres;

--
-- TOC entry 5551 (class 0 OID 0)
-- Dependencies: 271
-- Name: validasi_data_validasi_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.validasi_data_validasi_id_seq OWNED BY public.validasi_data.validasi_id;


--
-- TOC entry 4862 (class 2604 OID 350518)
-- Name: alat_antropometri alat_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alat_antropometri ALTER COLUMN alat_id SET DEFAULT nextval('public.alat_antropometri_alat_id_seq'::regclass);


--
-- TOC entry 4874 (class 2604 OID 350613)
-- Name: anak anak_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anak ALTER COLUMN anak_id SET DEFAULT nextval('public.anak_anak_id_seq'::regclass);


--
-- TOC entry 4893 (class 2604 OID 350803)
-- Name: assessment_balita assessment_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assessment_balita ALTER COLUMN assessment_id SET DEFAULT nextval('public.assessment_balita_assessment_id_seq'::regclass);


--
-- TOC entry 4884 (class 2604 OID 350699)
-- Name: catatan_imunisasi catatan_imunisasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.catatan_imunisasi ALTER COLUMN catatan_imunisasi_id SET DEFAULT nextval('public.catatan_imunisasi_catatan_imunisasi_id_seq'::regclass);


--
-- TOC entry 4864 (class 2604 OID 350530)
-- Name: data_keluarga keluarga_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_keluarga ALTER COLUMN keluarga_id SET DEFAULT nextval('public.data_keluarga_keluarga_id_seq'::regclass);


--
-- TOC entry 4861 (class 2604 OID 350509)
-- Name: desa desa_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desa ALTER COLUMN desa_id SET DEFAULT nextval('public.desa_desa_id_seq'::regclass);


--
-- TOC entry 4956 (class 2604 OID 351006)
-- Name: failed_jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs ALTER COLUMN id SET DEFAULT nextval('public.failed_jobs_id_seq'::regclass);


--
-- TOC entry 4906 (class 2604 OID 350827)
-- Name: faktor_risiko faktor_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faktor_risiko ALTER COLUMN faktor_id SET DEFAULT nextval('public.faktor_risiko_faktor_id_seq'::regclass);


--
-- TOC entry 4883 (class 2604 OID 350688)
-- Name: imunisasi imunisasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.imunisasi ALTER COLUMN imunisasi_id SET DEFAULT nextval('public.imunisasi_imunisasi_id_seq'::regclass);


--
-- TOC entry 4924 (class 2604 OID 350923)
-- Name: indikator_gizi indikator_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indikator_gizi ALTER COLUMN indikator_id SET DEFAULT nextval('public.indikator_gizi_indikator_id_seq'::regclass);


--
-- TOC entry 4909 (class 2604 OID 350841)
-- Name: intervensi_tracking intervensi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intervensi_tracking ALTER COLUMN intervensi_id SET DEFAULT nextval('public.intervensi_tracking_intervensi_id_seq'::regclass);


--
-- TOC entry 4955 (class 2604 OID 350996)
-- Name: jobs id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs ALTER COLUMN id SET DEFAULT nextval('public.jobs_id_seq'::regclass);


--
-- TOC entry 4958 (class 2604 OID 351018)
-- Name: klasifikasi_ml klasifikasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.klasifikasi_ml ALTER COLUMN klasifikasi_id SET DEFAULT nextval('public.klasifikasi_ml_klasifikasi_id_seq'::regclass);


--
-- TOC entry 4885 (class 2604 OID 350725)
-- Name: menu_makanan menu_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_makanan ALTER COLUMN menu_id SET DEFAULT nextval('public.menu_makanan_menu_id_seq'::regclass);


--
-- TOC entry 4860 (class 2604 OID 350488)
-- Name: migrations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations ALTER COLUMN id SET DEFAULT nextval('public.migrations_id_seq'::regclass);


--
-- TOC entry 4881 (class 2604 OID 350662)
-- Name: pengukuran pengukuran_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengukuran ALTER COLUMN pengukuran_id SET DEFAULT nextval('public.pengukuran_pengukuran_id_seq'::regclass);


--
-- TOC entry 4871 (class 2604 OID 350602)
-- Name: posyandu posyandu_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu ALTER COLUMN posyandu_id SET DEFAULT nextval('public.posyandu_posyandu_id_seq'::regclass);


--
-- TOC entry 4890 (class 2604 OID 350776)
-- Name: posyandu_alat_antropometri id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu_alat_antropometri ALTER COLUMN id SET DEFAULT nextval('public.posyandu_alat_antropometri_id_seq'::regclass);


--
-- TOC entry 4919 (class 2604 OID 350877)
-- Name: prevalensi_wilayah prevalensi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prevalensi_wilayah ALTER COLUMN prevalensi_id SET DEFAULT nextval('public.prevalensi_wilayah_prevalensi_id_seq'::regclass);


--
-- TOC entry 4866 (class 2604 OID 350547)
-- Name: puskesmas puskesmas_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puskesmas ALTER COLUMN puskesmas_id SET DEFAULT nextval('public.puskesmas_puskesmas_id_seq'::regclass);


--
-- TOC entry 4889 (class 2604 OID 350760)
-- Name: rekomendasi_gizi rekomendasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rekomendasi_gizi ALTER COLUMN rekomendasi_id SET DEFAULT nextval('public.rekomendasi_gizi_rekomendasi_id_seq'::regclass);


--
-- TOC entry 4887 (class 2604 OID 350739)
-- Name: riwayat_menu riwayat_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riwayat_menu ALTER COLUMN riwayat_id SET DEFAULT nextval('public.riwayat_menu_riwayat_id_seq'::regclass);


--
-- TOC entry 4920 (class 2604 OID 350897)
-- Name: rujukan_medis rujukan_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rujukan_medis ALTER COLUMN rujukan_id SET DEFAULT nextval('public.rujukan_medis_rujukan_id_seq'::regclass);


--
-- TOC entry 4939 (class 2604 OID 350967)
-- Name: sanitasi_lingkungan sanitasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sanitasi_lingkungan ALTER COLUMN sanitasi_id SET DEFAULT nextval('public.sanitasi_lingkungan_sanitasi_id_seq'::regclass);


--
-- TOC entry 4930 (class 2604 OID 350942)
-- Name: survey_harian_orangtua survey_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.survey_harian_orangtua ALTER COLUMN survey_id SET DEFAULT nextval('public.survey_harian_orangtua_survey_id_seq'::regclass);


--
-- TOC entry 4869 (class 2604 OID 350567)
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- TOC entry 4923 (class 2604 OID 350911)
-- Name: validasi_data validasi_id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.validasi_data ALTER COLUMN validasi_id SET DEFAULT nextval('public.validasi_data_validasi_id_seq'::regclass);


--
-- TOC entry 5316 (class 0 OID 350515)
-- Dependencies: 232
-- Data for Name: alat_antropometri; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5329 (class 0 OID 350610)
-- Dependencies: 245
-- Data for Name: anak; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5346 (class 0 OID 350800)
-- Dependencies: 262
-- Data for Name: assessment_balita; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5311 (class 0 OID 350491)
-- Dependencies: 227
-- Data for Name: cache; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5312 (class 0 OID 350498)
-- Dependencies: 228
-- Data for Name: cache_locks; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5336 (class 0 OID 350696)
-- Dependencies: 252
-- Data for Name: catatan_imunisasi; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5318 (class 0 OID 350527)
-- Dependencies: 234
-- Data for Name: data_keluarga; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5314 (class 0 OID 350506)
-- Dependencies: 230
-- Data for Name: desa; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5366 (class 0 OID 351003)
-- Dependencies: 282
-- Data for Name: failed_jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5348 (class 0 OID 350824)
-- Dependencies: 264
-- Data for Name: faktor_risiko; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5334 (class 0 OID 350685)
-- Dependencies: 250
-- Data for Name: imunisasi; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5358 (class 0 OID 350920)
-- Dependencies: 274
-- Data for Name: indikator_gizi; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5350 (class 0 OID 350838)
-- Dependencies: 266
-- Data for Name: intervensi_tracking; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5364 (class 0 OID 350993)
-- Dependencies: 280
-- Data for Name: jobs; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5330 (class 0 OID 350626)
-- Dependencies: 246
-- Data for Name: kader; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5368 (class 0 OID 351015)
-- Dependencies: 284
-- Data for Name: klasifikasi_ml; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5338 (class 0 OID 350722)
-- Dependencies: 254
-- Data for Name: menu_makanan; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5310 (class 0 OID 350485)
-- Dependencies: 226
-- Data for Name: migrations; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.migrations VALUES (1, '0001_01_01_000001_create_cache_table', 1);
INSERT INTO public.migrations VALUES (2, '2023_09_30_000001_create_desa_table_and_add_relationships', 1);
INSERT INTO public.migrations VALUES (3, '2025_05_07_101638_create_alat_antropometris_table', 1);
INSERT INTO public.migrations VALUES (4, '2025_05_07_111628_create_data_keluargas_table', 1);
INSERT INTO public.migrations VALUES (5, '2025_05_07_111629_create_puskesmas_table', 1);
INSERT INTO public.migrations VALUES (6, '2025_05_07_111630_create_petugas_puskesmas_table', 1);
INSERT INTO public.migrations VALUES (7, '2025_05_07_111630_create_users_table', 1);
INSERT INTO public.migrations VALUES (8, '2025_05_07_111631_create_posyandus_table', 1);
INSERT INTO public.migrations VALUES (9, '2025_05_07_111632_create_anaks_table', 1);
INSERT INTO public.migrations VALUES (10, '2025_05_07_111632_create_kaders_table', 1);
INSERT INTO public.migrations VALUES (11, '2025_05_07_111633_create_pengukurans_table', 1);
INSERT INTO public.migrations VALUES (12, '2025_05_07_111634_create_imunisasis_table', 1);
INSERT INTO public.migrations VALUES (13, '2025_05_07_111635_create_catatan_imunisasis_table', 1);
INSERT INTO public.migrations VALUES (14, '2025_05_07_111635_create_menu_makanans_table', 1);
INSERT INTO public.migrations VALUES (15, '2025_05_07_111636_create_riwayat_menus_table', 1);
INSERT INTO public.migrations VALUES (16, '2025_05_07_111637_create_rekomendasi_gizis_table', 1);
INSERT INTO public.migrations VALUES (17, '2025_05_07_111639_create_posyandu_alat_antropometri_table', 1);
INSERT INTO public.migrations VALUES (18, '2025_06_02_091937_create_assessment_balitas_table', 1);
INSERT INTO public.migrations VALUES (19, '2025_06_02_091945_create_faktor_risikos_table', 1);
INSERT INTO public.migrations VALUES (20, '2025_06_02_092035_create_intervensi_trackings_table', 1);
INSERT INTO public.migrations VALUES (21, '2025_06_02_092229_create_prevalensi_wilayahs_table', 1);
INSERT INTO public.migrations VALUES (22, '2025_06_02_092240_create_rujukan_medis_table', 1);
INSERT INTO public.migrations VALUES (23, '2025_06_02_092247_create_validasi_data_table', 1);
INSERT INTO public.migrations VALUES (24, '2025_07_03_081018_create_indikator_gizis_table', 1);
INSERT INTO public.migrations VALUES (25, '2025_07_03_081018_create_survey_harian_orangtuas_table', 1);
INSERT INTO public.migrations VALUES (26, '2025_07_03_081019_create_sanitasi_lingkungans_table', 1);
INSERT INTO public.migrations VALUES (27, '2025_07_15_232754_create_jobs_table', 1);
INSERT INTO public.migrations VALUES (28, '2025_07_16_114439_create_failed_jobs_table', 1);
INSERT INTO public.migrations VALUES (29, '2025_08_14_100242_create_klasifikasi_ml_table', 1);


--
-- TOC entry 5324 (class 0 OID 350582)
-- Dependencies: 240
-- Data for Name: password_reset_tokens; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5332 (class 0 OID 350659)
-- Dependencies: 248
-- Data for Name: pengukuran; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5321 (class 0 OID 350552)
-- Dependencies: 237
-- Data for Name: petugas_puskesmas; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5327 (class 0 OID 350599)
-- Dependencies: 243
-- Data for Name: posyandu; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5344 (class 0 OID 350773)
-- Dependencies: 260
-- Data for Name: posyandu_alat_antropometri; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5352 (class 0 OID 350874)
-- Dependencies: 268
-- Data for Name: prevalensi_wilayah; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5320 (class 0 OID 350544)
-- Dependencies: 236
-- Data for Name: puskesmas; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5342 (class 0 OID 350757)
-- Dependencies: 258
-- Data for Name: rekomendasi_gizi; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5340 (class 0 OID 350736)
-- Dependencies: 256
-- Data for Name: riwayat_menu; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5354 (class 0 OID 350894)
-- Dependencies: 270
-- Data for Name: rujukan_medis; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5362 (class 0 OID 350964)
-- Dependencies: 278
-- Data for Name: sanitasi_lingkungan; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5325 (class 0 OID 350589)
-- Dependencies: 241
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.sessions VALUES ('EFSc9cpHipcVXQWI85EOqb1buoPPEDKutr6AfQzY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiajZOWUtnd2FEekJOVDFMSk5mTzhmZ3dXd2tyeXFUc05jeGhNZzJBYiI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyNzoiaHR0cDovL3NtYXJ0Z2l6aS50ZXN0L2FkbWluIjt9czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly9zbWFydGdpemkudGVzdC9hZG1pbi9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1755258816);


--
-- TOC entry 5360 (class 0 OID 350939)
-- Dependencies: 276
-- Data for Name: survey_harian_orangtua; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5323 (class 0 OID 350564)
-- Dependencies: 239
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5356 (class 0 OID 350908)
-- Dependencies: 272
-- Data for Name: validasi_data; Type: TABLE DATA; Schema: public; Owner: postgres
--



--
-- TOC entry 5552 (class 0 OID 0)
-- Dependencies: 231
-- Name: alat_antropometri_alat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.alat_antropometri_alat_id_seq', 1, false);


--
-- TOC entry 5553 (class 0 OID 0)
-- Dependencies: 244
-- Name: anak_anak_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.anak_anak_id_seq', 1, false);


--
-- TOC entry 5554 (class 0 OID 0)
-- Dependencies: 261
-- Name: assessment_balita_assessment_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.assessment_balita_assessment_id_seq', 1, false);


--
-- TOC entry 5555 (class 0 OID 0)
-- Dependencies: 251
-- Name: catatan_imunisasi_catatan_imunisasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.catatan_imunisasi_catatan_imunisasi_id_seq', 1, false);


--
-- TOC entry 5556 (class 0 OID 0)
-- Dependencies: 233
-- Name: data_keluarga_keluarga_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.data_keluarga_keluarga_id_seq', 1, false);


--
-- TOC entry 5557 (class 0 OID 0)
-- Dependencies: 229
-- Name: desa_desa_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.desa_desa_id_seq', 1, false);


--
-- TOC entry 5558 (class 0 OID 0)
-- Dependencies: 281
-- Name: failed_jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.failed_jobs_id_seq', 1, false);


--
-- TOC entry 5559 (class 0 OID 0)
-- Dependencies: 263
-- Name: faktor_risiko_faktor_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.faktor_risiko_faktor_id_seq', 1, false);


--
-- TOC entry 5560 (class 0 OID 0)
-- Dependencies: 249
-- Name: imunisasi_imunisasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.imunisasi_imunisasi_id_seq', 1, false);


--
-- TOC entry 5561 (class 0 OID 0)
-- Dependencies: 273
-- Name: indikator_gizi_indikator_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.indikator_gizi_indikator_id_seq', 1, false);


--
-- TOC entry 5562 (class 0 OID 0)
-- Dependencies: 265
-- Name: intervensi_tracking_intervensi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.intervensi_tracking_intervensi_id_seq', 1, false);


--
-- TOC entry 5563 (class 0 OID 0)
-- Dependencies: 279
-- Name: jobs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.jobs_id_seq', 1, false);


--
-- TOC entry 5564 (class 0 OID 0)
-- Dependencies: 221
-- Name: kader_kader_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.kader_kader_id_seq', 1, false);


--
-- TOC entry 5565 (class 0 OID 0)
-- Dependencies: 283
-- Name: klasifikasi_ml_klasifikasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.klasifikasi_ml_klasifikasi_id_seq', 1, false);


--
-- TOC entry 5566 (class 0 OID 0)
-- Dependencies: 253
-- Name: menu_makanan_menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_makanan_menu_id_seq', 1, false);


--
-- TOC entry 5567 (class 0 OID 0)
-- Dependencies: 223
-- Name: menu_makanan_menu_makanan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_makanan_menu_makanan_id_seq', 1, false);


--
-- TOC entry 5568 (class 0 OID 0)
-- Dependencies: 225
-- Name: migrations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.migrations_id_seq', 29, true);


--
-- TOC entry 5569 (class 0 OID 0)
-- Dependencies: 247
-- Name: pengukuran_pengukuran_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.pengukuran_pengukuran_id_seq', 1, false);


--
-- TOC entry 5570 (class 0 OID 0)
-- Dependencies: 224
-- Name: perkembangan_balita_perkembangan_balita_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.perkembangan_balita_perkembangan_balita_id_seq', 1, false);


--
-- TOC entry 5571 (class 0 OID 0)
-- Dependencies: 222
-- Name: petugas_puskesmas_petugas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.petugas_puskesmas_petugas_id_seq', 1, false);


--
-- TOC entry 5572 (class 0 OID 0)
-- Dependencies: 259
-- Name: posyandu_alat_antropometri_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posyandu_alat_antropometri_id_seq', 1, false);


--
-- TOC entry 5573 (class 0 OID 0)
-- Dependencies: 242
-- Name: posyandu_posyandu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.posyandu_posyandu_id_seq', 1, false);


--
-- TOC entry 5574 (class 0 OID 0)
-- Dependencies: 267
-- Name: prevalensi_wilayah_prevalensi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.prevalensi_wilayah_prevalensi_id_seq', 1, false);


--
-- TOC entry 5575 (class 0 OID 0)
-- Dependencies: 235
-- Name: puskesmas_puskesmas_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.puskesmas_puskesmas_id_seq', 1, false);


--
-- TOC entry 5576 (class 0 OID 0)
-- Dependencies: 257
-- Name: rekomendasi_gizi_rekomendasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rekomendasi_gizi_rekomendasi_id_seq', 1, false);


--
-- TOC entry 5577 (class 0 OID 0)
-- Dependencies: 255
-- Name: riwayat_menu_riwayat_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.riwayat_menu_riwayat_id_seq', 1, false);


--
-- TOC entry 5578 (class 0 OID 0)
-- Dependencies: 269
-- Name: rujukan_medis_rujukan_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.rujukan_medis_rujukan_id_seq', 1, false);


--
-- TOC entry 5579 (class 0 OID 0)
-- Dependencies: 277
-- Name: sanitasi_lingkungan_sanitasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.sanitasi_lingkungan_sanitasi_id_seq', 1, false);


--
-- TOC entry 5580 (class 0 OID 0)
-- Dependencies: 275
-- Name: survey_harian_orangtua_survey_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.survey_harian_orangtua_survey_id_seq', 1, false);


--
-- TOC entry 5581 (class 0 OID 0)
-- Dependencies: 238
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_user_id_seq', 1, false);


--
-- TOC entry 5582 (class 0 OID 0)
-- Dependencies: 271
-- Name: validasi_data_validasi_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.validasi_data_validasi_id_seq', 1, false);


--
-- TOC entry 4983 (class 2606 OID 350523)
-- Name: alat_antropometri alat_antropometri_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.alat_antropometri
    ADD CONSTRAINT alat_antropometri_pkey PRIMARY KEY (alat_id);


--
-- TOC entry 5019 (class 2606 OID 350621)
-- Name: anak anak_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.anak
    ADD CONSTRAINT anak_pkey PRIMARY KEY (anak_id);


--
-- TOC entry 5076 (class 2606 OID 350819)
-- Name: assessment_balita assessment_balita_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.assessment_balita
    ADD CONSTRAINT assessment_balita_pkey PRIMARY KEY (assessment_id);


--
-- TOC entry 4977 (class 2606 OID 350504)
-- Name: cache_locks cache_locks_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache_locks
    ADD CONSTRAINT cache_locks_pkey PRIMARY KEY (key);


--
-- TOC entry 4975 (class 2606 OID 350497)
-- Name: cache cache_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cache
    ADD CONSTRAINT cache_pkey PRIMARY KEY (key);


--
-- TOC entry 5044 (class 2606 OID 350703)
-- Name: catatan_imunisasi catatan_imunisasi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.catatan_imunisasi
    ADD CONSTRAINT catatan_imunisasi_pkey PRIMARY KEY (catatan_imunisasi_id);


--
-- TOC entry 4987 (class 2606 OID 350535)
-- Name: data_keluarga data_keluarga_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.data_keluarga
    ADD CONSTRAINT data_keluarga_pkey PRIMARY KEY (keluarga_id);


--
-- TOC entry 4979 (class 2606 OID 350511)
-- Name: desa desa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.desa
    ADD CONSTRAINT desa_pkey PRIMARY KEY (desa_id);


--
-- TOC entry 5124 (class 2606 OID 351011)
-- Name: failed_jobs failed_jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 5126 (class 2606 OID 351013)
-- Name: failed_jobs failed_jobs_uuid_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.failed_jobs
    ADD CONSTRAINT failed_jobs_uuid_unique UNIQUE (uuid);


--
-- TOC entry 5081 (class 2606 OID 350833)
-- Name: faktor_risiko faktor_risiko_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.faktor_risiko
    ADD CONSTRAINT faktor_risiko_pkey PRIMARY KEY (faktor_id);


--
-- TOC entry 5042 (class 2606 OID 350692)
-- Name: imunisasi imunisasi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.imunisasi
    ADD CONSTRAINT imunisasi_pkey PRIMARY KEY (imunisasi_id);


--
-- TOC entry 5108 (class 2606 OID 350930)
-- Name: indikator_gizi indikator_gizi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indikator_gizi
    ADD CONSTRAINT indikator_gizi_pkey PRIMARY KEY (indikator_id);


--
-- TOC entry 5089 (class 2606 OID 350854)
-- Name: intervensi_tracking intervensi_tracking_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intervensi_tracking
    ADD CONSTRAINT intervensi_tracking_pkey PRIMARY KEY (intervensi_id);


--
-- TOC entry 5121 (class 2606 OID 351000)
-- Name: jobs jobs_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.jobs
    ADD CONSTRAINT jobs_pkey PRIMARY KEY (id);


--
-- TOC entry 5030 (class 2606 OID 350657)
-- Name: kader kader_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kader
    ADD CONSTRAINT kader_pkey PRIMARY KEY (kader_id);


--
-- TOC entry 5136 (class 2606 OID 351030)
-- Name: klasifikasi_ml klasifikasi_ml_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.klasifikasi_ml
    ADD CONSTRAINT klasifikasi_ml_pkey PRIMARY KEY (klasifikasi_id);


--
-- TOC entry 5052 (class 2606 OID 350730)
-- Name: menu_makanan menu_makanan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu_makanan
    ADD CONSTRAINT menu_makanan_pkey PRIMARY KEY (menu_id);


--
-- TOC entry 4973 (class 2606 OID 350490)
-- Name: migrations migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.migrations
    ADD CONSTRAINT migrations_pkey PRIMARY KEY (id);


--
-- TOC entry 5011 (class 2606 OID 350588)
-- Name: password_reset_tokens password_reset_tokens_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.password_reset_tokens
    ADD CONSTRAINT password_reset_tokens_pkey PRIMARY KEY (email);


--
-- TOC entry 5038 (class 2606 OID 350667)
-- Name: pengukuran pengukuran_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengukuran
    ADD CONSTRAINT pengukuran_pkey PRIMARY KEY (pengukuran_id);


--
-- TOC entry 4998 (class 2606 OID 350562)
-- Name: petugas_puskesmas petugas_puskesmas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.petugas_puskesmas
    ADD CONSTRAINT petugas_puskesmas_pkey PRIMARY KEY (petugas_id);


--
-- TOC entry 5072 (class 2606 OID 350782)
-- Name: posyandu_alat_antropometri posyandu_alat_antropometri_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu_alat_antropometri
    ADD CONSTRAINT posyandu_alat_antropometri_pkey PRIMARY KEY (id);


--
-- TOC entry 5017 (class 2606 OID 350608)
-- Name: posyandu posyandu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu
    ADD CONSTRAINT posyandu_pkey PRIMARY KEY (posyandu_id);


--
-- TOC entry 5094 (class 2606 OID 350879)
-- Name: prevalensi_wilayah prevalensi_wilayah_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prevalensi_wilayah
    ADD CONSTRAINT prevalensi_wilayah_pkey PRIMARY KEY (prevalensi_id);


--
-- TOC entry 4996 (class 2606 OID 350551)
-- Name: puskesmas puskesmas_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.puskesmas
    ADD CONSTRAINT puskesmas_pkey PRIMARY KEY (puskesmas_id);


--
-- TOC entry 5066 (class 2606 OID 350764)
-- Name: rekomendasi_gizi rekomendasi_gizi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rekomendasi_gizi
    ADD CONSTRAINT rekomendasi_gizi_pkey PRIMARY KEY (rekomendasi_id);


--
-- TOC entry 5057 (class 2606 OID 350742)
-- Name: riwayat_menu riwayat_menu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riwayat_menu
    ADD CONSTRAINT riwayat_menu_pkey PRIMARY KEY (riwayat_id);


--
-- TOC entry 5099 (class 2606 OID 350903)
-- Name: rujukan_medis rujukan_medis_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rujukan_medis
    ADD CONSTRAINT rujukan_medis_pkey PRIMARY KEY (rujukan_id);


--
-- TOC entry 5119 (class 2606 OID 350984)
-- Name: sanitasi_lingkungan sanitasi_lingkungan_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sanitasi_lingkungan
    ADD CONSTRAINT sanitasi_lingkungan_pkey PRIMARY KEY (sanitasi_id);


--
-- TOC entry 5014 (class 2606 OID 350595)
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- TOC entry 5113 (class 2606 OID 350959)
-- Name: survey_harian_orangtua survey_harian_orangtua_anak_id_tanggal_survey_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.survey_harian_orangtua
    ADD CONSTRAINT survey_harian_orangtua_anak_id_tanggal_survey_unique UNIQUE (anak_id, tanggal_survey);


--
-- TOC entry 5115 (class 2606 OID 350952)
-- Name: survey_harian_orangtua survey_harian_orangtua_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.survey_harian_orangtua
    ADD CONSTRAINT survey_harian_orangtua_pkey PRIMARY KEY (survey_id);


--
-- TOC entry 5074 (class 2606 OID 350794)
-- Name: posyandu_alat_antropometri unique_posyandu_alat; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu_alat_antropometri
    ADD CONSTRAINT unique_posyandu_alat UNIQUE (posyandu_id, alat_id);


--
-- TOC entry 5005 (class 2606 OID 350581)
-- Name: users users_email_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_unique UNIQUE (email);


--
-- TOC entry 5007 (class 2606 OID 350579)
-- Name: users users_nik_unique; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_nik_unique UNIQUE (nik);


--
-- TOC entry 5009 (class 2606 OID 350572)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- TOC entry 5104 (class 2606 OID 350915)
-- Name: validasi_data validasi_data_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.validasi_data
    ADD CONSTRAINT validasi_data_pkey PRIMARY KEY (validasi_id);


--
-- TOC entry 4984 (class 1259 OID 350525)
-- Name: idx_alat_antropometri_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_alat_antropometri_active ON public.alat_antropometri USING btree (is_active);


--
-- TOC entry 4985 (class 1259 OID 350524)
-- Name: idx_alat_antropometri_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_alat_antropometri_nama ON public.alat_antropometri USING btree (nama_alat);


--
-- TOC entry 5020 (class 1259 OID 350624)
-- Name: idx_anak_jenis_kelamin; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anak_jenis_kelamin ON public.anak USING btree (jenis_kelamin);


--
-- TOC entry 5021 (class 1259 OID 350625)
-- Name: idx_anak_keluarga; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anak_keluarga ON public.anak USING btree (keluarga_id);


--
-- TOC entry 5022 (class 1259 OID 350622)
-- Name: idx_anak_keluarga_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anak_keluarga_id ON public.anak USING btree (keluarga_id);


--
-- TOC entry 5023 (class 1259 OID 350623)
-- Name: idx_anak_tanggal_lahir; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_anak_tanggal_lahir ON public.anak USING btree (tanggal_lahir);


--
-- TOC entry 5077 (class 1259 OID 350820)
-- Name: idx_assessment_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_assessment_anak_id ON public.assessment_balita USING btree (anak_id);


--
-- TOC entry 5078 (class 1259 OID 350822)
-- Name: idx_assessment_kategori_risiko; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_assessment_kategori_risiko ON public.assessment_balita USING btree (kategori_risiko);


--
-- TOC entry 5079 (class 1259 OID 350821)
-- Name: idx_assessment_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_assessment_tanggal ON public.assessment_balita USING btree (tanggal_assessment);


--
-- TOC entry 5045 (class 1259 OID 350719)
-- Name: idx_catatan_imunisasi_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_catatan_imunisasi_anak_id ON public.catatan_imunisasi USING btree (anak_id);


--
-- TOC entry 5046 (class 1259 OID 350720)
-- Name: idx_catatan_imunisasi_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_catatan_imunisasi_tanggal ON public.catatan_imunisasi USING btree (tanggal_pemberian);


--
-- TOC entry 4988 (class 1259 OID 350541)
-- Name: idx_data_keluarga_coordinates; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_coordinates ON public.data_keluarga USING btree (latitude, longitude);


--
-- TOC entry 4989 (class 1259 OID 350538)
-- Name: idx_data_keluarga_desa_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_desa_id ON public.data_keluarga USING btree (desa_id);


--
-- TOC entry 4990 (class 1259 OID 350539)
-- Name: idx_data_keluarga_no_kk; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_no_kk ON public.data_keluarga USING btree (no_kk);


--
-- TOC entry 4991 (class 1259 OID 350536)
-- Name: idx_data_keluarga_posyandu_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_posyandu_id ON public.data_keluarga USING btree (posyandu_id);


--
-- TOC entry 4992 (class 1259 OID 350537)
-- Name: idx_data_keluarga_puskesmas_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_puskesmas_id ON public.data_keluarga USING btree (puskesmas_id);


--
-- TOC entry 4993 (class 1259 OID 350540)
-- Name: idx_data_keluarga_rt_rw; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_data_keluarga_rt_rw ON public.data_keluarga USING btree (rt, rw);


--
-- TOC entry 4980 (class 1259 OID 350512)
-- Name: idx_desa_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_desa_nama ON public.desa USING btree (nama_desa);


--
-- TOC entry 4981 (class 1259 OID 350513)
-- Name: idx_desa_puskesmas_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_desa_puskesmas_id ON public.desa USING btree (puskesmas_id);


--
-- TOC entry 5082 (class 1259 OID 350835)
-- Name: idx_faktor_risiko_aktif; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_faktor_risiko_aktif ON public.faktor_risiko USING btree (aktif);


--
-- TOC entry 5083 (class 1259 OID 350834)
-- Name: idx_faktor_risiko_kategori; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_faktor_risiko_kategori ON public.faktor_risiko USING btree (kategori);


--
-- TOC entry 5084 (class 1259 OID 350836)
-- Name: idx_faktor_risiko_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_faktor_risiko_nama ON public.faktor_risiko USING btree (nama_faktor);


--
-- TOC entry 5039 (class 1259 OID 350693)
-- Name: idx_imunisasi_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_imunisasi_nama ON public.imunisasi USING btree (nama_imunisasi);


--
-- TOC entry 5040 (class 1259 OID 350694)
-- Name: idx_imunisasi_usia; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_imunisasi_usia ON public.imunisasi USING btree (usia_rekomendasi);


--
-- TOC entry 5105 (class 1259 OID 350936)
-- Name: idx_indikator_gizi_anak_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_indikator_gizi_anak_tanggal ON public.indikator_gizi USING btree (anak_id, tanggal_pencatatan);


--
-- TOC entry 5106 (class 1259 OID 350937)
-- Name: idx_indikator_gizi_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_indikator_gizi_tanggal ON public.indikator_gizi USING btree (tanggal_pencatatan);


--
-- TOC entry 5085 (class 1259 OID 350870)
-- Name: idx_intervensi_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_intervensi_anak_id ON public.intervensi_tracking USING btree (anak_id);


--
-- TOC entry 5086 (class 1259 OID 350871)
-- Name: idx_intervensi_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_intervensi_status ON public.intervensi_tracking USING btree (status_intervensi);


--
-- TOC entry 5087 (class 1259 OID 350872)
-- Name: idx_intervensi_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_intervensi_tanggal ON public.intervensi_tracking USING btree (tanggal_intervensi);


--
-- TOC entry 5024 (class 1259 OID 350653)
-- Name: idx_kader_desa_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_kader_desa_id ON public.kader USING btree (desa_id);


--
-- TOC entry 5025 (class 1259 OID 350654)
-- Name: idx_kader_posyandu_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_kader_posyandu_id ON public.kader USING btree (posyandu_id);


--
-- TOC entry 5026 (class 1259 OID 350652)
-- Name: idx_kader_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_kader_status ON public.kader USING btree (status_kader);


--
-- TOC entry 5027 (class 1259 OID 350655)
-- Name: idx_kader_tanggal_sk; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_kader_tanggal_sk ON public.kader USING btree (tanggal_sk);


--
-- TOC entry 5028 (class 1259 OID 350651)
-- Name: idx_kader_tipe; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_kader_tipe ON public.kader USING btree (tipe_kader);


--
-- TOC entry 4994 (class 1259 OID 350542)
-- Name: idx_keluarga_posyandu; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_keluarga_posyandu ON public.data_keluarga USING btree (posyandu_id);


--
-- TOC entry 5127 (class 1259 OID 351053)
-- Name: idx_klasifikasi_active; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_active ON public.klasifikasi_ml USING btree (is_active);


--
-- TOC entry 5128 (class 1259 OID 351046)
-- Name: idx_klasifikasi_anak_timestamp; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_anak_timestamp ON public.klasifikasi_ml USING btree (anak_id, analysis_timestamp);


--
-- TOC entry 5129 (class 1259 OID 351047)
-- Name: idx_klasifikasi_pengukuran; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_pengukuran ON public.klasifikasi_ml USING btree (pengukuran_id);


--
-- TOC entry 5130 (class 1259 OID 351051)
-- Name: idx_klasifikasi_risk_level; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_risk_level ON public.klasifikasi_ml USING btree (risk_level);


--
-- TOC entry 5131 (class 1259 OID 351052)
-- Name: idx_klasifikasi_timestamp; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_timestamp ON public.klasifikasi_ml USING btree (analysis_timestamp);


--
-- TOC entry 5132 (class 1259 OID 351048)
-- Name: idx_klasifikasi_type; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_type ON public.klasifikasi_ml USING btree (analysis_type);


--
-- TOC entry 5133 (class 1259 OID 351049)
-- Name: idx_klasifikasi_xgb_gizi; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_xgb_gizi ON public.klasifikasi_ml USING btree (xgb_gizi_status);


--
-- TOC entry 5134 (class 1259 OID 351050)
-- Name: idx_klasifikasi_xgb_stunting; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_klasifikasi_xgb_stunting ON public.klasifikasi_ml USING btree (xgb_stunting_status);


--
-- TOC entry 5047 (class 1259 OID 350734)
-- Name: idx_menu_makanan_aktif; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_makanan_aktif ON public.menu_makanan USING btree (aktif);


--
-- TOC entry 5048 (class 1259 OID 350731)
-- Name: idx_menu_makanan_nama; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_makanan_nama ON public.menu_makanan USING btree (nama_menu);


--
-- TOC entry 5049 (class 1259 OID 350733)
-- Name: idx_menu_makanan_status_gizi; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_makanan_status_gizi ON public.menu_makanan USING btree (status_gizi);


--
-- TOC entry 5050 (class 1259 OID 350732)
-- Name: idx_menu_makanan_waktu; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_menu_makanan_waktu ON public.menu_makanan USING btree (waktu_makan);


--
-- TOC entry 5031 (class 1259 OID 350678)
-- Name: idx_pengukuran_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_anak_id ON public.pengukuran USING btree (anak_id);


--
-- TOC entry 5032 (class 1259 OID 350683)
-- Name: idx_pengukuran_anak_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_anak_tanggal ON public.pengukuran USING btree (anak_id, tanggal_pengukuran);


--
-- TOC entry 5033 (class 1259 OID 350682)
-- Name: idx_pengukuran_petugas_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_petugas_id ON public.pengukuran USING btree (petugas_id);


--
-- TOC entry 5034 (class 1259 OID 350681)
-- Name: idx_pengukuran_status_gizi; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_status_gizi ON public.pengukuran USING btree (status_gizi);


--
-- TOC entry 5035 (class 1259 OID 350680)
-- Name: idx_pengukuran_status_stunting; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_status_stunting ON public.pengukuran USING btree (status_stunting);


--
-- TOC entry 5036 (class 1259 OID 350679)
-- Name: idx_pengukuran_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_pengukuran_tanggal ON public.pengukuran USING btree (tanggal_pengukuran);


--
-- TOC entry 5067 (class 1259 OID 350796)
-- Name: idx_posyandu_alat_alat_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_posyandu_alat_alat_id ON public.posyandu_alat_antropometri USING btree (alat_id);


--
-- TOC entry 5068 (class 1259 OID 350798)
-- Name: idx_posyandu_alat_kondisi; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_posyandu_alat_kondisi ON public.posyandu_alat_antropometri USING btree (kondisi);


--
-- TOC entry 5069 (class 1259 OID 350795)
-- Name: idx_posyandu_alat_posyandu_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_posyandu_alat_posyandu_id ON public.posyandu_alat_antropometri USING btree (posyandu_id);


--
-- TOC entry 5070 (class 1259 OID 350797)
-- Name: idx_posyandu_alat_tersedia; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_posyandu_alat_tersedia ON public.posyandu_alat_antropometri USING btree (tersedia);


--
-- TOC entry 5090 (class 1259 OID 350890)
-- Name: idx_prevalensi_desa_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_prevalensi_desa_id ON public.prevalensi_wilayah USING btree (desa_id);


--
-- TOC entry 5091 (class 1259 OID 350891)
-- Name: idx_prevalensi_periode; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_prevalensi_periode ON public.prevalensi_wilayah USING btree (periode_bulan);


--
-- TOC entry 5092 (class 1259 OID 350892)
-- Name: idx_prevalensi_puskesmas_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_prevalensi_puskesmas_id ON public.prevalensi_wilayah USING btree (puskesmas_id);


--
-- TOC entry 5058 (class 1259 OID 350765)
-- Name: idx_rekomendasi_gizi_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_anak_id ON public.rekomendasi_gizi USING btree (anak_id);


--
-- TOC entry 5059 (class 1259 OID 350771)
-- Name: idx_rekomendasi_gizi_menu_camilan; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_menu_camilan ON public.rekomendasi_gizi USING btree (menu_camilan);


--
-- TOC entry 5060 (class 1259 OID 350770)
-- Name: idx_rekomendasi_gizi_menu_makan_malam; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_menu_makan_malam ON public.rekomendasi_gizi USING btree (menu_makan_malam);


--
-- TOC entry 5061 (class 1259 OID 350769)
-- Name: idx_rekomendasi_gizi_menu_makan_siang; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_menu_makan_siang ON public.rekomendasi_gizi USING btree (menu_makan_siang);


--
-- TOC entry 5062 (class 1259 OID 350768)
-- Name: idx_rekomendasi_gizi_menu_sarapan; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_menu_sarapan ON public.rekomendasi_gizi USING btree (menu_sarapan);


--
-- TOC entry 5063 (class 1259 OID 350766)
-- Name: idx_rekomendasi_gizi_pengukuran_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_pengukuran_id ON public.rekomendasi_gizi USING btree (pengukuran_id);


--
-- TOC entry 5064 (class 1259 OID 350767)
-- Name: idx_rekomendasi_gizi_waktu; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rekomendasi_gizi_waktu ON public.rekomendasi_gizi USING btree (waktu_rekomendasi);


--
-- TOC entry 5053 (class 1259 OID 350753)
-- Name: idx_riwayat_menu_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_riwayat_menu_anak_id ON public.riwayat_menu USING btree (anak_id);


--
-- TOC entry 5054 (class 1259 OID 350754)
-- Name: idx_riwayat_menu_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_riwayat_menu_tanggal ON public.riwayat_menu USING btree (tanggal);


--
-- TOC entry 5055 (class 1259 OID 350755)
-- Name: idx_riwayat_menu_waktu; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_riwayat_menu_waktu ON public.riwayat_menu USING btree (waktu_makan);


--
-- TOC entry 5095 (class 1259 OID 350904)
-- Name: idx_rujukan_anak_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rujukan_anak_id ON public.rujukan_medis USING btree (anak_id);


--
-- TOC entry 5096 (class 1259 OID 350905)
-- Name: idx_rujukan_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rujukan_status ON public.rujukan_medis USING btree (status_rujukan);


--
-- TOC entry 5097 (class 1259 OID 350906)
-- Name: idx_rujukan_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_rujukan_tanggal ON public.rujukan_medis USING btree (tanggal_rujukan);


--
-- TOC entry 5116 (class 1259 OID 350990)
-- Name: idx_sanitasi_keluarga_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sanitasi_keluarga_tanggal ON public.sanitasi_lingkungan USING btree (keluarga_id, tanggal_assessment);


--
-- TOC entry 5117 (class 1259 OID 350991)
-- Name: idx_sanitasi_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_sanitasi_tanggal ON public.sanitasi_lingkungan USING btree (tanggal_assessment);


--
-- TOC entry 5109 (class 1259 OID 350960)
-- Name: idx_survey_harian_anak_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_survey_harian_anak_tanggal ON public.survey_harian_orangtua USING btree (anak_id, tanggal_survey);


--
-- TOC entry 5110 (class 1259 OID 350961)
-- Name: idx_survey_harian_penyakit; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_survey_harian_penyakit ON public.survey_harian_orangtua USING btree (penyakit);


--
-- TOC entry 5111 (class 1259 OID 350962)
-- Name: idx_survey_harian_tanggal; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_survey_harian_tanggal ON public.survey_harian_orangtua USING btree (tanggal_survey);


--
-- TOC entry 4999 (class 1259 OID 350574)
-- Name: idx_users_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_email ON public.users USING btree (email);


--
-- TOC entry 5000 (class 1259 OID 350576)
-- Name: idx_users_keluarga_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_keluarga_id ON public.users USING btree (keluarga_id);


--
-- TOC entry 5001 (class 1259 OID 350573)
-- Name: idx_users_nik; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_nik ON public.users USING btree (nik);


--
-- TOC entry 5002 (class 1259 OID 350577)
-- Name: idx_users_puskesmas_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_puskesmas_id ON public.users USING btree (puskesmas_id);


--
-- TOC entry 5003 (class 1259 OID 350575)
-- Name: idx_users_role; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_users_role ON public.users USING btree (role);


--
-- TOC entry 5100 (class 1259 OID 350916)
-- Name: idx_validasi_pengukuran_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_validasi_pengukuran_id ON public.validasi_data USING btree (pengukuran_id);


--
-- TOC entry 5101 (class 1259 OID 350917)
-- Name: idx_validasi_status; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_validasi_status ON public.validasi_data USING btree (status_validasi);


--
-- TOC entry 5102 (class 1259 OID 350918)
-- Name: idx_validasi_tanggal_submit; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_validasi_tanggal_submit ON public.validasi_data USING btree (tanggal_submit);


--
-- TOC entry 5122 (class 1259 OID 351001)
-- Name: jobs_queue_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX jobs_queue_index ON public.jobs USING btree (queue);


--
-- TOC entry 5012 (class 1259 OID 350597)
-- Name: sessions_last_activity_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_last_activity_index ON public.sessions USING btree (last_activity);


--
-- TOC entry 5015 (class 1259 OID 350596)
-- Name: sessions_user_id_index; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX sessions_user_id_index ON public.sessions USING btree (user_id);


--
-- TOC entry 5142 (class 2606 OID 350704)
-- Name: catatan_imunisasi catatan_imunisasi_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.catatan_imunisasi
    ADD CONSTRAINT catatan_imunisasi_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5143 (class 2606 OID 350709)
-- Name: catatan_imunisasi catatan_imunisasi_imunisasi_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.catatan_imunisasi
    ADD CONSTRAINT catatan_imunisasi_imunisasi_id_foreign FOREIGN KEY (imunisasi_id) REFERENCES public.imunisasi(imunisasi_id) ON DELETE SET NULL;


--
-- TOC entry 5144 (class 2606 OID 350714)
-- Name: catatan_imunisasi catatan_imunisasi_petugas_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.catatan_imunisasi
    ADD CONSTRAINT catatan_imunisasi_petugas_id_foreign FOREIGN KEY (petugas_id) REFERENCES public.users(user_id) ON DELETE SET NULL;


--
-- TOC entry 5154 (class 2606 OID 350931)
-- Name: indikator_gizi indikator_gizi_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.indikator_gizi
    ADD CONSTRAINT indikator_gizi_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5149 (class 2606 OID 350855)
-- Name: intervensi_tracking intervensi_tracking_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intervensi_tracking
    ADD CONSTRAINT intervensi_tracking_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5150 (class 2606 OID 350860)
-- Name: intervensi_tracking intervensi_tracking_assessment_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intervensi_tracking
    ADD CONSTRAINT intervensi_tracking_assessment_id_foreign FOREIGN KEY (assessment_id) REFERENCES public.assessment_balita(assessment_id) ON DELETE CASCADE;


--
-- TOC entry 5151 (class 2606 OID 350865)
-- Name: intervensi_tracking intervensi_tracking_petugas_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.intervensi_tracking
    ADD CONSTRAINT intervensi_tracking_petugas_id_foreign FOREIGN KEY (petugas_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 5137 (class 2606 OID 350641)
-- Name: kader kader_desa_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kader
    ADD CONSTRAINT kader_desa_id_foreign FOREIGN KEY (desa_id) REFERENCES public.desa(desa_id) ON DELETE CASCADE;


--
-- TOC entry 5138 (class 2606 OID 350636)
-- Name: kader kader_kader_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kader
    ADD CONSTRAINT kader_kader_id_foreign FOREIGN KEY (kader_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 5139 (class 2606 OID 350646)
-- Name: kader kader_posyandu_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.kader
    ADD CONSTRAINT kader_posyandu_id_foreign FOREIGN KEY (posyandu_id) REFERENCES public.posyandu(posyandu_id) ON DELETE CASCADE;


--
-- TOC entry 5157 (class 2606 OID 351031)
-- Name: klasifikasi_ml klasifikasi_ml_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.klasifikasi_ml
    ADD CONSTRAINT klasifikasi_ml_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5158 (class 2606 OID 351036)
-- Name: klasifikasi_ml klasifikasi_ml_pengukuran_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.klasifikasi_ml
    ADD CONSTRAINT klasifikasi_ml_pengukuran_id_foreign FOREIGN KEY (pengukuran_id) REFERENCES public.pengukuran(pengukuran_id) ON DELETE SET NULL;


--
-- TOC entry 5159 (class 2606 OID 351041)
-- Name: klasifikasi_ml klasifikasi_ml_petugas_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.klasifikasi_ml
    ADD CONSTRAINT klasifikasi_ml_petugas_id_foreign FOREIGN KEY (petugas_id) REFERENCES public.users(user_id) ON DELETE SET NULL;


--
-- TOC entry 5140 (class 2606 OID 350668)
-- Name: pengukuran pengukuran_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengukuran
    ADD CONSTRAINT pengukuran_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5141 (class 2606 OID 350673)
-- Name: pengukuran pengukuran_petugas_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.pengukuran
    ADD CONSTRAINT pengukuran_petugas_id_foreign FOREIGN KEY (petugas_id) REFERENCES public.users(user_id) ON DELETE CASCADE;


--
-- TOC entry 5147 (class 2606 OID 350788)
-- Name: posyandu_alat_antropometri posyandu_alat_antropometri_alat_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu_alat_antropometri
    ADD CONSTRAINT posyandu_alat_antropometri_alat_id_foreign FOREIGN KEY (alat_id) REFERENCES public.alat_antropometri(alat_id) ON DELETE CASCADE;


--
-- TOC entry 5148 (class 2606 OID 350783)
-- Name: posyandu_alat_antropometri posyandu_alat_antropometri_posyandu_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.posyandu_alat_antropometri
    ADD CONSTRAINT posyandu_alat_antropometri_posyandu_id_foreign FOREIGN KEY (posyandu_id) REFERENCES public.posyandu(posyandu_id) ON DELETE CASCADE;


--
-- TOC entry 5152 (class 2606 OID 350880)
-- Name: prevalensi_wilayah prevalensi_wilayah_desa_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prevalensi_wilayah
    ADD CONSTRAINT prevalensi_wilayah_desa_id_foreign FOREIGN KEY (desa_id) REFERENCES public.desa(desa_id) ON DELETE CASCADE;


--
-- TOC entry 5153 (class 2606 OID 350885)
-- Name: prevalensi_wilayah prevalensi_wilayah_puskesmas_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.prevalensi_wilayah
    ADD CONSTRAINT prevalensi_wilayah_puskesmas_id_foreign FOREIGN KEY (puskesmas_id) REFERENCES public.puskesmas(puskesmas_id) ON DELETE CASCADE;


--
-- TOC entry 5145 (class 2606 OID 350743)
-- Name: riwayat_menu riwayat_menu_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riwayat_menu
    ADD CONSTRAINT riwayat_menu_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


--
-- TOC entry 5146 (class 2606 OID 350748)
-- Name: riwayat_menu riwayat_menu_menu_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.riwayat_menu
    ADD CONSTRAINT riwayat_menu_menu_id_foreign FOREIGN KEY (menu_id) REFERENCES public.menu_makanan(menu_id) ON DELETE SET NULL;


--
-- TOC entry 5156 (class 2606 OID 350985)
-- Name: sanitasi_lingkungan sanitasi_lingkungan_keluarga_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.sanitasi_lingkungan
    ADD CONSTRAINT sanitasi_lingkungan_keluarga_id_foreign FOREIGN KEY (keluarga_id) REFERENCES public.data_keluarga(keluarga_id) ON DELETE CASCADE;


--
-- TOC entry 5155 (class 2606 OID 350953)
-- Name: survey_harian_orangtua survey_harian_orangtua_anak_id_foreign; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.survey_harian_orangtua
    ADD CONSTRAINT survey_harian_orangtua_anak_id_foreign FOREIGN KEY (anak_id) REFERENCES public.anak(anak_id) ON DELETE CASCADE;


-- Completed on 2025-08-24 19:32:41

--
-- PostgreSQL database dump complete
--

