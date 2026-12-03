# Quy tắc chất lượng cho CDE · Nhóm OneOne

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

**Trạng thái: BẢN v3, người học đã phê duyệt ngày 03/12/2026 trong phạm vi mô phỏng CaseCo.** Ngưỡng, danh mục giá trị, mức sự cố, hành động và Owner do Claude (skill `caseco-dq-rule`) đề xuất; người học rà soát và chấp thuận 16 quyết định ở bảng cuối file, và tự xác nhận Owner của R11.
Các giả định của bài lab (ví dụ định dạng mã tài xế, nguồn tham chiếu cho R10) là giả định đã được chấp thuận để làm bài, **không phải quy định nghiệp vụ thực tế đã được xác minh**. Ký hiệu ⚠ còn lại trong file đánh dấu giới hạn đã biết của phép đo.

**Quy ước chung**

- **Phạm vi:** mỗi câu SQL kiểm **toàn bộ tập dữ liệu được nạp** (một lần trích), không lọc theo ngày, không dùng `:ngay`. Không câu nào cần `:ngay_trich`, vì không quy tắc nào so với thời điểm trích (lý do ở R04 và R12).
- **Kết quả:** mỗi câu trả về đúng một số là số dòng vi phạm. R10 đếm theo chuyến; R11 đếm số dòng thừa.
- **Ngưỡng** tính bằng số dòng mỗi lần trích. Căn cứ là tuần 48: một lần trích = 7 ngày, 363 dòng `chuyen_di`, 322 dòng `thanh_toan`. Nếu kích thước lần trích khác, dùng tỷ lệ % ghi kèm (quyết định #2). ⚠ **Giới hạn:** ngưỡng có dung sai tính cho cả tuần nên có thể che khuất sự cố tập trung vào một ngày.
- **Chuyến hoàn thành** = `trang_thai` sau khi chuẩn hoá (chữ thường, khoảng trắng → `_`) bằng `hoan_thanh`. Nhờ vậy lỗi gõ `hoan thanh` (bắt ở R03) không làm chuyến lọt khỏi R01, R02, R04, R05, R10.
- SQL chạy đúng cả khi CSV được nạp có kiểu số lẫn khi nạp toàn TEXT (ô trống là `''`).
- **Hành động:** **chặn** = dừng xuất báo cáo/chốt số của lần trích; **cách ly** = tách dòng vi phạm ra, phần còn lại vẫn xuất; **cảnh báo** = vẫn xuất, gắn cờ và thông báo.
- **SLA khoanh vùng** theo skill `caseco-dq-incident`: mức 1 = 1 giờ, mức 2 = 4 giờ, mức 3 = 24 giờ. Xem `sla.csv`.

### DQ-R01 · Chuyến hoàn thành thiếu giá cước

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi chuyến hoàn thành trong tập trích; vi phạm khi giá trống |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Vận hành và Tài chính chốt doanh thu theo chuyến; thiếu giá thì doanh thu của chuyến đó chưa xác định được |

**Căn cứ ngưỡng:** tuần 48 có 6/334 chuyến hoàn thành thiếu giá (1,8%). Cả 6 chuyến cũng không có dòng trong `thanh_toan` của tập trích. **Chưa đủ bằng chứng để kết luận doanh thu bị mất**: tiền có thể được ghi ở hệ thống khác hoặc về sau. Đề xuất 0 vì chuyến đã hoàn thành thì nguồn phải luôn ghi giá.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá cước không hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · chuyến hoàn thành có giá; hợp lệ khi là số nguyên ≥ 0 viết đúng định dạng (chuỗi chỉ gồm chữ số, không có số 0 đứng đầu) và chỉ bằng 0 khi có `ma_khuyen_mai` |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Tổng doanh thu và giá cước trung bình theo kênh; giá âm làm tổng bị trừ sai |

**Căn cứ ngưỡng:** tuần 48 có 2 giá âm. 3 chuyến `FREE100` giá 0 vẫn hợp lệ. Giá âm hoặc giá 0 không có khuyến mãi là sai định nghĩa của trường, không phụ thuộc biểu giá, nên đề xuất 0.

**Chuỗi số sai định dạng (rà soát v3):** `CAST` của SQLite tự chuyển `'74.000'` thành 74, `'5.'` thành 5, `'.'` thành 0. Vì vậy R02 kiểm theo kiểu lưu trữ (`typeof`): số nguyên phải ≥ 0; số thực phải ≥ 0 và không có phần lẻ (ví dụ `74000.0` khi nạp bằng pandas); chuỗi phải chỉ gồm chữ số và không có số 0 đứng đầu. Các chuỗi `74.000`, `5.`, `1.0.0`, `.`, `00074000`, `1e5`, `74,000`, `+74000`, `-0` đều bị bắt. ⚠ **Giới hạn:** nếu bảng được tạo với cột giá kiểu INTEGER, SQLite đổi `'74.000'` thành 74 ngay lúc nạp, trước khi SQL chạy, nên không câu SQL nào phát hiện được. Cần nạp cột này dạng TEXT hoặc kiểm ở bước nạp. Chuỗi 74 do lỗi này vẫn có thể bị R10 bắt nếu có thanh toán.

**Phân biệt ba loại kiểm tra:**
- **Hợp lệ (quy tắc này):** giá có đúng kiểu và miền giá trị không. Kiểm được mà không cần nguồn khác.
- **Chính xác:** giá có đúng với thực tế không. Cần một nguồn đối chiếu độc lập, nên được kiểm ở R10 (so với tiền thực thu).
- **Nghi vấn bất thường:** giá hợp lệ nhưng lạ, ví dụ 105 đồng (4 chuyến HK02 trong tuần 48, nhiều khả năng là ghi theo nghìn đồng). Đây chỉ là tín hiệu, không chắc là lỗi, nên không đưa vào ngưỡng. Theo quyết định #14, không bổ sung DQ-R13 (câu SQL ứng viên giữ ở cuối file để tham khảo).

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi dòng trong tập trích; danh mục đã duyệt {`hoan_thanh`, `huy`} (quyết định #4) |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Đếm chuyến hoàn thành/huỷ và tỷ lệ huỷ; báo cáo nào lọc đúng `= 'hoan_thanh'` sẽ bỏ sót chuyến |

**Căn cứ ngưỡng:** 3/363 dòng ghi `hoan thanh` (có dấu cách). Danh mục do hệ thống sinh ra, nên mọi biến thể đều là lỗi nguồn.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cách ly

### DQ-R04 · Trạng thái mâu thuẫn với các mốc thời gian

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · dòng có trạng thái `hoan_thanh` hoặc `huy`; `dat_luc`, `ghi_nhan_luc` phải đọc được; `hoan_thanh` phải có `ket_thuc_luc` đọc được, `dat_luc` ≤ `ket_thuc_luc` ≤ `ghi_nhan_luc`; `huy` không có `ket_thuc_luc` và `gia_cuoc_vnd` |
| Ngưỡng | **Đã duyệt:** tối đa 7 dòng mỗi lần trích (≈ 2%) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Chuyên viên Quản trị dữ liệu Vận hành |
| Phục vụ quyết định | Thời lượng chuyến trung bình và năng suất tài xế trên báo cáo vận hành |

**Căn cứ ngưỡng:** tuần 48 có 6 dòng sai: 4 chuyến kết thúc trước giờ đặt và 2 chuyến có `ket_thuc_luc` sau `ghi_nhan_luc` (sai tháng: 29/12 thay cho 29/11). Lỗi này ảnh hưởng chỉ số thời gian, không ảnh hưởng tiền. Ngưỡng ≤ 7 quy đổi từ đề xuất cũ "≤ 1 dòng/ngày" × 7 ngày, nên tuần 48 (6 dòng) **đạt**, dù bản cũ trượt ngày 29/11.

**Rà soát giới hạn 6 giờ (bản v1):** đã bỏ. Không có tài liệu nào làm căn cứ, và chuyến dài nhất hợp lệ trong tuần 48 chỉ 55 phút, nên con số 6 giờ là tự đặt. Thay bằng điều kiện có căn cứ logic: dữ liệu không thể được ghi trước khi chuyến kết thúc (`ket_thuc_luc` ≤ `ghi_nhan_luc`). Điều kiện này bắt được đúng 2 dòng sai tháng mà giới hạn 6 giờ từng bắt, và không cần `:ngay_trich`. Theo quyết định #10, không đặt trần thời lượng chuyến vì chưa có căn cứ.

**Mốc thời gian thiếu hoặc không đọc được (rà soát v3):** ở bản v2, `julianday` trả NULL nên phép so sánh bị bỏ qua lặng lẽ. Từ v3, một mốc chỉ được coi là đọc được khi có giá trị và viết lại bằng `strftime` vẫn ra đúng chuỗi gốc, dạng `YYYY-MM-DD HH:MM` hoặc `YYYY-MM-DD HH:MM:SS`. Điều này loại cả ngày ảo như `2026-02-30`, vốn bị SQLite tự đẩy sang 02/03. `dat_luc` hoặc `ghi_nhan_luc` thiếu hay không đọc được thì vòng đời không kiểm được, nên tính vi phạm ở cả hai trạng thái. Dòng có trạng thái ngoài danh mục do R03 bắt. R12 không đếm dòng có mốc không đọc được; những dòng này do R04 bắt.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cảnh báo

### DQ-R05 · Chuyến hoàn thành thiếu tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến hoàn thành; vi phạm khi mã tài xế trống |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Tính thu nhập và trả tiền tài xế |

**Căn cứ ngưỡng:** 4/334 chuyến hoàn thành không có tài xế (1,2%). Chuyến đã chạy thì luôn phải có tài xế, nên mọi dòng trống đều là lỗi.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế sai định dạng

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi dòng có mã tài xế; định dạng `TX` + 4 chữ số, hậu tố `-B` không hợp lệ (giả định bài lab, quyết định #6) |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Chuyên viên Quản trị dữ liệu Vận hành |
| Phục vụ quyết định | Gộp chuyến theo tài xế để tính thu nhập và chấm điểm tài xế |

**Căn cứ ngưỡng:** định dạng `TX` + 4 chữ số được **suy ra từ dữ liệu tuần 48**, không lấy từ tài liệu đặc tả nào. 5 dòng dùng `TX0041-B`, `TX0023-B`, trong khi `TX0041`, `TX0023` cũng xuất hiện. Người học chấp thuận coi `-B` là không hợp lệ theo giả định bài lab (quyết định #6); nếu sau này xác minh `-B` là mã hợp lệ thì phải sửa mẫu. Cách tốt hơn lâu dài: kiểm tham chiếu với danh mục tài xế, nhưng hiện chưa có bảng này.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cảnh báo

### DQ-R07 · Kênh ngoài danh mục

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi dòng; danh mục đã duyệt {`ung_dung`, `doanh_nghiep`, `doi_tac`} (quyết định #5) |
| Ngưỡng | **Đã duyệt:** tối đa 7 dòng mỗi lần trích (≈ 2%) |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Chuyên viên Quản trị dữ liệu Vận hành |
| Phục vụ quyết định | Phân bổ doanh thu và ngân sách theo kênh |

**Căn cứ ngưỡng:** 5/363 dòng sai (1,4%): 3 dòng `app`, 2 dòng `Doi tac`. Lỗi chỉ làm sai phân bổ theo kênh, không làm sai tổng tiền. Ngưỡng ≤ 7 quy đổi từ "≤ 1 dòng/ngày" × 7 ngày, nên tuần 48 (5 dòng) **đạt**.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cảnh báo

### DQ-R08 · Kênh đối tác và mã đối tác không khớp nhau

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.kenh` · mọi dòng; `kenh` (đã chuẩn hoá) = `doi_tac` khi và chỉ khi `doi_tac_id` có giá trị |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Chuyên viên Quản trị dữ liệu Vận hành |
| Phục vụ quyết định | Tính hoa hồng cho từng đối tác |

**Căn cứ ngưỡng:** 2 dòng `Doi tac` không có mã đối tác, nên không quy được hoa hồng cho đối tác nào. Mỗi dòng như vậy là một khoản hoa hồng treo, nên đề xuất 0.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cảnh báo

### DQ-R09 · Đơn vị thanh toán không phải VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi dòng `thanh_toan`; chỉ chấp nhận `VND` là đơn vị chuẩn tại nguồn (quyết định #7) |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc tài chính |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Tài chính và Đội Kỹ thuật Thanh toán (IT) |
| Phục vụ quyết định | Tổng tiền thực thu; cộng thẳng `so_tien` khi lẫn hai đơn vị sẽ ra sai |

**Căn cứ ngưỡng:** 15/322 giao dịch (4,7%) dùng `nghin_VND`, tất cả của đối tác HK02. Chỉ cần một dòng lẫn vào `SUM(so_tien)` là tổng lệch khoảng 100.000 VND.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cách ly

### DQ-R10 · Số tiền thanh toán khớp giá cước (đối chiếu hai bảng)

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `thanh_toan.so_tien` · đối chiếu với `chuyen_di.gia_cuoc_vnd`; mọi chuyến hoàn thành có ≥ 1 thanh toán `thanh_cong`; đếm theo chuyến |
| Ngưỡng | **Đã duyệt:** 0 chuyến lệch mỗi lần trích, dung sai 0 VND |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc tài chính |
| Khi trượt | Mở sự cố mức 1, báo Chuyên viên Quản trị dữ liệu Tài chính, Giám đốc Vận hành và Đội Kỹ thuật Thanh toán (IT) |
| Phục vụ quyết định | Đối soát doanh thu với tiền thực thu và chốt sổ tài chính |

**Cách xử lý đã rà soát (đã thử bằng dữ liệu tự dựng):**
- **NULL:** chuyến có giá trống mà có thanh toán, hoặc thanh toán thiếu `so_tien`, đều tính là lệch. Không có giá trị NULL nào lặng lẽ cho ra "khớp".
- **Đơn vị:** `VND` × 1, `nghin_VND` × 1.000. ⚠ Đơn vị lạ (ví dụ `USD`) không quy đổi được nên tính là lệch.
- **Dòng trùng:** gộp theo `chuyen_id` ở cả hai bảng. Dòng `chuyen_di` trùng y hệt không bị đếm hai lần (đã có R11 lo). Dòng trùng mà giá khác nhau thì tính là lệch. Nhiều thanh toán cho một chuyến được cộng lại trước khi so, nên thu hai lần sẽ bị bắt, còn chia hai lần đúng tổng thì vẫn đạt.
- **Phạm vi:** chỉ xét thanh toán `thanh_cong`. Giữ nguyên phạm vi theo quyết định #9. ⚠ **Ngoài phạm vi, chưa được kiểm tra:** chuyến hoàn thành không có thanh toán (chuyến miễn phí hợp lệ cũng thuộc nhóm này), và thanh toán của chuyến huỷ hoặc không tìm thấy chuyến. Tuần 48 không có trường hợp nào thuộc loại sau.

**Vì sao đổi chiều từ Nhất quán (v1) sang Chính xác:** chính xác nghĩa là khớp với một nguồn tham chiếu độc lập. Trong tập dữ liệu này, nguồn độc lập duy nhất là hệ thống thanh toán. Theo giả định bài lab (quyết định #8), hệ thống thanh toán được dùng làm nguồn tham chiếu; ⚠ chênh lệch giữa hai nguồn không tự chứng minh nguồn nào sai. Chiều Nhất quán vẫn được phủ bởi R04 và R08.

**Căn cứ ngưỡng:** 313/322 chuyến khớp đến từng đồng. 9 chuyến lệch gồm: 3 lệch thật (84.000/103.000, 115.000/98.000, 142.000/132.000), 2 giá âm, và 4 chuyến HK02 có giá ghi theo nghìn đồng.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** chặn

### DQ-R11 · Mã chuyến bị trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · toàn bảng; số dòng thừa = số dòng có mã − số mã khác nhau |
| Ngưỡng | **Đã duyệt:** 0 dòng mỗi lần trích |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Tổng doanh thu và số chuyến; một dòng trùng làm cộng giá cước hai lần |

**Owner:** người học xác nhận Giám đốc Vận hành ngày 03/12/2026 (quyết định #11) và bổ sung `chuyen_di.chuyen_id` vào `owners.md` (Steward: Chuyên viên Quản trị dữ liệu Vận hành; Custodian: Đội Kỹ thuật Ứng dụng (IT)). AI không tự chỉ định Owner này.

**Căn cứ ngưỡng:** 3 dòng trùng y hệt, mỗi dòng làm doanh thu tăng ảo 30.000–116.000 VND. Khoá chính chỉ được phép duy nhất, nên ngưỡng là 0.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát, phê duyệt và xác nhận Owner · **Hành động khi trượt:** chặn

### DQ-R12 · Chuyến ghi nhận trễ quá 2 giờ

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi dòng; đo qua độ trễ = `ghi_nhan_luc` − `ket_thuc_luc` (chuyến không có `ket_thuc_luc` thì trừ `dat_luc`) |
| Ngưỡng | **Đã duyệt:** tối đa 14 dòng mỗi lần trích (≈ 4%) trễ hơn 2 giờ |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy sau mỗi lần trích, trước 06:00 |
| Owner | Giám đốc Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Chuyên viên Quản trị dữ liệu Vận hành và Đội Kỹ thuật Ứng dụng (IT) |
| Phục vụ quyết định | Báo cáo vận hành có đủ chuyến của kỳ hay không |

**Hai khái niệm thời gian khác nhau:**
- **Độ trễ ghi nhận (ngưỡng của quy tắc này):** dữ liệu về kho chậm bao lâu sau khi chuyến kết thúc. Mốc 2 giờ là thuộc tính của dữ liệu.
- **SLA khoanh vùng:** sau khi quy tắc trượt và mở sự cố, đội có bao lâu để khoanh vùng sự cố. R12 mức 2 nên SLA là 4 giờ. Đây là thuộc tính của quy trình xử lý sự cố, ghi trong `sla.csv`.

Quy tắc đo độ trễ của từng dòng nên không cần `:ngay_trich`. ⚠ Nếu muốn kiểm độ "tươi" của cả lần trích (dòng mới nhất cách thời điểm trích bao lâu), đó là một quy tắc khác và sẽ dùng `:ngay_trich`.

**Căn cứ ngưỡng:** 345/363 dòng về kho trong vòng 2 giờ (325 dòng trong vòng 20 phút). 18 dòng (34% chuyến ngày 25/11) về trễ 26–48 giờ, tức là một sự cố theo lô. Ngưỡng ≤ 14 quy đổi từ "≤ 2 dòng/ngày" × 7 ngày, nên tuần 48 **trượt**. CDE đại diện là `gia_cuoc_vnd` (giữ theo quyết định #13), vì độ trễ ảnh hưởng tới số liệu doanh thu; cột thực sự được đo là `ghi_nhan_luc`.

**Nguồn:** Claude (skill caseco-dq-rule) soạn; người học rà soát và phê duyệt, không chỉnh nội dung · **Hành động khi trượt:** cảnh báo

---

## Kết quả chạy thử thực tế (tuần 48, toàn bộ tập)

Đã chạy `dq_rules.sql` ở bốn cấu hình: hai cách nạp (có kiểu số / toàn TEXT như `.import`), mỗi cách chạy có và không có `:ngay_trich`. Bốn lần cho kết quả giống hệt nhau, và mỗi câu trả về đúng một số nguyên.

| Mã | Chiều | CDE | Vi phạm | Ngưỡng | Kết quả | Hành động | Mức |
|---|---|---|---|---|---|---|---|
| DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd | 6 | 0 | Trượt | cách ly | 2 |
| DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd | 2 | 0 | Trượt | cách ly | 2 |
| DQ-R03 | Hợp lệ | chuyen_di.trang_thai | 3 | 0 | Trượt | cách ly | 2 |
| DQ-R04 | Nhất quán | chuyen_di.trang_thai | 6 | ≤ 7 | Đạt | cảnh báo | 3 |
| DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id | 4 | 0 | Trượt | cách ly | 2 |
| DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id | 5 | 0 | Trượt | cảnh báo | 3 |
| DQ-R07 | Hợp lệ | chuyen_di.kenh | 5 | ≤ 7 | Đạt | cảnh báo | 3 |
| DQ-R08 | Nhất quán | chuyen_di.kenh | 2 | 0 | Trượt | cảnh báo | 3 |
| DQ-R09 | Hợp lệ | thanh_toan.don_vi | 15 | 0 | Trượt | cách ly | 2 |
| DQ-R10 | Chính xác | thanh_toan.so_tien | 9 | 0 | Trượt | chặn | 1 |
| DQ-R11 | Duy nhất | chuyen_di.chuyen_id | 3 | 0 | Trượt | chặn | 2 |
| DQ-R12 | Kịp thời | chuyen_di.gia_cuoc_vnd | 18 | ≤ 14 | Trượt | cảnh báo | 2 |

**Phủ sáu chiều:** Chính xác (R10), Đầy đủ (R01, R05), Nhất quán (R04, R08), Kịp thời (R12), Duy nhất (R11), Hợp lệ (R02, R03, R06, R07, R09). Quy tắc đối chiếu hai bảng: R10.

**Kiểm tra biên trên dữ liệu tự dựng** (không dùng mã chuyến hay ngày của tuần 48):

| Trường hợp | Quy tắc bắt |
|---|---|
| Miễn phí có mã khuyến mãi, không có thanh toán | không có |
| Miễn phí có mã khuyến mãi, thanh toán 0 VND | không có |
| Giá 0 không có mã khuyến mãi | R02 |
| Giá nạp kiểu số thực `74000.0`, thanh toán 74 `nghin_VND` | chỉ R09 |
| Thu hai lần cho một chuyến | R10 |
| Hai lần thanh toán cộng lại đúng giá | không có |
| Đơn vị `USD` | R09, R10 |
| `so_tien` trống | R10 |
| Thanh toán thất bại | không có |
| Dòng trùng y hệt | chỉ R11 |
| Dòng trùng khác giá | R10, R11 |
| Chuyến huỷ hợp lệ | không có |
| Giá dạng chuỗi `74.000`, `5.`, `1.0.0`, `.` (có mã khuyến mãi), `00074000`, `1e5`, `74,000`, `+74000`, `-0` | R02 (từng trường hợp) |
| Giá số thực `74000.5` hoặc `-5.0` | R02 |
| `dat_luc` hoặc `ghi_nhan_luc` trống, NULL, `01/03/2027 10:00`, `abc` | R04 |
| Ngày ảo `2027-02-30 10:00` | R04 |
| Mốc có giây `2027-03-01 10:00:00` | không có |
| Chuyến huỷ thiếu `dat_luc` | R04 |

## Thay đổi so với bản v1 và lý do

| Mục | v1 | v2 | Lý do |
|---|---|---|---|
| Phạm vi SQL | `date(ghi_nhan_luc) = :ngay` | Toàn bộ tập, không tham số | Bộ chấm không cung cấp `:ngay` |
| Đơn vị ngưỡng | dòng/ngày | dòng/lần trích | Theo phạm vi mới. Ngưỡng 0 giữ nguyên; ≤ 1/ngày → ≤ 7 (R04, R07); ≤ 2/ngày → ≤ 14 (R12), tức nhân 7 ngày, **không đổi độ chặt bình quân**. Hệ quả: R04 và R07 tuần 48 chuyển từ trượt một ngày sang đạt |
| Tiêu đề SQL | `-- name: DQ-Rxx · tên quy tắc` | `-- DQ-Rxx \| Chiều \| bang.cot` | Quy ước bộ chấm |
| R01 | "doanh thu bị mất" | "doanh thu chưa xác định được" | Chưa có bằng chứng tiền bị mất |
| R02 | Chính xác, khoảng 5.000–1.000.000 | Hợp lệ: số nguyên ≥ 0, giá 0 phải có mã khuyến mãi | Khoảng giá là kiểm nghi vấn, không phải kiểm chính xác. Mức và hành động giữ nguyên. Vi phạm tuần 48 giảm từ 6 xuống 2; 4 giá kiểu nghìn đồng vẫn bị R10 bắt |
| R04 | Có giới hạn thời lượng 6 giờ | Bỏ 6 giờ, thêm `ket_thuc_luc` ≤ `ghi_nhan_luc` | 6 giờ không có căn cứ |
| R10 | Nhất quán, JOIN từng dòng | Chính xác, gộp theo chuyến, xử lý NULL và đơn vị lạ | Thu hai lần trước đây không bị bắt. Mức và hành động giữ nguyên |
| R11 | CDE `gia_cuoc_vnd`, Owner Giám đốc Vận hành | CDE `chuyen_id`, Owner cần nhóm điền | Không tự chỉ định Owner. Sau đó người học xác nhận Owner Giám đốc Vận hành (quyết định #11) |
| R12 | Không phân biệt hai khái niệm thời gian | Tách độ trễ ghi nhận và SLA khoanh vùng | Theo yêu cầu rà soát |
| Mức sự cố và hành động | | **Không đổi** ở cả 12 thẻ | |
| R02 (v3) | CAST + GLOB | Kiểm theo `typeof`, chặn chuỗi số sai định dạng | `CAST` nhận `'74.000'` thành 74. Số vi phạm tuần 48 không đổi (2) |
| R04 (v3) | Mốc không đọc được bị bỏ qua | `dat_luc`, `ghi_nhan_luc`, `ket_thuc_luc` phải đọc được và đúng định dạng | Không còn bỏ sót lặng lẽ. Số vi phạm tuần 48 không đổi (6) |
| `sla.csv` (v3) | `hanh_dong` viết có dấu | `chan`, `canh_bao`, `cach_ly` | Quy định labkit. Thẻ giữ cách viết có dấu |

## Ứng viên DQ-R13 (không bổ sung, theo quyết định #14)

Nghi vấn giá bất thường, hành động AI đề xuất là cảnh báo. Tuần 48 có 4 dòng. Người học quyết định không bổ sung; câu SQL giữ lại để tham khảo, không có trong `dq_rules.sql`.

```sql
SELECT COUNT(*) AS so_dong_vi_pham
FROM chuyen_di
WHERE REPLACE(LOWER(TRIM(trang_thai)), ' ', '_') = 'hoan_thanh'
  AND COALESCE(TRIM(ma_khuyen_mai), '') = ''
  AND NULLIF(TRIM(gia_cuoc_vnd), '') IS NOT NULL
  AND CAST(TRIM(gia_cuoc_vnd) AS REAL) >= 0
  AND (CAST(TRIM(gia_cuoc_vnd) AS REAL) < 5000 OR CAST(TRIM(gia_cuoc_vnd) AS REAL) > 1000000);
```

## Quyết định đã phê duyệt

Người học rà soát và chấp thuận 16 quyết định dưới đây ngày 03/12/2026, **trong phạm vi mô phỏng CaseCo**. Cột "Đề xuất của AI" giữ nguyên để minh bạch phần đóng góp của AI. Giả định của bài lab không được trình bày như quy định nghiệp vụ thực tế đã xác minh.

| # | Quyết định | Đề xuất của AI | Quyết định của người học |
|---|---|---|---|
| 1 | Ngưỡng 0 dòng cho R01, R02, R03, R05, R06, R08, R09, R10, R11 | Duyệt | ☑ Duyệt: giữ ngưỡng 0 vi phạm |
| 2 | Ngưỡng có dung sai: R04 ≤ 7, R07 ≤ 7, R12 ≤ 14 dòng/lần trích (≈ 2%, 2%, 4%), giả định mỗi lần trích là một tuần | Duyệt; nếu kích thước lần trích thay đổi thì áp theo % | ☑ Duyệt. Ghi nhận hạn chế: ngưỡng theo tuần có thể che khuất sự cố tập trung theo ngày |
| 3 | Mức sự cố và hành động của 12 thẻ (ví dụ R10 chặn mức 1, R11 chặn mức 2; các thẻ còn lại theo bảng kết quả) | Giữ như bảng kết quả | ☑ Duyệt: giữ nguyên |
| 4 | Danh mục `trang_thai` = {hoan_thanh, huy} | Duyệt nếu không có trạng thái khác | ☑ Duyệt: {hoan_thanh, huy} |
| 5 | Danh mục `kenh` = {ung_dung, doanh_nghiep, doi_tac} | Duyệt | ☑ Duyệt: {ung_dung, doanh_nghiep, doi_tac} |
| 6 | Định dạng mã tài xế `TX` + 4 chữ số; hậu tố `-B` là lỗi | Cần xác nhận `-B` là lỗi hay mã hợp lệ | ☑ `-B` không hợp lệ, theo giả định bài lab |
| 7 | `don_vi` chỉ chấp nhận `VND` (R09) | Yêu cầu HK02 chuẩn hoá ở nguồn | ☑ Chỉ chấp nhận VND là đơn vị chuẩn tại nguồn |
| 8 | R10: chiều Chính xác, dung sai 0 VND, quy đổi `nghin_VND` × 1.000 | Duyệt | ☑ Duyệt. Hệ thống thanh toán là nguồn tham chiếu theo giả định bài lab; chênh lệch không tự chứng minh nguồn nào sai |
| 9 | R10 không xét chuyến hoàn thành thiếu thanh toán và thanh toán của chuyến huỷ hoặc không tìm thấy chuyến | Thêm quy tắc riêng nếu cần | ☑ Giữ phạm vi, ghi rõ các trường hợp chưa được kiểm tra |
| 10 | R04 bỏ giới hạn 6 giờ, không đặt trần thời lượng chuyến | Duyệt, hoặc nhóm điền trần | ☑ Duyệt: không đặt trần 6 giờ vì chưa có căn cứ |
| 11 | Owner của `chuyen_di.chuyen_id` (R11) | Cần nhóm điền, AI không đề xuất | ☑ Owner: Giám đốc Vận hành (người học tự xác nhận) |
| 12 | Owner R10 là Giám đốc tài chính (quy tắc chạm cả `gia_cuoc_vnd` của Giám đốc Vận hành) | Duyệt | ☑ Duyệt: Giám đốc tài chính |
| 13 | R12: mốc trễ 2 giờ; CDE đại diện là `gia_cuoc_vnd` | Duyệt | ☑ Duyệt: giữ nguyên |
| 14 | Thêm DQ-R13 (nghi vấn giá < 5.000 hoặc > 1.000.000 VND, cảnh báo) | Nên thêm | ☑ Không bổ sung |
| 15 | Người nhận thông báo (cột `bao_cho`) lấy theo Steward và Custodian trong `owners.md` | Duyệt | ☑ Duyệt: giữ nguyên |
| 16 | Lịch chạy: sau mỗi lần trích, trước 06:00 | Duyệt | ☑ Duyệt: giữ nguyên |
