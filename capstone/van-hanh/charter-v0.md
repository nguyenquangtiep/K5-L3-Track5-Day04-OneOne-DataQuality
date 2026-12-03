# Charter quản trị dữ liệu CaseCo · v0 · Nhóm OneOne

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): Giám đốc Quản trị dữ liệu (CDO).
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): 11/11 (owner 11/11 · mô tả đã duyệt 11/11 · dữ liệu cá nhân 11/11 · đủ cả ba 11/11), đo ngày 02/12/2026.
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): Đạt tối thiểu 90% độ phủ "đủ cả ba" cho toàn bộ bộ dữ liệu trọng yếu trước ngày 02/03/2027 (sau 90 ngày), đi kèm chỉ số chất lượng: tỷ lệ sai lệch mô tả/CDE so với schema và đơn vị thực tế dưới 5% qua kiểm tra mẫu hàng tháng (20 bảng/tháng) và 0% bảng đã tính độ phủ còn nhãn.
- Quy tắc mô tả do AI viết: Mô tả do AI tạo bắt buộc mở đầu bằng  và không được tính vào độ phủ cho tới khi steward miền dữ liệu đọc, đối chiếu thực tế (schema, điều kiện lọc, đơn vị đo), sửa và tự xóa tiền tố; AI không được chọn Owner, Steward, Dữ liệu cá nhân hay CDE; cấm đưa giá trị dữ liệu cá nhân thật (họ tên, SĐT, tài khoản) vào prompt.
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): Thành viên nghiệp vụ hoặc kỹ thuật đề xuất → Steward miền dữ liệu rà đủ 3 thành phần (sự kiện, khoảng thời gian, hệ thống nguồn) và ngoại lệ → Người duyệt ký ban hành (dùng trong 1 khối do Giám đốc/Trưởng khối duyệt; dùng chung nhiều khối hoặc báo cáo quản lý do Chủ tịch Hội đồng dữ liệu ký thay mặt hội đồng) → Trạng thái: Nháp → Chờ duyệt → Đã duyệt (ghi phiên bản và ngày hiệu lực) → Ngừng dùng.
- Nhịp rà lại catalog và glossary: Rà định kỳ 1 lần/quý (tuần đầu tiên mỗi quý, hoàn tất trong 5 ngày làm việc); rà ngoài lịch trong vòng 48 giờ khi có sự kiện kích hoạt: thay đổi schema/cột, đối tác đổi định dạng hoặc đơn vị dữ liệu, thêm nguồn dữ liệu mới, hoặc xảy ra sai lệch số liệu trên dashboard.
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: Có thể bị làm đẹp bằng cách dùng AI sinh hàng loạt mô tả rồi xóa nhanh tiền tố không kiểm chứng, viết mô tả rỗng nghĩa hoặc gán đại Owner là IT/DE để đẩy độ phủ lên 100%. Nhóm chặn bằng 2 lớp: (1) kiểm tra tự động labkit từ chối mô tả còn, cấm Owner là IT/DE/phòng ban/hội đồng và cấm Owner trùng Custodian; (2) kiểm toán chéo hàng tháng chọn ngẫu nhiên 10% bảng mới duyệt để steward khối khác đối chiếu với SQL/schema thật, nếu phát hiện sai đơn vị hoặc mô tả lặp tên bảng thì trả về trạng thái chưa duyệt.

## Lineage và chất lượng dữ liệu

- Owner chương trình chất lượng dữ liệu (chức danh): Giám đốc Quản trị dữ liệu (CDO)
- CDE trọng yếu và số quy tắc của mỗi CDE: Tổng cộng 7 CDE và 12 quy tắc, gồm chuyen_di.gia_cuoc_vnd (3 quy tắc), chuyen_di.trang_thai (2), chuyen_di.tai_xe_id (2), chuyen_di.kenh (2), thanh_toan.so_tien (1), thanh_toan.don_vi (1) và chuyen_di.chuyen_id (1). [Chi tiết bộ quy tắc](../chat-luong/quy-tac-cde.md).
- Mức sự cố 1/2/3 và SLA khoanh vùng: Mức 1 khoanh vùng trong 1 giờ; mức 2 trong 4 giờ; mức 3 trong 24 giờ. Owner chịu trách nhiệm quyết định phương án xử lý; Steward theo dõi chất lượng và phối hợp điều tra; Custodian thực thi biện pháp kỹ thuật.	[Chi tiết bộ quy tắc](../chat-luong/quy-tac-cde.md)..
- Quy tắc nào chặn pipeline, quy tắc nào chỉ cảnh báo, và vì sao: DQ-R10 và DQ-R11 chặn pipeline khi vượt ngưỡng vì liên quan đến tính chính xác của đối soát tài chính và tính duy nhất của mã chuyến. DQ-R01, DQ-R02, DQ-R03, DQ-R05 và DQ-R09 cách ly dữ liệu vi phạm để hạn chế ảnh hưởng đến các bản ghi hợp lệ. DQ-R04, DQ-R06, DQ-R07, DQ-R08 và DQ-R12 cảnh báo để Owner tiếp nhận và xử lý theo SLA mà không mặc định dừng toàn bộ pipeline.
- Lineage cột và thay đổi nguồn nguy hiểm nhất: Nhóm đã xác định 16 cạnh lineage cấp cột, bao gồm các quan hệ DIRECT và INDIRECT. Rủi ro được lựa chọn là thay đổi đơn vị tiền từ VND sang nghìn VND mà không được quy đổi, có thể làm sai báo cáo doanh thu và đối soát tài chính. Bước tạo đặc trưng tài xế đọc trực tiếp dữ liệu chuyến đi gốc, có nguy cơ train-serve skew nếu quá trình chuẩn hóa dữ liệu khi huấn luyện và khi chạy không nhất quán. [Chi tiết lineage](../chat-luong/lineage-cot.md).
- Hợp đồng với bên cung cấp: số ngày báo trước khi đổi kiểu hoặc đơn vị: Thời gian báo trước khi thay đổi kiểu dữ liệu hoặc đơn vị là 14 ngày. Các thay đổi cần được đánh giá tác động đến pipeline, báo cáo và mô hình trước khi triển khai. [Chi tiết hợp đồng](../chat-luong/hop-dong-chat-luong.md).
- Chi phí một lỗi theo quy tắc 1-10-100 (phòng ngừa, sửa, để lọt): Ví dụ giả định đối với lỗi sai đơn vị tiền của HK02: phòng ngừa tại nguồn tốn 1 triệu đồng để thiết lập kiểm tra đơn vị; phát hiện và sửa sau khi nạp tốn 10 triệu đồng cho điều tra, đối soát và xử lý lại dữ liệu; để lỗi lọt vào báo cáo có thể tốn 100 triệu đồng cho việc sửa báo cáo và xử lý hậu quả nghiệp vụ. Đây là các mức chi phí giả định minh họa nguyên tắc 1-10-100, không phải chi phí thực tế đã đo.
- Kết quả do trợ lý AI nháp được duyệt thế nào (skill caseco-dq-rule, caseco-dq-incident): AI hỗ trợ tạo bản nháp quy tắc và phân tích sự cố thông qua skill caseco-dq-rule và caseco-dq-incident. Người học đối chiếu nội dung với dữ liệu, kiểm tra SQL bằng labkit, xem xét ngưỡng, Owner, mức sự cố và hành động trước khi phê duyệt trong phạm vi bài lab. Giữ thông tin về nguồn AI. Không chấp nhận nguyên nhân gốc thiếu bằng chứng, không tự sửa dữ liệu nguồn và không tự đóng sự cố.
- Nhịp rà quy tắc và ngưỡng: Rà soát định kỳ hằng tháng và rà soát ngoài lịch khi thay đổi schema, đơn vị tiền, danh mục giá trị, quy trình nghiệp vụ hoặc xảy ra sự cố chất lượng dữ liệu. Mọi thay đổi ngưỡng cần được Owner phê duyệt và kiểm thử lại trước khi áp dụng.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.
