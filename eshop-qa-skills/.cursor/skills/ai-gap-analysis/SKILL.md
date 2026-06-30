---
name: ai-gap-analysis
description: Phân tích các test case/bug mà AI BỎ SÓT so với bộ test case đầy đủ (domain-testing + boundary-value-analysis), phân loại nguyên nhân, và soạn đoạn AI Critique 200-300 từ. PHẢI dùng kỹ năng này khi người dùng nói "AI gap analysis", "AI bỏ sót", "AI miss test case", "tại sao AI không tìm ra bug này", hoặc sau khi đã hoàn tất domain-testing + boundary-value-analysis cho một feature và muốn đối chiếu với bản AI generate ban đầu. Đây là yêu cầu bắt buộc của HW02 mục 6.3 và là nguồn dữ liệu chính cho skill ai-audit-report (Mục 4 - Tổng kết Độ chính xác AI, và Mục 5 - Kết luận).
---

# AI Gap Analysis

Mục đích: chứng minh bạn không chỉ "dùng AI" mà còn **đánh giá phản biện** kết quả AI đưa ra —
đây là tiêu chí chấm điểm cốt lõi của môn học ("smart and effective utilization of AI").

## Quy trình

### Bước 1 — Lấy bản gốc AI đề xuất (trước khi bạn sửa)
Mở `ai-docs/prompt_log.md`, lấy đúng prompt + output ĐẦU TIÊN cho module đang phân tích (chưa
qua chỉnh sửa của bạn). Nếu chưa log, KHÔNG được tái tạo lại từ trí nhớ — quay lại chạy đúng
prompt đó để có log trung thực.

### Bước 2 — Đối chiếu với bộ test case đầy đủ
So sánh từng test case trong `tests/test-cases/[module-slug]/TC-[PREFIX]-NNN.md` (kết quả sau
domain-testing + boundary-value-analysis + review của bạn) với danh sách AI đề xuất ban đầu.
Với mỗi TC có trong bộ đầy đủ nhưng KHÔNG có trong bản AI gốc → đó là 1 gap.

### Bước 3 — Phân loại nguyên nhân (chọn đúng 1 trong 3, có thể nhiều gap cùng nguyên nhân)

| Nguyên nhân | Dấu hiệu nhận biết | Ví dụ |
|---|---|---|
| **(a) Chất lượng prompt** | Prompt quá chung chung, không nêu input variables/domain cụ thể, không yêu cầu rõ kỹ thuật | Prompt "sinh test case cho giỏ hàng" thay vì liệt kê rõ field `quantity`, range, quan hệ với tồn kho |
| **(b) Giới hạn công cụ AI** | AI không có quyền truy cập runtime/DB thật, không biết business rule ẩn không có trong spec đưa vào prompt, hoặc model "đoán" cận hợp lý không đúng thực tế | AI không biết TTL thật của `resetToken` vì spec không ghi |
| **(c) Độ phức tạp nội tại của feature** | Feature có quan hệ liên trường, state machine, hoặc xử lý file/parsing phức tạp mà một lượt sinh test case đơn giản không bao quát hết | CSV import: lỗi parse khi 1 dòng trong mảng `products` thiếu field bắt buộc, AI chỉ test "CSV hợp lệ/rỗng" mà bỏ qua "CSV với 1 phần tử lỗi giữa nhiều phần tử hợp lệ" |

### Bước 4 — Dẫn chiếu căn cứ kỹ thuật
Mỗi gap phải có 1 dòng "căn cứ" trỏ tới: mục ISTQB syllabus (vd. "ISTQB FL §4.3 — Boundary
Value Analysis yêu cầu kiểm tra cả robustness boundary min-1/max+1"), hoặc dòng cụ thể trong
API spec, hoặc business rule bạn xác minh được qua exploratory testing. Không được nêu "AI sai"
mà không có căn cứ — đây cũng chính là format cột "(4) Lý do (ISTQB)" trong AI Audit Report.

### Bước 5 — Tổng hợp số liệu
Đếm tổng số test case AI đề xuất ban đầu, gắn verdict: VALID (đúng, dùng nguyên) / INVALID (sai,
loại bỏ) / INCOMPLETE (chấp nhận sau khi sửa). Tính tỉ lệ %. Bảng này dùng trực tiếp cho Mục 4
của `ai-audit-report`.

### Bước 6 — Soạn AI Critique (200–300 từ, bắt buộc HW02 mục 10)
Trả lời đủ 3 câu hỏi trong 1 đoạn văn liền mạch:
1. AI sai/thiên lệch/thiếu ở đâu — dẫn ví dụ cụ thể từ Bước 2-4.
2. Tại sao AI không bắt được vấn đề đó — chọn đúng nguyên nhân ở Bước 3, giải thích cơ chế
   (không chỉ nói "AI dở" mà phải giải thích NGUYÊN NHÂN KỸ THUẬT, vd. "model không có ground
   truth về dữ liệu runtime nên không thể biết TTL thật").
3. Bài học về cách phối hợp với AI rút ra được — nên cụ thể, có thể áp dụng lại (vd. "luôn cung
   cấp đầy đủ domain đã phân tích thủ công trước khi yêu cầu AI generate, thay vì để AI tự suy
   đoán domain").

Đếm số từ trước khi xuất file — phải nằm trong khoảng 200–300 từ, không hơn không kém quá xa.

## Output

- `ai-docs/gap-analysis-[module-slug].md` — dùng template trong `assets/gap-analysis-template.md`.
- Đoạn AI Critique của TOÀN BỘ 4 feature (không phải riêng từng feature) tổng hợp cuối cùng vào
  `ai-docs/ai-critique.md` khi gọi skill `ai-audit-report` — skill đó sẽ gộp các gap-analysis
  file lại để chọn ra (các) ví dụ tiêu biểu nhất cho đoạn 200-300 từ cuối cùng.

## Lưu ý quan trọng

Không "diễn" gap để cho đủ chỉ tiêu — nếu một module AI làm tốt, không bị miss gì, hãy ghi nhận
trung thực (verdict toàn VALID). Sự trung thực trong audit quan trọng hơn việc tạo ra nhiều gap
giả tạo; giảng viên có thể đối chiếu `prompt_log.md` nguyên văn.
