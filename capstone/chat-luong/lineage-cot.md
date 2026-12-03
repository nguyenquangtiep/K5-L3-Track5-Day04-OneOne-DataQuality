# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Nhóm OneOne

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích                       | Cột nguồn                | Loại    | Kiểu con      | Bước SQL                 |
| --------------------------------- | -------------------------- | -------- | -------------- | -------------------------- |
| stg_chuyen_di.gia_cuoc_vnd        | chuyen_di.gia_cuoc_vnd     | DIRECT   | IDENTITY       | 01_stg_chuyen_di.sql       |
| stg_chuyen_di.gia_cuoc_vnd        | chuyen_di.trang_thai       | INDIRECT | FILTER         | 01_stg_chuyen_di.sql       |
| stg_chuyen_di.chuyen_id           | chuyen_di.chuyen_id        | DIRECT   | IDENTITY       | 01_stg_chuyen_di.sql       |
| stg_chuyen_di.kenh                | chuyen_di.kenh             | DIRECT   | IDENTITY       | 01_stg_chuyen_di.sql       |
| stg_chuyen_di.ket_thuc_luc        | chuyen_di.ket_thuc_luc     | DIRECT   | IDENTITY       | 01_stg_chuyen_di.sql       |
| stg_thanh_toan.chuyen_id          | thanh_toan.chuyen_id       | DIRECT   | IDENTITY       | 02_stg_thanh_toan.sql      |
| stg_thanh_toan.so_tien            | thanh_toan.so_tien         | DIRECT   | IDENTITY       | 02_stg_thanh_toan.sql      |
| stg_thanh_toan.so_tien            | thanh_toan.trang_thai      | INDIRECT | FILTER         | 02_stg_thanh_toan.sql      |
| doanh_thu_theo_kenh.ngay          | stg_chuyen_di.ket_thuc_luc | DIRECT   | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh          | stg_chuyen_di.kenh         | DIRECT   | IDENTITY       | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien     | DIRECT   | AGGREGATION    | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id    | INDIRECT | JOIN           | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id   | INDIRECT | JOIN           | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.ty_le_huy        | chuyen_di.trang_thai       | INDIRECT | CONDITIONAL    | 04_dac_trung_tai_xe.sql    |
| dac_trung_tai_xe.gia_tb_vnd       | chuyen_di.gia_cuoc_vnd     | DIRECT   | AGGREGATION    | 04_dac_trung_tai_xe.sql    |
| dac_trung_tai_xe.gia_tb_vnd       | chuyen_di.trang_thai       | INDIRECT | CONDITIONAL    | 04_dac_trung_tai_xe.sql    |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Dữ liệu thanh toán của HK02 xuất hiện đơn vị nghìn VND thay vì VND.
**Cột hạ nguồn bị ảnh hưởng:** Lần theo thanh_toan.so_tien → stg_thanh_toan.so_tien → doanh_thu_theo_kenh.doanh_thu_vnd.
**Báo cho:** Giám đốc tài chính, Chuyên viên Quản trị dữ liệu Tài chính, Đội Kỹ thuật Thanh toán (IT) và Giám đốc Kinh doanh là người sử dụng dashboard doanh thu.
**Chặn, cảnh báo hay cách ly:** R09 đã quy định cách ly, R10 đã quy định chặn khi trượt. Áp dụng theo điều kiện của từng quy tắc.
**Vì sao:** Bước SQL 03 cộng trực tiếp số tiền mà không quy đổi đơn vị, có nguy cơ làm sai doanh thu.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Các đặc trưng có nguy cơ bị sai gồm ty_le_huy, gia_tb_vnd và so_chuyen_dat. Trạng thái chuyến hủy không hợp lệ có thể làm tỷ lệ hủy thấp hơn thực tế. Giá cước ghi nhận sai đơn vị có thể làm giảm giá cước trung bình. Mã chuyến trùng lặp có thể làm tăng số chuyến được đếm. Chưa xác minh mức độ sai lệch thực tế của từng đặc trưng.
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước SQL 04 đọc trực tiếp bảng chuyen_di mà không qua staging. Nếu dữ liệu huấn luyện đã được chuẩn hóa nhưng dữ liệu khi chạy mô hình chưa được chuẩn hóa tương đương, các đặc trưng có thể bị tính không nhất quán, gây train-serve skew và ảnh hưởng đến kết quả chấm điểm tài xế. Đây là nguy cơ tiềm ẩn, chưa xác nhận đã xảy ra.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R01 và DQ-R02 kiểm tra giá cước; DQ-R03 và DQ-R04 kiểm tra trạng thái và tính nhất quán của chuyến đi; DQ-R05 và DQ-R06 kiểm tra mã tài xế; DQ-R11 kiểm tra tính duy nhất của mã chuyến; DQ-R12 kiểm tra độ trễ ghi nhận dữ liệu. Các quy tắc cần được thực thi trước khi tạo đặc trưng tài xế lúc 07:00 thứ Hai, với hành động xử lý theo SLA đã phê duyệt.
