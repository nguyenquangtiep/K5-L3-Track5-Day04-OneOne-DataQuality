
# Skill-off – Chặng 1: Chỉ hướng dẫn

- Phiên chạy: Skill-off-C1
- Công cụ: Claude web
- Model: Opus 5.5
- Skill: caseco-dq-profile
- Dữ liệu: chuyen_di_tuan48.csv và thanh_toan_tuan48.csv
- Phương pháp: Chỉ sử dụng hướng dẫn, không chạy script.

## Prompt

Kiểm tra chất lượng dữ liệu tuần này giúp tôi. Chỉ sử dụng hướng dẫn trong Skill, không chạy script hoặc viết mã để đếm và phân loại lỗi.

## Đầu ra gốc của Claude
# Báo cáo chất lượng dữ liệu tuần 48 (23–29/11/2026)

> Kiểm tra theo hướng dẫn của Skill `caseco-dq-profile`, bằng cách đọc trực tiếp hai file, không chạy script hay viết mã.
> Số dòng là số dòng trong file, tính cả dòng tiêu đề là dòng 1.
> Nguồn: `chuyen_di_tuan48.csv`, `thanh_toan_tuan48.csv`.

## 1. Tóm tắt

**Bảng chuyến đi:**

- Tổng số bản ghi: 363
- Số bản ghi có lỗi: 20 (22 lượt vi phạm, vì 2 bản ghi vi phạm hai chiều cùng lúc)
- Số bản ghi nghi vấn: 42 (44 lượt nghi vấn)
- Số bản ghi sạch: 301

**Bảng thanh toán:**

- Tổng số bản ghi: 322
- Số bản ghi có lỗi: 7
- Số bản ghi nghi vấn: 15
- Số bản ghi sạch: 300

**Điểm cần chú ý nhất:** 18 trong số 42 bản ghi nghi vấn về kịp thời đều là chuyến kết thúc ngày 25/11. Có thể pipeline gặp sự cố trong ngày đó.

## 2. Thống kê theo chiều chất lượng (tính theo lượt vi phạm)

| Chiều | Chuyến đi: lỗi | Chuyến đi: nghi vấn | Thanh toán: lỗi | Thanh toán: nghi vấn |
|---|---|---|---|---|
| Chính xác | 2 | 4 | 2 | 0 |
| Đầy đủ | 6 | 6 | 0 | 0 |
| Nhất quán | 9 (4 trong bản ghi + 5 lệch giữa hai bảng) | 0 | 5 (cùng 5 cặp lệch đó) | 0 |
| Kịp thời | 0 | 18 | 0 | 0 |
| Duy nhất | 3 | 0 | 0 | 0 |
| Hợp lệ | 2 | 16 | 0 | 15 |

## 3. Chi tiết kết quả

### 3.1. Bảng chuyến đi: lỗi chắc chắn

| Dòng | Chiều | Cột | Bằng chứng | Phân loại |
|---|---|---|---|---|
| 79, 126, 185, 208, 230, 291 | Đầy đủ | gia_cuoc_vnd | Chuyến `hoan_thanh` nhưng cột giá cước để trống: CX48078, CX48125, CX48183, CX48206, CX48227, CX48288. Các chuyến này cũng không có bản ghi thanh toán. | Lỗi |
| 105 | Hợp lệ + Nhất quán | gia_cuoc_vnd | CX48104 có giá cước = −103000, trong khi bảng thanh toán TT480092 ghi 103000 | Lỗi |
| 244 | Hợp lệ + Nhất quán | gia_cuoc_vnd | CX48241 có giá cước = −145000, trong khi bảng thanh toán TT480215 ghi 145000 | Lỗi |
| 40 | Nhất quán | dat_luc, ket_thuc_luc | CX48039 đặt lúc 20:59 nhưng kết thúc lúc 20:47 | Lỗi |
| 130 | Nhất quán | dat_luc, ket_thuc_luc | CX48129 đặt lúc 10:14 nhưng kết thúc lúc 09:45 | Lỗi |
| 288 | Nhất quán | dat_luc, ket_thuc_luc | CX48285 đặt lúc 09:57 nhưng kết thúc lúc 09:19 | Lỗi |
| 337 | Nhất quán | dat_luc, ket_thuc_luc | CX48333 đặt lúc 22:24 nhưng kết thúc lúc 22:02 | Lỗi |
| 325 | Chính xác | ket_thuc_luc | CX48322 đặt ngày 29/11 nhưng kết thúc ngày **2026-12-29**, tức là chuyến kéo dài 30 ngày. Ngày này còn nằm sau ngày kiểm tra (3/12) và sau cả `ghi_nhan_luc` (29/11 17:36). | Lỗi |
| 358 | Chính xác | ket_thuc_luc | CX48354 có cùng dạng lỗi: kết thúc ngày 2026-12-29 nhưng được ghi nhận ngày 29/11 20:03 | Lỗi |
| 183 | Duy nhất | chuyen_id | CX48142 lặp y hệt dòng 143 | Lỗi |
| 223 | Duy nhất | chuyen_id | CX48181 lặp y hệt dòng 182 | Lỗi |
| 333 | Duy nhất | chuyen_id | CX48296 lặp y hệt dòng 299 | Lỗi |
| 39 | Nhất quán (giữa hai bảng) | gia_cuoc_vnd / so_tien | CX48038 có giá cước 84000, nhưng TT480034 ghi 103000 | Lỗi |
| 97 | Nhất quán (giữa hai bảng) | gia_cuoc_vnd / so_tien | CX48096 có giá cước 115000, nhưng TT480084 ghi 98000 | Lỗi |
| 315 | Nhất quán (giữa hai bảng) | gia_cuoc_vnd / so_tien | CX48312 có giá cước 142000, nhưng TT480277 ghi 132000 | Lỗi |

### 3.2. Bảng chuyến đi: nghi vấn cần nghiệp vụ xác nhận

| Dòng | Chiều | Cột | Bằng chứng và lý do nghi ngờ | Phân loại |
|---|---|---|---|---|
| 151, 194, 233, 309 | Chính xác | gia_cuoc_vnd | Giá cước lần lượt là 105, 26, 90 và 107, đều thuộc kênh đối tác HK02. Bảng thanh toán ghi đúng các con số này nhưng với đơn vị `nghin_VND`, nên rất có thể giá cước bị lưu theo đơn vị nghìn. Cần nghiệp vụ xác nhận. | Nghi vấn |
| 99, 110, 120, 322 | Đầy đủ | tai_xe_id | Chuyến `hoan_thanh` nhưng không có mã tài xế: CX48098, CX48109, CX48119, CX48319. Cần nghiệp vụ cho biết cột này có bắt buộc không. | Nghi vấn |
| 137, 249 | Hợp lệ + Đầy đủ | kenh, doi_tac_id | CX48136 và CX48246 có kênh ghi là `Doi tac` (khác chuẩn `doi_tac`), đồng thời thiếu `doi_tac_id` | Nghi vấn |
| 156, 266, 355 | Hợp lệ | kenh | CX48155, CX48263 và CX48351 có kênh ghi là `app`, trong khi các dòng còn lại dùng `ung_dung` | Nghi vấn |
| 3, 140, 262 | Hợp lệ | trang_thai | CX48002, CX48139 và CX48259 có trạng thái ghi là `hoan thanh` (dấu cách), trong khi chuẩn là `hoan_thanh` | Nghi vấn |
| 13, 32, 73, 95, 198 | Hợp lệ | tai_xe_id | Mã tài xế có hậu tố "-B": `TX0041-B` ở dòng 13 và 32, `TX0023-B` ở dòng 73, 95 và 198. Trong khi đó `TX0041` và `TX0023` cũng xuất hiện ở các dòng khác. Có thể đây là tài khoản phụ hoặc lỗi nhập. | Nghi vấn |
| 24, 219, 342 | Hợp lệ | gia_cuoc_vnd | CX48023, CX48217 và CX48338 có giá cước = 0, đi kèm mã khuyến mãi `FREE100`. Số 0 vi phạm quy định "số nguyên dương", nhưng có thể hợp lệ theo chương trình khuyến mãi. | Nghi vấn |
| 107, 108, 109, 111, 115, 116, 117, 121, 128, 131, 133, 134, 141, 147, 150, 153, 154, 155 | Kịp thời | ket_thuc_luc, ghi_nhan_luc | Đều là chuyến ngày 25/11, được ghi nhận trễ từ 15 đến 48 giờ sau khi kết thúc. Ví dụ CX48115 kết thúc 25/11 06:54 nhưng đến 27/11 06:54 mới được ghi nhận. Ở các ngày khác, độ trễ chỉ khoảng 0–20 phút. Hiện chưa có SLA được phê duyệt nên không kết luận đây là lỗi. | Nghi vấn |

### 3.3. Bảng thanh toán

| Dòng | Chiều | Cột | Bằng chứng | Phân loại |
|---|---|---|---|---|
| 287, 317 | Chính xác | thoi_diem | TT480286 (CX48322) và TT480316 (CX48354) có thời điểm thanh toán là 2026-12-29, nằm sau ngày kiểm tra. Đây là cùng lỗi ngày tháng với bảng chuyến đi. | Lỗi |
| 35, 85, 278, 93, 216 | Nhất quán (giữa hai bảng) | so_tien | Là 5 cặp lệch đã nêu ở bảng chuyến đi: TT480034, TT480084, TT480277, TT480092 và TT480215 | Lỗi |
| 11, 37, 57, 65, 77, 79, 134, 174, 193, 195, 206, 211, 245, 246, 272 | Hợp lệ | so_tien, don_vi | 15 giao dịch ghi đơn vị `nghin_VND`, trong khi các dòng khác ghi `VND`. Tất cả đều là đối tác HK02. Giá trị vẫn đọc được nhờ có cột đơn vị, nhưng định dạng không đồng nhất. Cần nghiệp vụ xác nhận đơn vị chuẩn. | Nghi vấn |

## 4. Lưu ý

- **Đối chiếu đã khớp:** 331 chuyến hoàn thành không trùng lặp, so với 322 giao dịch thanh toán, chênh 9. Đúng bằng 6 chuyến thiếu giá cước cộng 3 chuyến `FREE100`. Không có thanh toán nào gắn với chuyến bị hủy, và không có `chuyen_id` nào bị trùng trong bảng thanh toán.
- **Ô trống ở chuyến hủy là bình thường:** 29 chuyến `huy` để trống `ket_thuc_luc` và `gia_cuoc_vnd`, không tính là lỗi.
- **Lỗi và nghi vấn được tách riêng:** chỉ những vi phạm có quy định rõ trong Skill mới được kết luận là lỗi, gồm giá cước phải là số nguyên dương, `dat_luc` phải trước `ket_thuc_luc`, và mỗi chuyến chỉ xuất hiện một lần. Các trường hợp còn lại cần nghiệp vụ xác nhận: đơn vị tiền, miền giá trị của `kenh` và `trang_thai`, SLA ghi nhận, và việc `tai_xe_id` có bắt buộc không.
- **Không chỉnh sửa dữ liệu:** không sửa dữ liệu và không đề xuất giá trị thay thế. Việc xử lý thuộc quyền của owner dữ liệu.
- **Số liệu đếm bằng mắt:** vì không chạy script, nên trước khi chốt báo cáo, nên kiểm tra lại các con số tổng, nhất là danh sách 18 dòng của ngày 25/11.