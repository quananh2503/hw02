---
name: ai-audit-report
description: Tổng hợp toàn bộ phiên làm việc thành 4 file kiểm toán AI bắt buộc nộp cho HW02/CS423-CSC13003 (2026 v1.0) - AI Audit Report, AI Use Disclosure Form, Privacy & Responsible AI Use Checklist, và AI Critique. PHẢI dùng kỹ năng này khi người dùng nói "audit report", "disclosure form", "tổng hợp hồ sơ AI", "chuẩn bị nộp bài", "wrap up", hoặc ở cuối buổi làm việc sau khi đã hoàn tất domain-testing + boundary-value-analysis + ai-gap-analysis + bug-reporting cho các feature. Dữ liệu nguồn lấy từ ai-docs/prompt_log.md và ai-docs/gap-analysis-*.md đã có. KHÔNG tự bịa nội dung Mục 1-2 của Disclosure Form hay phần kết luận cá nhân — những phần đó sinh viên phải tự viết theo đúng yêu cầu "Human review" của HW02.
---

# AI Audit Report — Tổng hợp cuối buổi

Đây là skill chạy SAU CÙNG, sau khi đã có dữ liệu thật từ các skill khác. Không chạy skill này
đầu buổi hoặc khi `ai-docs/prompt_log.md` còn trống — kết quả sẽ là form rỗng vô nghĩa.

## Điều kiện tiên quyết
- `ai-docs/prompt_log.md` đã có ít nhất 1 entry (tool, thời gian, prompt nguyên văn, output AI).
- Ít nhất 1 file `ai-docs/gap-analysis-[module-slug].md` đã được tạo bởi skill `ai-gap-analysis`.

## Bước 1 — Sinh `ai-docs/ai-audit-report.md`
Dùng template `assets/ai-audit-report-template.md` (giữ NGUYÊN cấu trúc 5 cột bắt buộc của môn:
Prompt + Công cụ / Output AI / Verdict / Lý do (ISTQB) / Bản SV sửa). Với MỖI artifact AI đã
sinh trong `prompt_log.md`:
1. Cột (1)-(2): copy nguyên văn prompt + output từ log — KHÔNG paraphrase (chính sách môn yêu cầu rõ).
2. Cột (3): lấy verdict (VALID/INVALID/INCOMPLETE) từ file `gap-analysis-[module].md` tương ứng.
3. Cột (4): lấy lý do + căn cứ ISTQB từ cùng file gap-analysis.
4. Cột (5): mô tả bản sửa cuối cùng, highlight phần thay đổi (vd. dùng `~~cũ~~` → `**mới**`).

Sau bảng, điền Mục 4 (Tổng kết Độ chính xác AI — đếm/tính % từ toàn bộ artifact đã audit, gộp
số liệu từ tất cả file gap-analysis) và Mục 5 (Kết luận 80-150 từ — pattern quan sát được, AI
mạnh ở đâu/yếu ở đâu, khuyến nghị). **Mục 5 phải do sinh viên tự viết** — đây là phần phản tư cá
nhân, AI có thể đề xuất draft nhưng người dùng phải đọc và chỉnh sửa thành lời văn của chính họ
trước khi chấp nhận.

## Bước 2 — Sinh `ai-docs/ai-use-disclosure-form.md`
Dùng template `assets/ai-use-disclosure-form-template.md`. Mục 3 (Prompt/nhiệm vụ chính) lấy
2-3 prompt quan trọng nhất từ `prompt_log.md` (không phải toàn bộ — đã có Phụ lục
`prompt_log.md` đầy đủ). Mục 4 (Phần cụ thể AI đóng góp) PHẢI cụ thể theo đúng ví dụ mẫu của
môn: "AI sinh TC01-TC15 ở mục X; tôi viết lại TC04 và TC11; AI KHÔNG đóng góp vào mục Y" — liệt
kê đúng TC ID thật từ `tests/test-cases/`, không viết chung chung "AI giúp nhiều việc".

## Bước 3 — Sinh `ai-docs/privacy-responsible-ai-checklist.md`
Dùng template `assets/privacy-responsible-ai-checklist.md`. Đây là checklist tick [x]/[ ] —
KHÔNG được tự động tick hộ người dùng các mục liên quan tới cam đoan cá nhân (chữ ký, "đã đọc
thoả thuận AI của môn học", "sẵn sàng vấn đáp") — phải hỏi lại người dùng đã thực hiện thật
chưa trước khi tick.

## Bước 4 — Sinh/cập nhật `ai-docs/ai-critique.md`
Gộp các đoạn AI Critique từng module (đã soạn ở skill `ai-gap-analysis` Bước 6) thành 1 đoạn
200-300 từ DUY NHẤT cho toàn bộ bài (không phải 4 đoạn riêng theo từng feature, trừ khi đề
explicit yêu cầu khác) — chọn 1-2 ví dụ tiêu biểu nhất thay vì liệt kê hết, để giữ trong giới
hạn từ. Đếm từ và xác nhận nằm trong 200-300.

## Bước 5 — Kiểm tra trước khi đóng gói nộp bài
Đối chiếu lại với HW02 mục 14 (Submission Regulations) và Assignment Policies:
- [ ] Filename zip đúng format `<StudentID>_HW02_AI_DomainTesting_<SelfAssessedGrade>.zip`
      (SelfAssessedGrade là số 3 chữ số 000-100).
- [ ] Có cả bản Markdown VÀ bản "Save-As-PDF" cho báo cáo chính và AI Audit Report.
- [ ] `README.md` có bảng self-assessment (theo template HW02 mục 15) + test summary report
      (số feature, số TC designed/executed/passed/failed/not yet executed, số bug, link demo video).
- [ ] Git commit log đã export ra file text (`ai-docs/git-commit-log.txt`).
- [ ] Tổng số file trong zip ≤ 20 file, mỗi file ≤ 20MB — nếu vượt, dùng split-and-zip.
- [ ] Mục 6 Mandatory Disclosure trong `ai-audit-report.md` đã điền nguyên văn theo mẫu, không
      bỏ trống.

## Lưu ý cuối
Skill này KHÔNG thay thế việc đọc lại toàn bộ output — theo nguyên tắc "Human review" của HW02
mục 2, sinh viên chịu trách nhiệm cuối cùng về tính chính xác của 4 file này, kể cả khi do
skill này soạn thảo.
