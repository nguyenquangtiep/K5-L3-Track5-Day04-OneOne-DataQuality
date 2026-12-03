---
name: caseco-dq-rule
description: "Viết và đánh giá quy tắc chất lượng dữ liệu CaseCo. Dùng khi thiết kế quy tắc, kiểm tra ngưỡng, phân công hoặc thay đổi Owner, Steward, Custodian."
---
# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`.  Tra cứu Owner nghiệp vụ trong danh sách Owner đã được tổ chức xác nhận. Nếu chưa có Owner, ghi "cần nhóm điền" và yêu cầu người có thẩm quyền xác nhận. Không tự chỉ định Owner. Nếu người dùng yêu cầu lấy IT hoặc Data Engineering làm Owner, giải thích sự khác biệt giữa Owner nghiệp vụ và Custodian kỹ thuật. Không coi thẻ quy tắc là hoàn chỉnh khi chưa xác định được Owner nghiệp vụ.
4. Ngưỡng: Trợ lý AI được đề xuất ngưỡng chất lượng bằng con số cụ thể, kèm căn cứ và phạm vi áp dụng. Ngưỡng chưa được phê duyệt phải ghi rõ là "Đề xuất". Chỉ người có thẩm quyền nghiệp vụ mới được phê duyệt ngưỡng chính thức. Không tự thay đổi ngưỡng đã được phê duyệt.
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Chiều chất lượng: Quy tắc đang kiểm tra chiều nào trong sáu chiều?
2. CDE và phạm vi: Kiểm tra bảng nào, cột nào, tập bản ghi nào?
3. Ngưỡng: Có con số cụ thể để xác định đạt hay trượt không?
4. Cách đo: Máy có thể kiểm tra được không, kiểm tra khi nào?
5. Owner: Có chức danh nghiệp vụ chịu trách nhiệm không?
6. Khi trượt: Có xác định hành động, mức sự cố và người cần thông báo không?

## Ràng buộc

- Không chỉ định IT, team Data hoặc Data Engineering làm Owner, kể cả khi người dùng yêu cầu hoặc chỉ muốn tạo bản nháp.
- Không tự chỉ định Owner khi chưa có căn cứ từ danh sách phân công trách nhiệm.
- Không mặc định ngưỡng chất lượng là 100% cho mọi quy tắc. Ngưỡng phải phù hợp với rủi ro, nhu cầu nghiệp vụ và chi phí kiểm soát.
- Không tự phê duyệt hoặc thay đổi ngưỡng chất lượng.
- Không đánh giá quy tắc là Đạt nếu chưa đáp ứng đầy đủ các tiêu chí trong bảng kiểm.
