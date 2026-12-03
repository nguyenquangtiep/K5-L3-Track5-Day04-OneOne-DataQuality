# Mức trưởng thành governance của CaseCo · Nhóm …

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | Ngày 3: TEAM.md, capstone/catalog/README.md (đã phân công Owner nghiệp vụ, Steward, Custodian cho các bộ dữ liệu) | Rà soát và gán đủ Owner cho toàn bộ 11 bộ dữ liệu trong catalog. |
| Cơ quan và quyết định | 2 | Ngày 3: capstone/van-hanh/charter-v0.md, ngay-03/lab-catalog.md (đã xác định chức danh ký duyệt và trách nhiệm từng mảng) | Hoàn thiện quy chế họp định kỳ và cơ chế leo thang cho các quyết định thay đổi dữ liệu. |
| Chính sách và tiêu chuẩn | 1 | Chưa có bằng chứng về văn bản chính sách và tiêu chuẩn được ban hành chính thức. | Viết và ban hành một chính sách cùng một tiêu chuẩn cho dữ liệu chuyến đi, kèm người duyệt và chỉ số tuân thủ. |
| Metadata và glossary | 2 | Ngày 3: capstone/catalog/README.md, capstone/thuat-ngu.md (đã lập catalog, thuật ngữ có Owner/Steward và lineage) | Đủ 10 thuật ngữ có người duyệt, hoàn tất golden record tài xế và đối chiếu lineage tự động định kỳ. |
| Chất lượng dữ liệu | 3 | capstone/chat-luong/quy-tac-cde.md, capstone/chat-luong/dq_rules.sql, capstone/chat-luong/sla.csv (12 quy tắc SQL đã chạy thành công, có ngưỡng đo lường, Owner, hành động và SLA khoanh vùng). | Xác minh nguyên nhân gốc DQ-1, áp dụng lineage và hợp đồng chất lượng trong xử lý sự cố, tự động hóa kiểm tra chất lượng định kỳ và theo dõi kết quả để tiến tới mức 4. |
| Bảo vệ dữ liệu cá nhân | 2 | Ngày 3: capstone/catalog/README.md (đã phân loại cột dữ liệu cá nhân Có/Không cho từng bảng dữ liệu) | Hoàn tất hồ sơ đánh giá tác động xử lý dữ liệu cá nhân (DPIA) và kiểm soát quyền truy cập các bảng có dữ liệu cá nhân. |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: Metadata và glossary, Chất lượng dữ liệu. CaseCo cần thống nhất định nghĩa, catalog, lineage và hợp đồng chất lượng để phòng ngừa lỗi tại nguồn, giảm ảnh hưởng đến báo cáo kinh doanh và mô hình AI. Chất lượng dữ liệu hiện đạt mức 3; mục tiêu tiếp theo là mức 4 sau khi có bằng chứng xác minh nguyên nhân gốc và áp dụng đầy đủ quy trình quản lý sự cố.
