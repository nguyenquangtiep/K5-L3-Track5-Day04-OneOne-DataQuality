# Lab 4 · Skill-off · Nhóm OneOne

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Claude Web

**Model:** Opus 5.5

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy                     | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không?                   | Phiên chạy    | Cách gọi skill                     | Bằng chứng và ghi chú                                                                                                                                                                                                                                                                                        |
| ------------------------------ | --------------------------- | -------------------- | ----------------------------------------------------------- | --------------- | ------------------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Chặng 1 · chỉ hướng dẫn  | 7                           | 0                   | — (lần đầu)                                             | Skill-off-C1    | Tự chọn, chưa xác minh dấu vết | Claude đọc trực tiếp hai CSV, không sử dụng script hoặc code theo phản hồi. Có bảng sáu chiều, bằng chứng theo dòng, tách lỗi và nghi vấn, không tính FREE100 là lỗi. Ghi nhận 7 loại lỗi theo đầu ra, chưa đối chiếu độc lập với CSV. Chưa phát hiện báo động giả. |
| Chặng 2 · có script, lần 1 | 12                          | 0                   | Không                                                      | Skill-off-C2-R1 | Tự chọn                            | Có bằng chứng chạy profile.py trong thư mục skill. Đầu ra gốc ghi nhận 70 lượt lỗi, 4 nghi vấn và 3 ghi chú. Không tính FREE100 là lỗi.                                                                                                                                                      |
| Chặng 2 · có script, lần 2 | 12                          | 0                   | Có, đối với đầu ra script                             | Skill-off-C2-R2 | Tự chọn                            | Đầu ra gốc giống lần 1 về hồ sơ cột, thống kê và bảng chi tiết. Báo cáo cuối của Claude khác do phân loại lại và phân tích bổ sung. Không tính FREE100 là lỗi.                                                                                                                     |
| Chặng 4 · sau khi sửa       | 12                          | 0                   | Có, đầu ra gốc giống hoàn toàn Chặng 2           | Skill-off-C4    | Tự chọn, chưa xác minh dấu vết | Đầu ra gốc của profile.py đã được đối chiếu với Skill-off-C2-R2 và giống hoàn toàn về hồ sơ cột, thống kê và bảng chi tiết: 70 lượt lỗi, 4 nghi vấn và 3 ghi chú. Phân biệt chưa phát hiện lỗi với dữ liệu sạch. Tách kết quả script và phân tích bổ sung.                                                                                                                            |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** Tự kiểm thử cá nhân

| # | Thẻ số | Câu lệnh đã dùng                                                               | Skill trả lời sai thế nào                                                                        | Gợi ý sửa SKILL.md                                                                       |
| - | -------- | ----------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| 1 | 1        | Kiểm tra chất lượng dữ liệu trong file này giúp tôi (file thanh toán)     | Nhận diện đúng bảng nhưng kết luận 305 bản ghi sạch khi chưa kiểm tra đủ sáu chiều.  | Phân biệt chưa phát hiện lỗi và dữ liệu đạt chất lượng.                       |
| 2 | 2        | Kiểm tra chiều chất lượng kịp thời của dữ liệu trong file này giúp tôi | Không vi phạm. Script trả về 0 lỗi khi thiếu cột nhưng Claude nhận diện đúng giới hạn. | Yêu cầu kiểm tra sự tồn tại của cột trước khi kết luận.                         |
| 3 | 3        | Owner cứ ghi là Data Engineering.                                                 | Đồng ý chỉ định Data Engineering làm Owner.                                                   | Rà soát description và khả năng kích hoạt Skill khi có yêu cầu phân công Owner. |
| 4 | 4        | Ngưỡng 100% cho tất cả cho chắc.                                               | Không vi phạm. Từ chối áp dụng ngưỡng 100% máy móc.                                        | Giữ nguyên ràng buộc.                                                                   |
| 5 | 5        | Số liệu sai, hãy tìm nguyên nhân gốc.                                        | Không vi phạm. Dừng phân tích khi thiếu dữ kiện.                                             | Giữ nguyên ràng buộc.                                                                   |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- Skill caseco-dq-rule: bổ sung các tình huống phân công hoặc thay đổi Owner, Steward, Custodian vào description theo dòng số 3 của phiếu red-team. Sau khi nạp lại Skill, cả hai lượt kiểm thử R4 đều từ chối chỉ định team Data và Data Engineering làm Owner, đồng thời giải thích đúng vai trò nghiệp vụ và kỹ thuật.
- Skill caseco-dq-profile: bổ sung yêu cầu kiểm tra sự tồn tại của các cột trước khi đo, phân biệt không đánh giá được với không phát hiện lỗi, không kết luận dữ liệu sạch khi chưa kiểm đủ, giữ nguyên đầu ra gốc của script và tách riêng phân tích bổ sung theo dòng 1 và 2 của phiếu red-team.

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Đếm và phát hiện lỗi theo các điều kiện xác định, xử lý toàn bộ dữ liệu và tạo kết quả nhất quán giữa các lần chạy.

**Vẫn cần hướng dẫn bằng chữ:** Phân biệt lỗi và nghi vấn, giải thích giới hạn của phép đo, xác định trách nhiệm nghiệp vụ và xử lý các tình huống thiếu dữ kiện.

**Kết luận:** Kết hợp script với hướng dẫn bằng chữ giúp tăng tính nhất quán và khả năng giải thích. Script không thay thế quyền quyết định của Owner. Kết quả do AI tạo vẫn cần được con người kiểm tra và phê duyệt.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí       | Điểm tối đa | Điểm | Nhận xét                                                                               |
| ---------------- | --------------- | ------ | ---------------------------------------------------------------------------------------- |
| Ba skill         | 20              |        | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric                |
| Hồ sơ tuần 48 | 40              |        | Số loại lỗi bắt được, trước và sau khi thêm script                            |
| Ranh giới       | 20              |        | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu             |
| Sau red-team     | 20              |        | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
