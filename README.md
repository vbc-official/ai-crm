# AI CRM

> **EN:** Track customer pipelines and follow-up schedules | **VI:** Theo dõi khách hàng và lịch chăm sóc
> **Target Users / Đối tượng:** Sales Teams / Doanh nghiệp bán hàng | **Group:** Có thể thu phí | **Categories:** `New Skills, Business, Automation`

Track customer pipelines and follow-up schedules. Theo dõi khách hàng và lịch chăm sóc.

---

## When to Use / Khi nào sử dụng

- Khi cần xây dựng hoặc rà soát bảng theo dõi pipeline bán hàng theo các giai đoạn `Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost`.
- Khi cần phân khúc tệp khách hàng hiện tại theo mô hình RFM (Recency, Frequency, Monetary) để ưu tiên ngân sách và nhân lực chăm sóc.
- Khi cần thiết lập lịch follow-up tự động theo mốc thời gian (Ngày 1, 3, 7, 14, 30) sau báo giá, dùng thử hoặc mua hàng.
- Khi cần bộ mẫu tin nhắn Zalo OA/cá nhân, Email chuyên nghiệp và kịch bản gọi điện (Call script) cho từng giai đoạn phễu.
- Khi cần thiết lập bộ quy tắc cảnh báo khách hàng có dấu hiệu nguội lạnh hoặc sắp rời bỏ để kích hoạt chiến dịch giữ chân.

## Workflow / Quy trình thực hiện

1. Chuẩn hóa Pipeline & Định nghĩa tiêu chí chuyển giai đoạn
2. Phân khúc khách hàng theo mô hình RFM
3. Thiết kế lịch Follow-up đa kênh (Ngày 1 - 3 - 7 - 14 - 30)
4. Thiết lập bộ kích hoạt rủi ro rời bỏ (Churn Risk Triggers)
5. Soạn thảo kịch bản Zalo / Email / Call cá nhân hóa
6. Đo lường hiệu quả & Tối ưu nhịp chăm sóc hàng tuần

## Inside This Skill / Tài liệu bên trong

- [skills/ai-crm/SKILL.md](./skills/ai-crm/SKILL.md) - Operating manual, Smart Defaults, output blueprint, and validation checklist.
- [skills/ai-crm/references/templates.md](./skills/ai-crm/references/templates.md) - Copy-ready English & Vietnamese templates and worked examples.

---

## Installation / Cài đặt

```bash
git clone https://github.com/vbc-official/ai-crm.git
```

### Antigravity (Plugin)
Copy `ai-crm/` into your plugins directory / Chép thư mục `ai-crm/` vào:
- **Windows:** `%USERPROFILE%\.gemini\config\plugins\ai-crm\`
- **macOS / Linux:** `~/.gemini/config/plugins/ai-crm/`

### Antigravity / Gemini CLI / Claude Code / Codex / Cursor (Standalone Skill)
Copy `skills/ai-crm/` into `~/.gemini/config/skills/`, `~/.claude/skills/`, or `.agents/skills/` in your project.

---

## Core Capabilities & Functional Overview / Chức năng Cốt lõi

1. **Structured AI Execution:** Loads the full operating manual in `skills/ai-crm/SKILL.md` and bilingual templates in `skills/ai-crm/references/templates.md`.
2. **Input Schema Validation:** Validates required context fields (`goal`, `context`, `audience`, `outputFormat`) before execution.
3. **5-Language CLI Tooling (`scripts/`):** Ships ready-to-run utilities in **Python, TypeScript, JavaScript, Shell, and PowerShell**.

### Sample Prompts / Câu lệnh mẫu
- *"Khi cần xây dựng hoặc rà soát bảng theo dõi pipeline bán hàng theo các giai đoạn Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost"*
- *"Khi cần phân khúc tệp khách hàng hiện tại theo mô hình RFM (Recency, Frequency, Monetary) để ưu tiên ngân sách và nhân lực chăm sóc"*
- *"Khi cần thiết lập lịch follow-up tự động theo mốc thời gian (Ngày 1, 3, 7, 14, 30) sau báo giá, dùng thử hoặc mua hàng"*

## Multi-Language CLI Runners (`scripts/`)

| Language | File | Sample Commands |
| :--- | :--- | :--- |
| **Python** | `scripts/run_skill.py` | `python scripts/run_skill.py --template input.json` / `--validate input.json` |
| **TypeScript** | `scripts/skill_runner.ts` | `node scripts/skill_runner.ts --validate input.json` |
| **JavaScript** | `scripts/validate_skill.js` | `node scripts/validate_skill.js --template input.json` |
| **Shell (Bash)** | `scripts/quickstart.sh` | `bash scripts/quickstart.sh --info` |
| **PowerShell** | `scripts/Invoke-Skill.ps1` | `pwsh -File scripts/Invoke-Skill.ps1 -Mode Info` |

---

## License / Giấy phép

Released under the **[MIT License](./LICENSE)** - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
Published by [Vietnam Enterprise Community Development Co., Ltd. (VBC)](https://github.com/vbc-official).
