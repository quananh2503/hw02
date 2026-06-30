---
name: domain-testing
description: Áp dụng kỹ thuật Domain Testing / Equivalence Class Partitioning (ISTQB Foundation Level §4.3, black-box technique) để thiết kế bộ test case cho MỘT field hoặc MỘT chức năng cụ thể của EShop. PHẢI dùng kỹ năng này bất cứ khi nào người dùng nói "domain test", "phân vùng tương đương", "equivalence partitioning", "thiết kế test case cho FR-XX", hoặc bắt đầu kiểm thử bất kỳ field nào (email, password, OTP/resetToken, quantity giỏ hàng, file CSV, trạng thái đơn hàng, v.v.). Đọc skill testing-index trước để lấy module slug/TC prefix/API endpoint đúng. Đầu ra bắt buộc gồm cả bộ test case VÀ một đoạn giải thích từng bước cách áp dụng kỹ thuật — đây là yêu cầu chấm điểm của HW02 mục 6.1.
---

# Domain Testing (Equivalence Partitioning)

Mục tiêu: với mỗi input/field của feature đang test, chia miền giá trị thành các lớp tương
đương rồi chọn đại diện — KHÔNG phải đoán bừa giá trị, và KHÔNG phải chỉ hỏi AI một câu
"sinh test case cho tính năng X" rồi dán nguyên kết quả (vi phạm "AI-First nhưng không phải
black-box" của HW02 mục 2).

## Quy trình 6 bước bắt buộc (phải xuất hiện trong báo cáo)

### Bước 1 — Liệt kê biến đầu vào (input variables)
Lấy từ API spec (body JSON, query string), từ UI form, và từ business rule không thể hiện
trong code (ví dụ: "mật khẩu phải đổi khác mật khẩu cũ" — rule ẩn, không có trong API spec,
phải tự suy luận hoặc hỏi). Liệt kê dạng bảng: tên biến | nguồn (spec/UI/rule ẩn) | kiểu dữ liệu.

### Bước 2 — Xác định domain của từng biến
Domain = tập giá trị hợp lệ theo kiểu dữ liệu + ràng buộc nghiệp vụ. Ví dụ với
`resetToken` (FR-03): theo API spec là chuỗi 6 ký tự số (`"123456"`), domain hợp lệ =
chuỗi đúng 6 digit khớp với token đã sinh, còn lại đều invalid.

### Bước 3 — Phân vùng tương đương (Valid Equivalence Class / Invalid Equivalence Class)
Mỗi biến → ít nhất 1 VEC và 1-N IEC tùy số kiểu lỗi khác nhau (sai kiểu dữ liệu, sai độ dài,
sai định dạng, rỗng/null, hết hạn, đã dùng rồi...). Quy tắc ISTQB: KHÔNG gộp hai lý do
invalid khác nhau vào cùng 1 class (vd. "email sai định dạng" và "email đã tồn tại" là 2 IEC
khác nhau vì chúng kiểm tra 2 đường code khác nhau).

### Bước 4 — Phân tích quan hệ liên trường (nếu có)
Nếu 2+ input phụ thuộc lẫn nhau (vd. FR-03: `resetToken` chỉ valid khi đúng `email` đã yêu cầu
OTP và token chưa hết hạn/chưa dùng), dùng domain analysis matrix: liệt kê tổ hợp
(email valid/invalid) × (token valid/invalid/expired/used) thay vì test độc lập từng biến.

### Bước 5 — Chọn test case đại diện cho từng class
Nguyên tắc "best representative": với VEC chọn giá trị điển hình (không phải giá trị biên —
đó là việc của skill `boundary-value-analysis`); với mỗi IEC chọn 1 giá trị gây đúng loại lỗi
đó, không trộn.

### Bước 6 — Map → test case + giải thích lựa chọn
Mỗi test case phải có dòng "Lý do chọn" giải thích tại sao giá trị này đại diện cho class nào —
đây là phần bắt buộc nộp theo HW02 mục 6.1 ("Provide a detailed, step-by-step explanation").

## Output bắt buộc

1. **Bảng phân vùng** (input → VEC/IEC) — đặt ở đầu file test case, trước bảng TC.
2. **File test case**: `tests/test-cases/[module-slug]/TC-[PREFIX]-001.md` trở đi, dùng đúng
   format trong `assets/tc-template.md`. Có thể gộp nhiều TC liên quan trong 1 file hoặc 1
   file/TC tùy độ phức tạp — nếu gộp, vẫn giữ heading riêng từng TC.
3. **Cập nhật `tests/fixtures/test-data.js`**: thêm object chứa các giá trị valid/invalid vừa
   xác định, đặt tên theo module (vd. `pwResetData`, `cartData`).
4. **Đoạn giải thích kỹ thuật** (3.6 bước ở trên, viết ngắn gọn theo dữ liệu thực tế của
   feature) — chèn vào báo cáo Markdown chính của HW02, mục "Domain Testing — FR-XX".

Dùng script scaffold để tự tăng số TC và không trùng ID:
```bash
node .cursor/skills/domain-testing/scripts/new-tc-file.js <module-slug> <prefix>
```

## Ví dụ áp dụng (FR-03 — Forgot/Reset Password, 2 bước)

Bước 1: input của bước 1 (`POST /api/forgot-password`) = `email`. Input của bước 2
(`POST /api/reset-password`) = `email`, `resetToken`, `newPassword`.

Bước 2-3 (rút gọn cho `resetToken`):

| Class | Mô tả | Đại diện |
|---|---|---|
| VEC1 | Token đúng 6 digit, khớp token vừa sinh, chưa hết hạn, chưa dùng | `resetToken` lấy từ response bước 1 |
| IEC1 | Token đúng định dạng nhưng SAI giá trị (không khớp) | `"000000"` (giả định không trùng) |
| IEC2 | Token sai định dạng (không phải 6 digit số) | `"abc123"` |
| IEC3 | Token rỗng/null | `""` / thiếu field |
| IEC4 | Token đã hết hạn (cần biết TTL thật — nếu spec không nói, đây là *gap* cần đưa vào ai-gap-analysis) | chờ quá TTL rồi gọi lại |
| IEC5 | Token đã được dùng để reset thành công 1 lần, dùng lại lần 2 | gọi `reset-password` 2 lần liên tiếp |

Đây cũng là ví dụ điển hình cho domain analysis matrix (Bước 4) vì `resetToken` phụ thuộc vào
`email` đã request OTP trước đó hay chưa.

## Lưu ý khi dùng AI (để phục vụ ai-gap-analysis sau này)

- LUÔN lưu **nguyên văn prompt đầu tiên** gửi cho AI và **output đầu tiên** AI trả về (trước khi
  bạn chỉnh sửa) vào `ai-docs/prompt_log.md` — vì skill `ai-gap-analysis` cần so sánh bản gốc
  này với bộ test case cuối cùng để tìm gap.
- Không gửi prompt kiểu "sinh test case cho tính năng quên mật khẩu" (quá chung chung — vi phạm
  nguyên tắc AI-First của HW02 mục 2). Prompt phải nêu rõ: input variables đã liệt kê ở Bước 1,
  domain đã xác định ở Bước 2, và yêu cầu AI áp dụng equivalence partitioning theo đúng các bước
  trên — AI là "trợ lý có kỷ luật", không phải hộp đen.
