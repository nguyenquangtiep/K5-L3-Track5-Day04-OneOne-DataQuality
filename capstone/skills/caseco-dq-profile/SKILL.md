---
name: caseco-dq-profile
description: "Kiểm tra chất lượng dữ liệu chuyến đi, dùng khi phát hiện lỗi trong dữ liệu chuyến đi, dữ liệu thanh toán và tài xế, kiểm tra CSV. Kiểm tra quyền hạn khi có yêu cầu làm sạch, data quality."
---
# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định bảng: chuyến đi, thanh toán hay tài xế.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới. Nếu có file CSV, chạy `python3 scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, đừng đếm bằng mắt. Kiểm tra sự tồn tại của các cột cần thiết trước khi đo.
3. Trình bày theo mẫu đầu ra.

## Sáu câu hỏi, một cho mỗi chiều

Với mỗi chiều, viết câu hỏi và cách kiểm cụ thể trên cột của CaseCo (lấy từ slide “Sáu chiều, mỗi chiều một câu hỏi” và lỗi bạn vừa săn được).

| Chiều      | Câu hỏi                                                                                           | Kiểm tra ở CaseCo                                                                                                 |
| ----------- | --------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------- |
| Chính xác | Dữ liệu có phản ánh đúng thực tế không?                                                   | Đối chiếu `gia_cuoc_vnd`, `ket_thuc_luc` với thực tế                                                     |
| Đầy đủ  | Có đủ dữ liệu mà một mục đích sử dụng cần không?                                      | Kiểm tra `gia_cuoc_vnd`có giá trị NULL hoặc rỗng không                                                     |
| Nhất quán | Giá trị có bị mâu thuẫn với giá trị khác trong một bản ghi hay giữa hai nguồn không? | Kiểm tra thời gian `dat_luc` có trước thời gian `ket_thuc_luc` không                                     |
| Kịp thời  | Dữ liệu có sẵn lúc cần dùng không?                                                          | Tính chênh lệch giữa `ket_thuc_luc` và `ghi_nhan_luc`, so sánh với SLA đã quy định                   |
| Duy nhất   | Có đúng mỗi thực thể chỉ xuất hiện 1 lần trong tập dữ liệu không?                     | Kiểm tra `chuyen_id` có xuất hiện nhiều lần trong bảng mà mỗi dòng đại diện cho 1 chuyến đi không |
| Hợp lệ    | Các giá trị có đúng định dạng, đúng kiểu và trong miền cho phép không?              | Kiểm tra `gia_cuoc_vnd` có phải số nguyên dương theo quy định bán hàng không                          |

## Phân biệt lỗi và nghi vấn

Khi nào là “lỗi chắc chắn”, khi nào chỉ là “nghi vấn cần nghiệp vụ xác nhận”? Cho một ví dụ mỗi loại.

* Lỗi chắc chắn:
  * Điều kiện kết luận: Dữ liệu vi phạm quy định nghiệp vụ đã được xác định và có bằng chứng cụ thể.
  * Ví dụ tại CaseCo: Số tiền `gia_cuoc_vnd = -45000`, vi phạm quy định đơn giá phải là số nguyên dương.
* Nghi vấn:
  * Điều kiện kết luận: Dữ liệu có giá trị bất thường nhưng chưa đủ bằng chứng để khẳng định sai.
  * Ví dụ tại CaseCo: Số tiền `gia_cuoc_vnd = 47`trong khi thông thường là gấp 1000 lần.
* Đối với nghi vấn: trợ lý AI phải ghi rõ bằng chứng, lý do nghi ngờ và yêu cầu nghiệp vụ xác nhận, không tự kết luận là lỗi

## Mẫu đầu ra

 Owner đọc kết quả thế nào là tiện nhất? Gợi ý: một câu tóm tắt, bảng theo chiều, bảng chi tiết `Dòng | Chiều | Cột | Bằng chứng`. Nếu thiếu dữ kiện, ghi "Không đánh giá được" thay vì 0 lỗi.

### 1. Tóm tắt

- Bảng dữ liệu được kiểm tra:
- Tổng số bản ghi:
- Số bản ghi có lỗi:
- Số bản ghi nghi vấn:
- Số bản ghi sạch:

### 2. Thống kê theo chiều chất lượng

| Chiều      | Số lỗi | Số nghi vấn |
| ----------- | -------- | ------------- |
| Chính xác |          |               |
| Đầy đủ  |          |               |
| Nhất quán |          |               |
| Kịp thời  |          |               |
| Duy nhất   |          |               |
| Hợp lệ    |          |               |

### 3. Chi tiết kết quả

| Dòng | Chiều | Cột | Bằng chứng | Phân loại |
| ----- | ------ | ---- | ------------ | ----------- |
|       |        |      |              |             |

### 4. Lưu ý

- Phân biệt số bản ghi lỗi và số lượt vi phạm.
- Mỗi kết luận phải có bằng chứng cụ thể.
- Tách riêng lỗi chắc chắn và nghi vấn.
- Không tự sửa dữ liệu.
- Phân biệt không đánh giá được với không phát hiện lỗi. 
- Giữ nguyên đầu ra gốc của script và tách riêng phân tích bổ sung.

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Không tự suy đoán giá trị thay thế cho dữ liệu sai hoặc thiếu.
- Không tạo file dữ liệu đã làm sạch, kể cả khi công cụ có quyền ghi file.
- Không kết luận nghi vấn là lỗi khi chưa đủ bằng chứng.
- Không tự đặt quy định hoặc ngưỡng chất lượng chưa được phê duyệt.
- Khi được yêu cầu làm sạch dữ liệu, chỉ báo cáo lỗi, giải thích giới hạn quyền hạn và chuyển đề xuất xử lý cho người có thẩm quyền.
- Không kết luận bản ghi sạch khi chưa kiểm tra đầy đủ các điều kiện cần thiết.
- Giữ nguyên kết quả gốc của script, tách riêng phân tích bổ sung của AI.
