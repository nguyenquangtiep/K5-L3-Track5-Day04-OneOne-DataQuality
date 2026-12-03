-- dq_rules.sql · CaseCo · quy tắc chất lượng cho CDE · BẢN NHÁP, chưa phê duyệt
-- SQLite, chỉ đọc (chỉ SELECT). Mỗi câu trả về đúng MỘT số = số dòng vi phạm.
-- Phạm vi: toàn bộ tập dữ liệu được nạp vào bảng chuyen_di và thanh_toan.
-- Không câu nào dùng tham số ngày. Không câu nào cần :ngay_trich (xem ghi chú R04, R12 trong quy-tac-cde.md).
-- Viết để chạy đúng cả khi CSV được nạp có kiểu số lẫn khi nạp toàn TEXT (ô trống = chuỗi rỗng):
--   NULLIF(TRIM(x), '') coi ô trống như NULL, CAST(... AS REAL) trước khi so sánh số.
-- "Chuyến hoàn thành" = trang_thai sau chuẩn hoá (chữ thường, khoảng trắng thành _) bằng hoan_thanh,
--   để lỗi gõ (bắt ở R03) không làm chuyến lọt khỏi các quy tắc khác.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND NULLIF(TRIM(gia_cuoc_vnd), '') IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Hợp lệ theo kiểu lưu trữ (typeof), không dựa vào CAST vì CAST nhận cả chuỗi sai định dạng
-- (vd '74.000' thành 74, '5.' thành 5, '.' thành 0):
--   integer: >= 0
--   real   : >= 0 và không có phần lẻ (cột số thực do công cụ nạp sinh ra, vd 74000.0)
--   text   : chỉ gồm chữ số, không có số 0 đứng đầu (trừ chính '0')
-- Ngoài ra giá bằng 0 phải có mã khuyến mãi. Chuyến miễn phí có mã khuyến mãi là hợp lệ.
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND NULLIF(TRIM(gia_cuoc_vnd), '') IS NOT NULL
  AND (
        NOT (
             (typeof(gia_cuoc_vnd) = 'integer' AND gia_cuoc_vnd >= 0)
          OR (typeof(gia_cuoc_vnd) = 'real' AND gia_cuoc_vnd >= 0
              AND gia_cuoc_vnd = CAST(gia_cuoc_vnd AS INTEGER))
          OR (typeof(gia_cuoc_vnd) = 'text'
              AND TRIM(gia_cuoc_vnd) NOT GLOB '*[^0-9]*'
              AND TRIM(gia_cuoc_vnd) NOT GLOB '0?*')
        )
     OR (CAST(TRIM(gia_cuoc_vnd) AS REAL) = 0 AND COALESCE(TRIM(ma_khuyen_mai), '') = '')
  );

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE COALESCE(trang_thai, '') NOT IN ('hoan_thanh', 'huy');

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Mốc "đọc được" = có giá trị, julianday đọc được, và viết lại bằng strftime vẫn ra đúng chuỗi gốc
-- dạng 'YYYY-MM-DD HH:MM' hoặc 'YYYY-MM-DD HH:MM:SS' (loại ngày ảo như 2026-02-30 bị tự đẩy sang tháng sau).
-- Mọi trạng thái: dat_luc và ghi_nhan_luc phải đọc được, nếu không thì không kiểm được vòng đời, tính vi phạm.
-- hoan_thanh: ket_thuc_luc phải đọc được, dat_luc <= ket_thuc_luc <= ghi_nhan_luc.
-- huy: không có ket_thuc_luc và không có gia_cuoc_vnd.
-- Dòng có trang_thai ngoài danh mục do R03 bắt, không tính ở đây.
WITH moc AS (
  SELECT REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') AS tt,
         CASE WHEN TRIM(dat_luc) IN (strftime('%Y-%m-%d %H:%M', TRIM(dat_luc)),
                                     strftime('%Y-%m-%d %H:%M:%S', TRIM(dat_luc)))
              THEN julianday(TRIM(dat_luc)) END AS jd_dat,
         CASE WHEN TRIM(ket_thuc_luc) IN (strftime('%Y-%m-%d %H:%M', TRIM(ket_thuc_luc)),
                                          strftime('%Y-%m-%d %H:%M:%S', TRIM(ket_thuc_luc)))
              THEN julianday(TRIM(ket_thuc_luc)) END AS jd_ket,
         CASE WHEN TRIM(ghi_nhan_luc) IN (strftime('%Y-%m-%d %H:%M', TRIM(ghi_nhan_luc)),
                                          strftime('%Y-%m-%d %H:%M:%S', TRIM(ghi_nhan_luc)))
              THEN julianday(TRIM(ghi_nhan_luc)) END AS jd_ghi,
         NULLIF(TRIM(ket_thuc_luc), '') AS ket_raw,
         NULLIF(TRIM(gia_cuoc_vnd), '') AS gia_raw
  FROM chuyen_di
)
SELECT COUNT(*) AS so_dong_vi_pham
FROM moc
WHERE tt IN ('hoan_thanh', 'huy')
  AND (
        jd_dat IS NULL
     OR jd_ghi IS NULL
     OR (tt = 'hoan_thanh' AND (jd_ket IS NULL OR jd_ket < jd_dat OR jd_ghi < jd_ket))
     OR (tt = 'huy' AND (ket_raw IS NOT NULL OR gia_raw IS NOT NULL))
  );

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND NULLIF(TRIM(tai_xe_id), '') IS NULL;

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
-- Định dạng TX + 4 chữ số (hậu tố -B không hợp lệ) là giả định bài lab, người học đã duyệt. GLOB khớp toàn chuỗi.
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE NULLIF(TRIM(tai_xe_id), '') IS NOT NULL
  AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- DQ-R07 | Hợp lệ | chuyen_di.kenh
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE COALESCE(kenh, '') NOT IN ('ung_dung', 'doanh_nghiep', 'doi_tac');

-- DQ-R08 | Nhất quán | chuyen_di.kenh
-- kenh sau chuẩn hoá bằng doi_tac khi và chỉ khi doi_tac_id có giá trị.
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE (REPLACE(LOWER(TRIM(kenh)), ' ', '_') = 'doi_tac'
       AND NULLIF(TRIM(doi_tac_id), '') IS NULL)
   OR (COALESCE(REPLACE(LOWER(TRIM(kenh)), ' ', '_'), '') <> 'doi_tac'
       AND NULLIF(TRIM(doi_tac_id), '') IS NOT NULL);

-- DQ-R09 | Hợp lệ | thanh_toan.don_vi
SELECT COUNT(*) AS so_dong_vi_pham
FROM thanh_toan
WHERE COALESCE(don_vi, '') <> 'VND';

-- DQ-R10 | Chính xác | thanh_toan.so_tien
-- Đơn vị đếm: chuyến. Phạm vi: chuyến hoàn thành có ít nhất một thanh toán thanh_cong.
-- Gộp theo chuyen_id ở cả hai bảng: dòng trùng y hệt ở chuyen_di không bị đếm hai lần,
-- nhiều thanh toán cho một chuyến được cộng lại rồi mới so.
-- Quy đổi: VND x 1, nghin_VND x 1000. Vi phạm khi: giá trống, các dòng trùng có giá khác nhau,
-- có thanh toán thiếu số tiền hoặc đơn vị không quy đổi được, hoặc tổng quy đổi khác giá (dung sai 0 VND).
WITH chuyen AS (
  SELECT chuyen_id,
         MAX(CAST(NULLIF(TRIM(gia_cuoc_vnd), '') AS REAL)) AS gia,
         COUNT(DISTINCT COALESCE(CAST(NULLIF(TRIM(gia_cuoc_vnd), '') AS REAL), 'trong')) AS so_gia_khac_nhau,
         SUM(NULLIF(TRIM(gia_cuoc_vnd), '') IS NULL) AS so_gia_trong
  FROM chuyen_di
  WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  GROUP BY chuyen_id
),
tien AS (
  SELECT chuyen_id,
         SUM(CAST(NULLIF(TRIM(so_tien), '') AS REAL)
             * CASE don_vi WHEN 'VND' THEN 1 WHEN 'nghin_VND' THEN 1000 END) AS tong_vnd,
         SUM(NULLIF(TRIM(so_tien), '') IS NULL
             OR don_vi IS NULL
             OR don_vi NOT IN ('VND', 'nghin_VND')) AS so_dong_khong_quy_doi
  FROM thanh_toan
  WHERE trang_thai = 'thanh_cong'
  GROUP BY chuyen_id
)
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen AS c
JOIN tien AS t ON t.chuyen_id = c.chuyen_id
WHERE c.so_gia_trong > 0
   OR c.so_gia_khac_nhau > 1
   OR t.so_dong_khong_quy_doi > 0
   OR t.tong_vnd IS NOT c.gia;

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
-- Số dòng thừa = số dòng có mã trừ số mã khác nhau.
SELECT COUNT(NULLIF(TRIM(chuyen_id), '')) - COUNT(DISTINCT NULLIF(TRIM(chuyen_id), '')) AS so_dong_vi_pham
FROM chuyen_di;

-- DQ-R12 | Kịp thời | chuyen_di.gia_cuoc_vnd
-- Độ trễ ghi nhận = ghi_nhan_luc trừ ket_thuc_luc (chuyến không có ket_thuc_luc thì trừ dat_luc).
-- Đây là độ trễ của DỮ LIỆU, không phải SLA khoanh vùng sự cố.
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE (julianday(ghi_nhan_luc)
       - julianday(COALESCE(NULLIF(TRIM(ket_thuc_luc), ''), dat_luc))) * 24 > 2;
