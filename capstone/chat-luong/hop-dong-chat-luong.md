# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm OneOne

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** Ứng dụng chuyến đi và hệ thống thanh toán
**Bên sử dụng:** Data Engineering, bộ phận Kinh doanh, bộ phận Tài chính và nhóm Khoa học dữ liệu.
**Owner hợp đồng (chức danh):** Giám đốc Quản trị dữ liệu (CDO)

| Cột                   | Kiểu   | Đơn vị hoặc định dạng | Miền giá trị hợp lệ                                                                                                   | Quy tắc (mã)         | Chiều ODCS                          |
| ---------------------- | ------- | ---------------------------- | -------------------------------------------------------------------------------------------------------------------------- | ---------------------- | ------------------------------------ |
| chuyen_di.gia_cuoc_vnd | INTEGER | VND                          | Số nguyên không âm; chuyến hoàn thành không được thiếu giá cước; giá 0 phải có mã khuyến mãi hợp lệ | DQ-R01, DQ-R02, DQ-R12 | completeness, conformity, timeliness |
| chuyen_di.trang_thai   | TEXT    | Chuỗi ký tự               | hoan_thanh, huy                                                                                                            | DQ-R03, DQ-R04         | conformity, consistency              |
| chuyen_di.tai_xe_id    | TEXT    | TX + 4 chữ số              | Đúng định dạng; không bỏ trống đối với chuyến hoàn thành                                                     | DQ-R05, DQ-R06         | completeness, conformity             |
| chuyen_di.kenh         | TEXT    | Chuỗi ký tự               | ung_dung, doanh_nghiep, doi_tac                                                                                            | DQ-R07, DQ-R08         | conformity, consistency              |
| thanh_toan.so_tien     | INTEGER | VND                          | Số tiền thanh toán phải khớp giá cước trong phạm vi đối chiếu R10                                              | DQ-R10                 | accuracy                             |
| thanh_toan.don_vi      | TEXT    | Chuỗi ký tự               | VND                                                                                                                        | DQ-R09                 | conformity                           |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Giám đốc Vận hành quyết định đối với CDE thuộc miền dữ liệu chuyến đi; Giám đốc tài chính quyết định đối với CDE thuộc miền dữ liệu thanh toán. Việc chặn thực hiện theo quy tắc và SLA đã được phê duyệt. Data Custodian chịu trách nhiệm thực thi.
**dbt contract có bắt được đổi đơn vị không:** Không. Nếu tên cột và kiểu dữ liệu không thay đổi, dbt model contract không phát hiện được sự thay đổi về ý nghĩa của đơn vị tiền. Ví dụ, 74000 VND và 74 nghìn VND đều có kiểu INTEGER. Cần sử dụng thêm DQ-R09 để kiểm tra đơn vị tiền và DQ-R10 để đối chiếu số tiền thanh toán với giá cước.

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
