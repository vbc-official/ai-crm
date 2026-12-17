# Templates & Ví dụ thực tế — AI CRM

Tài liệu cung cấp các mẫu biểu sao chép nhanh (copy-ready) và một ví dụ triển khai hoàn chỉnh bằng tiếng Việt cho quy trình theo dõi khách hàng và lịch chăm sóc.

---

## Template 1: Bảng theo dõi Pipeline & Lịch Follow-up (Day 1–3–7–14–30)

| Mã KH | Tên KH / Công ty | Phân khúc RFM | Giai đoạn Pipeline | Giá trị dự kiến | Ngày chạm cuối | Mốc tiếp theo | Kênh & Hành động cụ thể | Cảnh báo Churn |
|---|---|---|---|---|---|---|---|---|
| `{ID}` | `{Ten_KH}` | `{Champions/At-Risk}` | `{Proposal}` | `{VND}` | `{DD/MM}` | `{Day 3}` | `{Zalo: Gửi case study ngành}` | `{Bình thường/Đỏ}` |

### Nhịp độ Follow-up chuẩn sau khi gửi Báo giá (Proposal)
- **Ngày 1 (Zalo + Email)**: Xác nhận đã gửi báo giá `{Ma_Bao_Gia}` và tóm tắt 3 giá trị chính.
- **Ngày 3 (Zalo)**: Gửi 1 case study ngắn của khách hàng cùng ngành + hỏi điểm cần làm rõ.
- **Ngày 7 (Call 5–7 phút)**: Gọi xác nhận tiến độ duyệt ngân sách, đề xuất buổi demo/dùng thử 15 phút.
- **Ngày 14 (Email + Zalo)**: Đề xuất gói khởi đầu tối ưu chi phí hoặc ưu đãi chốt trong tháng.
- **Ngày 30 (Zalo/Email)**: Thông báo đóng hồ sơ báo giá tạm thời, chuyển sang luồng bản tin định kỳ.

### Quy tắc kích hoạt cảnh báo Churn (Churn Triggers)
- **Cảnh báo Vàng**: Khách hàng chưa phát sinh đơn mới sau `1.2x` chu kỳ mua trung bình hoặc không phản hồi 2 lần chạm liên tiếp.
- **Cảnh báo Đỏ**: Quá `1.5x` chu kỳ mua, có `>= 2` ticket khiếu nại chưa đóng trong 30 ngày, hoặc hợp đồng còn `< 30 ngày` chưa xác nhận gia hạn.

---

## Template 2: Thư viện Kịch bản Zalo / Email / Call

### Mẫu 1 — Tin nhắn Zalo Ngày 3 (Sau báo giá)
> "Chào anh/chị `{Ten_KH}`, em là `{Ten_Sale}` từ `{Cong_Ty}`. Hôm `{Ngay_Gui}` em có gửi báo giá gói `{Ten_Goi}`. Em gửi thêm anh/chị case study bên `{KH_Tuong_Tu}` đã áp dụng và giảm `{Ket_Qua}` sau 30 ngày. Anh/chị xem qua có cần em điều chỉnh lại hạng mục nào cho sát nhu cầu bên mình không ạ?"

### Mẫu 2 — Email Ngày 14 (Đề xuất gói khởi đầu / Ưu đãi có thời hạn)
> **Tiêu đề**: Phương án triển khai tinh gọn cho `{Cong_Ty_KH}` — Hiệu lực đến `{Ngay_Het_Han}`
>
> Kính gửi anh/chị `{Ten_KH}`,
> Để hỗ trợ `{Cong_Ty_KH}` kiểm chứng hiệu quả trước khi mở rộng toàn bộ, em xin đề xuất gói khởi đầu `{Ten_Goi_Nho}` với chi phí `{Gia_Moi}` (tiết kiệm `{Ty_Le}%` so với gói tiêu chuẩn) nếu mình kích hoạt trước ngày `{Ngay_Het_Han}`. Anh/chị phản hồi giúp em để em giữ suất ưu đãi này nhé.

### Mẫu 3 — Kịch bản Call Ngày 7 (Gỡ vướng & Chốt bước tiếp)
1. **Mở đầu (15s)**: "Chào anh/chị `{Ten_KH}`, em `{Ten_Sale}` gọi trao đổi nhanh 3 phút về đề xuất `{Ten_Goi}`."
2. **Kiểm tra tiến độ (60s)**: "Không biết bên mình đã xem qua phần chi phí và lộ trình triển khai chưa, có điểm nào phòng ban liên quan đang băn khoăn không ạ?"
3. **Đề xuất bước tiếp (45s)**: "Để anh/chị dễ hình dung trước khi duyệt, thứ `{Thu}` lúc `{Gio}` em xin phép demo nhanh 15 phút trên dữ liệu mẫu của bên mình nhé?"

### Mẫu 4 — Tin nhắn giữ chân nhóm At-Risk (Churn Trigger kích hoạt)
> "Chào anh/chị `{Ten_KH}`, hệ thống bên em ghi nhận `{Cong_Ty_KH}` đã `{So_Ngay}` ngày chưa phát sinh đơn mới / giảm tần suất sử dụng `{Tinh_Nang}`. Em xin phép gửi tặng gói kiểm tra & tối ưu miễn phí cùng voucher `{Uu_Dai}` (hạn `{Ngay_Het_Han}`) để hỗ trợ team mình vận hành trơn tru hơn ạ."

---

## Ví dụ thực tế (Worked Example — B2B SaaS tại Việt Nam)

**Ngữ cảnh**: Công ty phần mềm kế toán SME tại TP.HCM có 120 lead/tháng, tỷ lệ rơi rụng sau báo giá lên tới 65% do sale chỉ gửi email một lần rồi bỏ qua.

### 1. Phân khúc RFM áp dụng cho tệp 400 khách hàng hiện hữu
- **Champions (60 KH, R <= 30 ngày, F >= 3, M >= 24 triệu/năm)**: Mời tham gia chương trình giới thiệu khách hàng mới (tặng 2 tháng sử dụng).
- **At-Risk (45 KH, R > 90 ngày chưa gia hạn/mua thêm, có >= 2 ticket hỗ trợ chậm)**: Kích hoạt cảnh báo đỏ cho CSKH gọi rà soát trong 24h.

### 2. Áp dụng lịch Follow-up cho Lead "Công ty TNHH Minh Phát" (Gói 18 triệu/năm)
- **Ngày 01/10 (Proposal)**: Gửi báo giá qua Email + nhắn Zalo xác nhận đã gửi file PDF.
- **Ngày 04/10 (Day 3 - Zalo)**: Gửi link 1 bài viết hướng dẫn xuất hóa đơn điện tử của một công ty thương mại tương tự Minh Phát.
- **Ngày 08/10 (Day 7 - Call)**: Sale gọi 5 phút, phát hiện kế toán trưởng lo ngại khâu chuyển dữ liệu từ Excel. Sale hẹn demo nhập thử 50 dòng dữ liệu.
- **Ngày 15/10 (Day 14 - Email/Zalo)**: Sau demo thành công, gửi ưu đãi miễn phí gói chuyển đổi dữ liệu trị giá 2 triệu nếu ký trước 20/10.
- **Kết quả**: Chuyển sang **Won** ngày 18/10, rút ngắn chu kỳ chốt từ 32 ngày xuống 18 ngày.
