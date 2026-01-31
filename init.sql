-- 1. Chuyển vào Database con (Nơi chứa user student)
ALTER SESSION SET CONTAINER = XEPDB1;

-- 2. QUAN TRỌNG: Chuyển quyền sở hữu sang 'student'
-- Nếu không có dòng này, bảng sẽ thuộc về 'SYS' và Java không lấy được dữ liệu.
ALTER SESSION SET CURRENT_SCHEMA = student;

-- =========================
-- BẮT ĐẦU TẠO BẢNG
-- =========================

-- 1. TUA SACH
CREATE TABLE TuaSach (
    ma_tuasach NUMBER PRIMARY KEY,
    tuasach    VARCHAR2(200) NOT NULL,
    tacgia     VARCHAR2(200) NOT NULL,
    tomtat     CLOB
);

-- 2. DAU SACH
CREATE TABLE DauSach (
    isbn        VARCHAR2(20) PRIMARY KEY,
    ma_tuasach  NUMBER NOT NULL,
    ngonngu     VARCHAR2(50),
    bia         VARCHAR2(50),
    trangthai   CHAR(1) DEFAULT 'Y',
    CONSTRAINT fk_dausach_tuasach
        FOREIGN KEY (ma_tuasach) REFERENCES TuaSach(ma_tuasach)
);

-- 3. CUON SACH
CREATE TABLE CuonSach (
    ma_cuonsach NUMBER PRIMARY KEY,
    isbn        VARCHAR2(20) NOT NULL,
    tinhtrang   CHAR(1) DEFAULT 'Y',
    CONSTRAINT fk_cuonsach_dausach
        FOREIGN KEY (isbn) REFERENCES DauSach(isbn)
);

-- 4. DOC GIA
CREATE TABLE DocGia (
    ma_docgia NUMBER PRIMARY KEY,
    ho        VARCHAR2(50),
    tenlot    VARCHAR2(50),
    ten       VARCHAR2(50),
    diachi    VARCHAR2(200),
    dienthoai VARCHAR2(20),
    han_sd    DATE
);

-- 5. NGUOI LON
CREATE TABLE NguoiLon (
    ma_docgia NUMBER PRIMARY KEY,
    CONSTRAINT fk_nguoilon_docgia
        FOREIGN KEY (ma_docgia) REFERENCES DocGia(ma_docgia)
);

-- 6. TRE EM
CREATE TABLE TreEm (
    ma_docgia NUMBER PRIMARY KEY,
    ma_docgia_nguoilon NUMBER NOT NULL,
    ngaysinh DATE NOT NULL,
    CONSTRAINT fk_treem_docgia
        FOREIGN KEY (ma_docgia) REFERENCES DocGia(ma_docgia),
    CONSTRAINT fk_treem_nguoilon
        FOREIGN KEY (ma_docgia_nguoilon) REFERENCES NguoiLon(ma_docgia)
);

-- 7. MUON
CREATE TABLE Muon (
    ma_docgia   NUMBER,
    ma_cuonsach NUMBER,
    ngaygio_muon DATE DEFAULT SYSDATE,
    ngay_hethan  DATE,
    CONSTRAINT pk_muon PRIMARY KEY (ma_docgia, ma_cuonsach),
    CONSTRAINT fk_muon_docgia
        FOREIGN KEY (ma_docgia) REFERENCES DocGia(ma_docgia),
    CONSTRAINT fk_muon_cuonsach
        FOREIGN KEY (ma_cuonsach) REFERENCES CuonSach(ma_cuonsach)
);

-- 8. QUA TRINH MUON
CREATE TABLE QuaTrinhMuon (
    ma_docgia   NUMBER,
    ma_cuonsach NUMBER,
    ngaygio_muon DATE,
    ngay_hethan  DATE,
    ngaygio_tra  DATE,
    tien_muon    NUMBER(10,2),
    tien_datra   NUMBER(10,2),
    CONSTRAINT pk_qtmuon PRIMARY KEY (ma_docgia, ma_cuonsach, ngaygio_muon)
);

-- 9. DANG KY
CREATE TABLE DangKy (
    isbn        VARCHAR2(20),
    ma_docgia   NUMBER,
    ngaygio_dk  DATE DEFAULT SYSDATE,
    ghichu      VARCHAR2(200),
    CONSTRAINT pk_dangky PRIMARY KEY (isbn, ma_docgia),
    CONSTRAINT fk_dangky_dausach
        FOREIGN KEY (isbn) REFERENCES DauSach(isbn),
    CONSTRAINT fk_dangky_docgia
        FOREIGN KEY (ma_docgia) REFERENCES DocGia(ma_docgia)
);

COMMIT;