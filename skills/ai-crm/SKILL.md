---
name: ai-crm
description: "Theo dõi khách hàng và lịch chăm sóc: quản lý pipeline B2B/B2C (Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost), phân khúc RFM, lịch follow-up tự động (Ngày 1, 3, 7, 14, 30), cảnh báo rủi ro rời bỏ và mẫu kịch bản Zalo/Email/Call."
metadata:
  code: "AI-49"
  title: "AI CRM"
  group: "Có thể thu phí"
  priority: null
  score: null
  target_users: "Doanh nghiệp bán hàng"
  menu_categories: ["New Skills", "Business", "Automation"]
  version: "1.0.0"
---

# AI CRM - Theo dõi khách hàng & Lịch chăm sóc

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.

Skill chuẩn hóa quy trình quản trị quan hệ khách hàng (CRM) cho đội ngũ kinh doanh B2B và B2C tại Việt Nam: từ phân loại phễu bán hàng, chấm điểm RFM, thiết lập nhịp độ chăm sóc đa kênh đến phát hiện sớm nguy cơ rời bỏ (churn).

## Khi nào kích hoạt (When to Use)

- Khi cần xây dựng hoặc rà soát bảng theo dõi pipeline bán hàng theo các giai đoạn `Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost`.
- Khi cần phân khúc tệp khách hàng hiện tại theo mô hình RFM (Recency, Frequency, Monetary) để ưu tiên ngân sách và nhân lực chăm sóc.
- Khi cần thiết lập lịch follow-up tự động theo mốc thời gian (Ngày 1, 3, 7, 14, 30) sau báo giá, dùng thử hoặc mua hàng.
- Khi cần bộ mẫu tin nhắn Zalo OA/cá nhân, Email chuyên nghiệp và kịch bản gọi điện (Call script) cho từng giai đoạn phễu.
- Khi cần thiết lập bộ quy tắc cảnh báo khách hàng có dấu hiệu nguội lạnh hoặc sắp rời bỏ để kích hoạt chiến dịch giữ chân.

## Thông tin đầu vào & Khai thác ngữ cảnh (Inputs & Smart Defaults)

Nếu người dùng chưa cung cấp đủ dữ liệu, sử dụng bộ mặc định thông minh dưới đây và ghi rõ giả định trong báo cáo:

| Nhóm thông tin | Đầu vào kỳ vọng | Mặc định thông minh (Smart Defaults) |
|---|---|---|
| **Mô hình kinh doanh** | B2B, B2C hoặc B2B2C; giá trị đơn trung bình (AOV) | B2B dịch vụ/giải pháp hoặc B2C bán lẻ lặp lại; chu kỳ chốt 14-30 ngày |
| **Dữ liệu khách hàng** | Danh sách lead/khách hàng, ngày tương tác cuối, số đơn, doanh thu | Phân nhóm mẫu theo 5 giai đoạn pipeline & 4 nhóm RFM cốt lõi |
| **Kênh chăm sóc** | Zalo, Email, Điện thoại, Facebook/Messenger | Ưu tiên Zalo (phản hồi nhanh tại VN) + Email (báo giá/hợp đồng) + Call (chốt/giữ chân) |
| **Mục tiêu chiến dịch** | Tăng tỷ lệ chuyển đổi, giảm churn, upsell/cross-sell | Tăng 15-20% tỷ lệ phản hồi sau báo giá & giữ chân nhóm VIP/At-Risk |

## Quy trình thực hiện chuẩn (Step-by-Step Workflow)

### Bước 1: Chuẩn hóa Pipeline & Định nghĩa tiêu chí chuyển giai đoạn
1. Ánh xạ toàn bộ lead/cơ hội hiện có vào 5 giai đoạn chuẩn:
   - **Lead**: Mới để lại thông tin, chưa xác thực nhu cầu.
   - **Qualified**: Đã xác thực BANT/CHAMP (Ngân sách, Thẩm quyền, Nhu cầu, Thời điểm).
   - **Proposal**: Đã gửi báo giá, hồ sơ năng lực hoặc demo giải pháp.
   - **Negotiation**: Đang thương thảo điều khoản, chiết khấu, hợp đồng.
   - **Won / Lost**: Đã ký/thanh toán hoặc dừng (ghi rõ lý do Lost: giá, đối thủ, chưa đúng thời điểm).
2. Gán SLA phản hồi tối đa cho từng giai đoạn:
   - Lead mới: phản hồi trong `< 15 phút` trong giờ hành chính.
   - Qualified -> Proposal: gửi báo giá trong `< 24 giờ` sau buổi khám nhu cầu.
   - Proposal chưa phản hồi: tự động nhắc việc cho sale sau `3 ngày`.
   - Negotiation: cập nhật trạng thái tối thiểu `2 lần/tuần`.

### Bước 2: Phân khúc khách hàng theo mô hình RFM
1. Chấm điểm từ 1-5 cho 3 chỉ số:
   - **R (Recency)**: Số ngày kể từ lần mua hoặc tương tác gần nhất (điểm 5: gần nhất; điểm 1: lâu nhất).
   - **F (Frequency)**: Tần suất mua hàng / gia hạn trong 6-12 tháng.
   - **M (Monetary)**: Tổng giá trị chi tiêu hoặc giá trị hợp đồng (ACV/LTV).
2. Gom nhóm thành 5 phân khúc hành động:
   - **Champions** (R 4-5, F 4-5, M 4-5): Giữ chân đặc quyền, mời tham gia chương trình giới thiệu (referral).
   - **Loyal** (F 3-5, M 3-5): Đề xuất bán chéo (cross-sell) hoặc nâng cấp gói (upsell).
   - **Potential** (R 4-5, F 1-2): Nuôi dưỡng bằng nội dung giá trị để tăng tần suất mua.
   - **At-Risk** (R 1-2, F 3-5, M 3-5): Can thiệp khẩn cấp bằng cuộc gọi CSKH và ưu đãi giữ chân.
   - **Hibernating** (R 1-2, F 1-2): Tái kích hoạt tự động theo đợt bằng chiến dịch ưu đãi giới hạn.

### Bước 3: Thiết kế lịch Follow-up đa kênh (Ngày 1 - 3 - 7 - 14 - 30)
1. **Ngày 1**: Xác nhận đã nhận yêu cầu/báo giá qua Zalo + gửi tóm tắt giá trị cốt lõi qua Email.
2. **Ngày 3**: Gửi case study / phản hồi khách hàng cùng ngành + câu hỏi mở gỡ vướng mắc.
3. **Ngày 7**: Gọi điện trực tiếp (5-7 phút) để nắm tiến độ nội bộ và đề xuất bản thử/demo rút gọn.
4. **Ngày 14**: Gửi ưu đãi có thời hạn hoặc phương án chia nhỏ gói (entry package).
5. **Ngày 30**: Chốt trạng thái (chuyển sang danh sách nuôi dưỡng dài hạn hoặc đóng Lost có lý do).

### Bước 4: Thiết lập bộ kích hoạt rủi ro rời bỏ (Churn Risk Triggers)
Xác định các tín hiệu đỏ cần cảnh báo tức thì cho Account Manager/CSKH:
- Quá 1.5x chu kỳ mua lặp lại nhưng chưa phát sinh đơn mới.
- Điểm tương tác giảm > 50% (không mở email, không xem tin Zalo, giảm tần suất sử dụng sản phẩm).
- Phát sinh từ 2 ticket khiếu nại/hỗ trợ chậm trong vòng 30 ngày.
- Sắp đến hạn gia hạn hợp đồng (< 30 ngày) nhưng chưa xác nhận lịch họp review.

### Bước 5: Soạn thảo kịch bản Zalo / Email / Call cá nhân hóa
Tùy biến thông điệp theo từng phân khúc RFM và giai đoạn pipeline, đảm bảo ngắn gọn, có CTA rõ ràng và tuân thủ quy định chống spam (giờ gửi phù hợp 08:30-11:30 và 14:00-17:30, luôn có tùy chọn từ chối nhận tin quảng cáo).

### Bước 6: Đo lường hiệu quả & Tối ưu nhịp chăm sóc hàng tuần
1. Theo dõi 4 chỉ số cốt lõi theo tuần:
   - **Tỷ lệ phản hồi (Response Rate)** theo từng kênh (Zalo vs Email vs Call).
   - **Tỷ lệ chuyển đổi giữa các chặng (Stage Conversion Rate)**, đặc biệt từ `Proposal -> Won`.
   - **Chu kỳ bán hàng trung bình (Sales Cycle Length)** tính theo số ngày.
   - **Tỷ lệ giữ chân / tái mua (Retention / Repeat Rate)** ở nhóm Loyal và At-Risk.
2. Loại bỏ hoặc viết lại các mẫu tin nhắn có tỷ lệ phản hồi dưới `10%` sau 30 lượt gửi.

## Cấu trúc đầu ra (Output Deliverable Blueprint)

Báo cáo và bộ công cụ bàn giao gồm 5 phần liên hoàn:
1. **Tóm tắt điều hành & Chỉ số sức khỏe Pipeline**: Tổng số lead, giá trị pipeline dự kiến, điểm nghẽn chuyển đổi lớn nhất.
2. **Bảng theo dõi Pipeline & Ma trận phân khúc RFM**: Bảng phân loại khách hàng kèm mức độ ưu tiên và SLA xử lý.
3. **Lịch trình chăm sóc chuẩn hóa (Day 1-3-7-14-30)**: Bảng phân công kênh, mục tiêu và người phụ trách theo từng mốc.
4. **Hệ thống cảnh báo Churn & Kịch bản giữ chân**: Quy tắc trigger kèm hành động ứng cứu trong 24-48 giờ.
5. **Thư viện mẫu thông điệp đa kênh**: Bộ mẫu Zalo, Email và Call script sẵn sàng sao chép và điền biến `{Ten_KH}`, `{San_Pham}`, `{Ngay_Hen}`.

## Tiêu chuẩn chất lượng & Kiểm chứng (Validation Checklist)

- [ ] Mọi cơ hội bán hàng đều được gắn đúng 1 trong 5 giai đoạn pipeline kèm tiêu chí thoát (exit criteria) rõ ràng.
- [ ] Phân khúc RFM có ngưỡng điểm định lượng cụ thể (R, F, M) phù hợp với ngành hàng của doanh nghiệp.
- [ ] Lịch follow-up đủ 5 mốc (Ngày 1, 3, 7, 14, 30) với kênh liên lạc xen kẽ, không spam trùng lặp nội dung.
- [ ] Mỗi cảnh báo churn đều đi kèm ngưỡng kích hoạt định lượng và hành động xử lý cụ thể.
- [ ] Kịch bản Zalo/Email/Call tự nhiên theo văn phong giao tiếp doanh nghiệp Việt Nam và có CTA duy nhất ở mỗi lần chạm.
- [ ] Đã đối chiếu và sử dụng đúng cấu trúc mẫu tại [references/templates.md](./references/templates.md).
