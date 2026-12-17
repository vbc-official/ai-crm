# AI CRM

> **Theo dõi khách hàng và lịch chăm sóc.** - Dành cho **Doanh nghiệp bán hàng** | Phân nhóm: **Có thể thu phí** | Danh mục: `New Skills, Business, Automation`

Theo dõi khách hàng và lịch chăm sóc.

---

## Khi nào sử dụng (When to Use)

- Khi cần xây dựng hoặc rà soát bảng theo dõi pipeline bán hàng theo các giai đoạn `Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost`.
- Khi cần phân khúc tệp khách hàng hiện tại theo mô hình RFM (Recency, Frequency, Monetary) để ưu tiên ngân sách và nhân lực chăm sóc.
- Khi cần thiết lập lịch follow-up tự động theo mốc thời gian (Ngày 1, 3, 7, 14, 30) sau báo giá, dùng thử hoặc mua hàng.
- Khi cần bộ mẫu tin nhắn Zalo OA/cá nhân, Email chuyên nghiệp và kịch bản gọi điện (Call script) cho từng giai đoạn phễu.
- Khi cần thiết lập bộ quy tắc cảnh báo khách hàng có dấu hiệu nguội lạnh hoặc sắp rời bỏ để kích hoạt chiến dịch giữ chân.

## Quy trình thực hiện (Workflow)

1. Chuẩn hóa Pipeline & Định nghĩa tiêu chí chuyển giai đoạn
2. Phân khúc khách hàng theo mô hình RFM
3. Thiết kế lịch Follow-up đa kênh (Ngày 1 - 3 - 7 - 14 - 30)
4. Thiết lập bộ kích hoạt rủi ro rời bỏ (Churn Risk Triggers)
5. Soạn thảo kịch bản Zalo / Email / Call cá nhân hóa
6. Đo lường hiệu quả & Tối ưu nhịp chăm sóc hàng tuần

## Tài liệu bên trong

- [skills/ai-crm/SKILL.md](./skills/ai-crm/SKILL.md) - Hướng dẫn vận hành, Smart Defaults, cấu trúc đầu ra và Checklist kiểm chứng.
- [skills/ai-crm/references/templates.md](./skills/ai-crm/references/templates.md) - Biểu mẫu copy-ready & ví dụ thực tế tiếng Việt.

---

## Cài đặt (Installation)

```bash
git clone https://github.com/vbc-official/ai-crm.git
```

### Antigravity (dạng Plugin)
Chép thư mục `ai-crm/` vào:
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\ai-crm\`
- **macOS / Linux:** `~/.gemini/config/plugins/ai-crm/`

### Antigravity / Gemini CLI / Claude Code / Codex / Cursor (dạng Skill độc lập)
Chép thư mục `skills/ai-crm/` vào thư mục skills tương ứng (`~/.gemini/config/skills/`, `~/.claude/skills/`, hoặc `.agents/skills/` trong dự án).

---

## Giấy phép

Phát hành theo giấy phép **[MIT License](./LICENSE)** - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (Cộng đồng Doanh nghiệp Việt Nam).
Thuộc bộ sưu tập [vbc-official/ai-skills](https://github.com/vbc-official/ai-skills).
