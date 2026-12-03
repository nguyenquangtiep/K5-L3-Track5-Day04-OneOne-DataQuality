# Nhật ký sự cố chất lượng dữ liệu · Nhóm OneOne

### DQ-1 · Thanh toán HK02 bị ghi theo nghìn đồng

**Tóm tắt:** Đã ghi nhận DQ-1 nhưng chưa xác định được nguyên nhân gốc. Phân tích dừng ở câu "vì sao" thứ 3 vì chưa đủ dữ kiện. D1 do người báo sự cố cung cấp. D2–D7 lấy từ hai file tuần 48 (`chuyen_di_tuan48.csv`, `thanh_toan_tuan48.csv`), chỉ đọc dữ liệu, không sửa gì.

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | DQ-R09 (`thanh_toan.don_vi` chỉ chấp nhận `VND`). Lỗi được phát hiện khi chạy profile.py; chưa xác định bảng thanh toán có kiểm tra `don_vi` lúc nạp dữ liệu hay không (D6 chưa đủ dữ kiện) |
| Phát hiện lúc, bởi | 03/12/2026, khoảng 12:25 · khi chạy kiểm tra chất lượng tuần 48 bằng profile.py |
| Mức độ | 2 · Người học xác nhận. Căn cứ: sự cố ảnh hưởng 15/322 bản ghi thanh toán, làm giảm độ tin cậy của dữ liệu tài chính, nhưng chưa có bằng chứng số liệu sai đã được dùng để ra quyết định tài chính quan trọng. Nâng lên mức 1 nếu xác minh được ảnh hưởng nghiêm trọng |
| Owner | Giám đốc tài chính |
| SLA | Khoanh vùng trong 4 giờ kể từ thời điểm phát hiện (mức 2), tức trước khoảng 16:25 ngày 03/12/2026 |
| Ảnh hưởng | Báo cáo doanh thu và đối soát tài chính với đối tác HK02 (theo D1) |
| Trạng thái | Mới, chưa đóng sự cố |

**Dữ kiện:** D1–D7, liệt kê bên dưới.

- **D1** (người báo cung cấp, cần xác minh mức ảnh hưởng thực tế): 15 thanh toán có đơn vị tiền ghi `nghin_VND`. Ảnh hưởng: doanh thu sai, đối soát tài chính sai.
- **D2** (đã xác minh): File thanh toán có 322 dòng. 307 dòng ghi `VND`, 15 dòng ghi `nghin_VND`. Hai loại đơn vị nằm chung một cột `so_tien`. Các dòng `nghin_VND`: TT480010, TT480036, TT480056, TT480064, TT480076, TT480078, TT480133, TT480173, TT480192, TT480194, TT480205, TT480210, TT480244, TT480245, TT480271.
- **D3** (đã xác minh): Cả 15 dòng là chuyến của đối tác **HK02**. HK02 có đúng 15 chuyến hoàn thành trong tuần, nên toàn bộ thanh toán của HK02 đều ghi `nghin_VND`. Không có đối tác nào khác bị.
- **D4** (đã xác minh): Các thanh toán lỗi trải đều 6 ngày, từ 23/11 đến 28/11. Đây không phải sự cố của riêng một ngày.
- **D5** (đã xác minh): Ở file chuyến đi, 11/15 chuyến HK02 có `gia_cuoc_vnd` đúng bằng `so_tien` nhân 1000. Ví dụ CX48011: giá cước 160000, thanh toán 160. Bốn chuyến còn lại (CX48150, CX48192, CX48230, CX48306) có giá cước 105, 26, 90, 107, đúng bằng số thanh toán chưa nhân 1000.
- **D6** (đã xác minh): Các dòng `nghin_VND` đã vào bảng thanh toán mà không bị chặn. Chưa có thông tin về các kiểm tra lúc nạp dữ liệu.
- **D7** (tính từ dữ liệu): Tổng `so_tien` của 15 dòng là 1.512. Theo nhãn nghìn đồng, số tiền thật là 1.512.000 VND. Nếu báo cáo cộng thẳng như VND thì phần HK02 bị tính thiếu 1.510.488 VND. Báo cáo hiện có quy đổi hay không thì chưa xác minh.

**5 lần vì sao**

1. Vì sao doanh thu và đối soát bị sai? Vì 15 số tiền tính theo nghìn đồng nằm chung cột với 307 số tiền tính theo đồng. Cộng mà không quy đổi theo `don_vi` thì phần HK02 bị tính thấp đi 1000 lần (D1, D2, D7).
2. Vì sao có 15 dòng tính theo nghìn đồng? Vì toàn bộ thanh toán của HK02, và chỉ của HK02, được ghi `nghin_VND` trong suốt tuần (D3, D4).
3. Vì sao thanh toán HK02 vào kho theo nghìn đồng? **Chưa đủ dữ kiện.** D5 cho thấy số theo nghìn đồng xuất hiện ở cả bảng chuyến đi, nhưng chỉ ở 4/15 chuyến. Điều đó gợi ý vấn đề nằm ở phía dữ liệu HK02, nhưng chưa đủ căn cứ để khoanh vào một bước cụ thể.
4. và 5. Chưa phân tích được, vì câu 3 chưa có câu trả lời.

**Câu hỏi về cơ chế kiểm soát:** Vì sao dữ liệu sai đơn vị không bị chặn? Vì các dòng này đã vào bảng (D6). Bảng có quy tắc kiểm tra `don_vi` lúc nạp hay không thì **chưa đủ dữ kiện**.

**Nguyên nhân gốc:** Chưa xác định · **Nhánh xương cá:** Dữ liệu đầu vào (nhánh ưu tiên điều tra, chưa xác nhận nguyên nhân gốc)

Căn cứ ưu tiên điều tra nhánh dữ liệu đầu vào: cả 15 bản ghi sai đơn vị đều thuộc đối tác HK02 (D3). Đây là dấu hiệu để định hướng điều tra, không phải bằng chứng xác nhận nguyên nhân gốc. Mức độ, Owner và nhánh xương cá do người học xác nhận ngày 03/12/2026.

#### Giả thuyết chưa kiểm chứng (không đưa vào hai mục trên)

- (a) HK02 gửi số tiền theo nghìn đồng, và phía nhận chỉ ghi nhãn đơn vị chứ không quy đổi.
- (b) Bước tích hợp riêng của HK02 xử lý khác các đối tác còn lại.
- (c) Bảng chuyến đi và bảng thanh toán lấy dữ liệu HK02 theo hai đường khác nhau. Điều này có thể giải thích vì sao 11 chuyến đã đúng đơn vị còn 4 chuyến thì không.

**Sửa ở nguồn:** (đề xuất, chờ xác minh nguyên nhân gốc) Chuẩn hoá về VND ngay ở điểm dữ liệu HK02 đi vào hệ thống CaseCo, trước khi ghi vào bảng thanh toán và bảng chuyến đi. Sau đó thống nhất bằng văn bản với HK02 về đơn vị tiền khi trao đổi dữ liệu. Không sửa tay 15 dòng hiện có. Việc xử lý dữ liệu đã nạp là quyết định của Owner.

**Quy tắc mới:** đã có dạng DQ-R09 trong `capstone/chat-luong/quy-tac-cde.md` (người học phê duyệt). Mỗi dòng trong bảng thanh toán phải có `don_vi = 'VND'`. Dòng nào khác thì cách ly lúc nạp dữ liệu và báo cho Owner. Thuộc chiều Hợp lệ, mục tiêu 100%.

Có thể bổ sung một kiểm tra chéo: `so_tien` phải khớp với `gia_cuoc_vnd` của chuyến tương ứng. Chưa đặt ngưỡng chênh lệch cho phép vì chưa có ngưỡng nào được duyệt.

**Cần hỏi thêm:** Bốn câu hỏi trong bảng dưới đây.

| Câu hỏi | Hỏi ai |
|---|---|
| HK02 gửi số tiền theo đơn vị nào? Quy ước này bắt đầu từ khi nào? Các tuần trước tuần 48 có bị không? | Người phụ trách quan hệ đối tác HK02 |
| Báo cáo doanh thu và đối soát có quy đổi theo `don_vi` không? Số liệu này đã dùng trong báo cáo hay kỳ khoá sổ nào chưa? (Câu trả lời quyết định có nâng lên mức 1 hay không) | Tài chính / Kế toán |
| Dữ liệu HK02 đi qua những bước nào để vào hai bảng? Vì sao 11 chuyến đã đúng đơn vị còn 4 chuyến thì không? Hiện có kiểm tra `don_vi` lúc nạp dữ liệu không? | Data Engineering (để lấy thông tin, không giao làm Owner) |
| Ai là Owner theo danh sách phân công đã duyệt? (Đã trả lời: người học xác nhận Giám đốc tài chính, khớp `owners.md`) | Nhóm quản trị dữ liệu |

---

Sự cố mở cho đến khi xác minh được nguyên nhân gốc và kiểm tra lại kết quả sau khi sửa. Chưa đóng sự cố.