# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm OneOne

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều           | Bằng chứng                                                                                                                   | Phe thấy đau nhất |
| ----- | ------- | ------------------ | ---------------- | ------------------------------------------------------------------------------------------------------------------------------ | -------------------- |
| 1     | CX1001  | Sạch              | Không áp dụng | Không phát hiện vi phạm trong phạm vi kiểm tra                                                                           | Không áp dụng     |
| 2     | CX1002  | Lỗi               | Đầy đủ       | `gia_cuoc_vnd` bỏ trống dù chuyến đã hoàn thành                                                                      | Tài chính          |
| 3     | CX1003  | Sạch              | Không áp dụng | Không phát hiện vi phạm trong phạm vi kiểm tra                                                                           | Không áp dụng     |
| 4     | CX1004  | Lỗi               | Nhất quán      | Thời điểm kết thúc trước thời điểm bắt đầu                                                                        | Data Science         |
| 5     | CX1005  | Nghi vấn          | Kịp thời       | Ghi nhận sau 3 ngày, cần kiểm tra                                                                                          | Marketing            |
| 6     | CX1005  | Lỗi               | Duy nhất        | Mã chuyến `CX1005` xuất hiện hai lần, vi phạm quy định mã chuyến duy nhất                                         | Tài chính          |
| 7     | CX1007  | Nghi vấn          | Chính xác      | `gia_cuoc_vnd = 47`, thấp bất thường, cần xác minh giá thực tế                                                      | Tài chính          |
| 8     | CX1008  | Sạch              | Không áp dụng | Không phát hiện vi phạm trong phạm vi kiểm tra                                                                           | Không áp dụng     |
| 9     | CX1009  | Nghi vấn          | Chính xác      | thời gian kết thúc sau 1 tháng của thời gian đặt nhưng ghi nhận lại là trước 1 tháng của thời gian kết thúc | Data Science         |
| 10    | CX1010  | Lỗi               | Hợp lệ         | `gia_cuoc_vnd = -45000`, vi phạm quy định giá cước không âm                                                          | Tài chính          |

**Cặp chấm chéo là:** Chưa thực hiện chấm chéo do làm bài cá nhân.
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** Chưa thực hiện chấm chéo do làm bài cá nhân, nên không có dòng nào để đối chiếu.
