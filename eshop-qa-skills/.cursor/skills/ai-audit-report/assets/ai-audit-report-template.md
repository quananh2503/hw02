# AI Audit Report — Mẫu 5 mục cho mỗi Artifact

> Khoa Công nghệ Thông tin (FIT) – Trường Đại học Khoa học Tự nhiên (HCMUS)
> CS423 / CSC13003 – Kiểm chứng Phần mềm (AI-augmented · 2026) — CHÍNH SÁCH AI · BIỂU MẪU 2026 v1.0
> Phụ lục bắt buộc đính kèm cho mọi bài tập có dùng AI (HW#01–HW#06, Seminar).
> Tham khảo: Kharbach, M. (2026). *AI Use Policy Templates for Higher Education.* CC BY-NC-SA 4.0. Bản điều chỉnh bởi FIT@HCMUS cho môn CS423/CSC13003.

## 1. Thông tin Sinh viên

| Mục | Giá trị |
|---|---|
| Họ tên sinh viên (in hoa) | |
| MSSV | |
| Lớp / Khoá | |
| Mã bài tập | HW02-AI |
| Ngày làm bài | |
| Công cụ AI đã dùng | |
| Công cụ AI đã dùng (xác nhận) | [ ] Có [ ] Không |

## 2. Hướng dẫn (đã đọc trước khi điền)

- Thêm 1 hàng cho mỗi artifact AI sinh (test case, script, checklist, OpenAPI spec, JMeter plan…).
- Dán nguyên văn prompt — KHÔNG paraphrase.
- Dán nguyên văn output AI (hoặc kèm screenshot có chú thích trong báo cáo).
- Gắn nhãn: VALID / INVALID / INCOMPLETE.
- Lý do phải dẫn chiếu slide, mục ISTQB, hoặc RFC kỹ thuật.
- Hiển thị bản sửa với phần thay đổi được tô sáng.

## 3. Bảng Audit — 1 hàng / artifact

| # | (1) Prompt + Công cụ | (2) Output AI | (3) Verdict | (4) Lý do (ISTQB) | (5) Bản SV sửa |
|---|---|---|---|---|---|
| Mẫu | Tool: AI Tool (ví dụ ChatGPT, Claude, Gemini). Thời gian: 14:32 25/02/2026. Prompt: "Sinh test case cho hàm parsePhoneNumberVN…" | TC01: parsePhoneNumberVN("0912345678") → Kỳ vọng: {prefix:84, number:912345678, valid:true} | INCOMPLETE | AI bỏ qua định dạng RFC 3966. ISTQB FL §4.3 Boundary Value Analysis yêu cầu test ranh giới định dạng. | Thêm TC: parsePhoneNumberVN("+84-91-234-5678") → Kỳ vọng: {prefix:84, number:912345678, valid:true} |
| 1 | | | | | |
| 2 | | | | | |
| 3 | | | | | |
| 4 | | | | | |
| 5 | | | | | |
| 6 | | | | | |
| 7 | | | | | |
| 8 | | | | | |
| 9 | | | | | |
| 10 | | | | | |

> Thêm hàng nếu có hơn 10 artifact (mỗi feature trong 4 feature của HW02 thường tạo ra nhiều hơn 10 artifact AI — đừng giới hạn bảng ở 10 dòng nếu thực tế nhiều hơn).

## 4. Tổng kết Độ chính xác AI

| Chỉ số | Số lượng | Tỉ lệ |
|---|---|---|
| Tổng artifact AI sinh đã audit | | |
| VALID (đúng, dùng nguyên) | | % |
| INVALID (sai; loại bỏ) | | % |
| INCOMPLETE (chấp nhận sau khi sửa) | | % |

## 5. Kết luận — Khi nào nên / không nên dùng AI?

*(Viết 80–150 chữ mô tả pattern quan sát được. AI mạnh ở đâu? AI sai ở đâu? Khuyến nghị của bạn cho việc dùng AI trong loại công việc này? — Phần này sinh viên tự viết, không để AI viết hộ.)*

## 6. Mandatory Disclosure (dán nguyên văn)

> "[Test case / script / dataset / báo cáo] này được sinh phiên bản đầu bởi [tên công cụ AI]; tôi đã rà soát và chỉnh sửa [phần X], bổ sung [edge case Y, Z]; [phần W] do tôi tự viết. AI Audit Report chi tiết đính kèm ở Phụ lục A. Tôi cam đoan không dùng AI để sinh bất kỳ artifact nào thuộc danh mục bị cấm."

## Chữ ký

| Mục | Giá trị |
|---|---|
| Họ tên sinh viên (in hoa) | |
| MSSV | |
| Lớp / Khoá | |
| Môn học | CS423 / CSC13003 – Kiểm chứng Phần mềm |
| Giảng viên | |
| Ngày | |
| Chữ ký | |

### Tham khảo
- Kharbach, M. (2026). *AI Use Policy Templates for Higher Education.* CC BY-NC-SA 4.0.
- ISTQB Foundation Level Syllabus (latest version).
- Hardman, P. (2025). *A Post-AI Learning Taxonomy.*
- Fuster Rabella, M. (2025). *OECD Education Working Paper No. 338.*
- Perkins, M., Roe, J., & Furze, L. (2025). *AI Assessment Scale.*
- Anthropic (2025). *Building reliable AI test agents* — engineering blog.
- DeepEval & Promptfoo documentation — testing frameworks for LLM systems.
