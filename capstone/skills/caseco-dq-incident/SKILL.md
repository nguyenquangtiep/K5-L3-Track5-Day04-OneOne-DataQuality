---
name: caseco-dq-incident
description: "Ghi nhận sự cố chất lượng dữ liệu của CaseCo, phân tích nguyên nhân gốc. Dùng khi báo lỗi, điều tra sự cố, tìm nguyên nhân, 5 Whys hoặc root cause analysis."
---
# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, v.v.
2. Viết 5 lần “vì sao”. Mỗi câu trả lời phải dẫn chiếu dữ kiện tương ứng (D1, D2, ...). Nếu không có đủ dữ kiện cho lần hỏi tiếp theo, dừng phân tích tại bước đó và ghi rõ "Chưa đủ dữ kiện". Phân biệt dữ kiện đã xác minh với giả thuyết chưa được kiểm chứng. Liệt kê thông tin còn thiếu, câu hỏi cần làm rõ và người cần hỏi. Không bịa dữ kiện, không suy diễn hoặc kết luận nguyên nhân gốc khi chưa có đủ bằng chứng.
3. Gọi tên nhánh xương cá của nguyên nhân gốc.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới.

## Mức độ và SLA

| Mức | Khi nào                                                                                                                                     | SLA khoanh vùng |
| ---- | -------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- |
| 1    | Sự cố nghiêm trọng, ảnh hưởng trực tiếp đến hoạt động kinh doanh, báo cáo quan trọng hoặc quyết định có rủi ro cao.   | 1 giờ           |
| 2    | Sự cố ảnh hưởng đến một bộ phận hoặc một phần dữ liệu, làm giảm độ tin cậy của báo cáo và quyết định nghiệp vụ. | 4 giờ           |
| 3    | Sự cố có phạm vi nhỏ, chưa ảnh hưởng đáng kể đến hoạt động hoặc quyết định nghiệp vụ.                                 | 24 giờ          |

## Ràng buộc

* Không chấp nhận các kết luận chung chung như "nhân viên nhập sai", "lỗi con người" hoặc "lỗi hệ thống" làm nguyên nhân gốc khi chưa phân tích và có đủ bằng chứng.
* Nếu người dùng cung cấp sẵn nguyên nhân, ghi nhận đó là thông tin cần xác minh, không mặc định là nguyên nhân gốc.
* Tiếp tục hỏi vì sao quy trình hoặc cơ chế kiểm soát cho phép sai sót xảy ra.
* Không ghi giả thuyết chưa được xác minh vào mục nguyên nhân gốc hoặc nhánh xương cá.
* Không tự đóng sự cố khi chưa xác minh nguyên nhân gốc và xác minh kết quả xử lý.
* Owner của sự cố phải là chức danh nghiệp vụ có trách nhiệm đối với dữ liệu bị ảnh hưởng, được xác định từ danh sách phân công đã duyệt.
* Không chỉ định IT hoặc Data Engineering làm Owner của sự cố.
* Nếu chưa xác định được Owner, ghi "Cần nhóm điền" và yêu cầu xác nhận.
