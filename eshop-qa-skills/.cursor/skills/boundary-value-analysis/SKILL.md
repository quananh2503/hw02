---
name: boundary-value-analysis
description: Áp dụng kỹ thuật Boundary Value Analysis - BVA (ISTQB Foundation Level §4.3) cho các input có thứ tự/khoảng giá trị (số lượng, độ dài chuỗi, ngày hết hạn, kích thước file CSV, số lần dùng coupon...) của EShop. PHẢI dùng kỹ năng này khi người dùng nói "BVA", "boundary value", "giá trị biên", hoặc ngay sau khi đã chạy xong domain-testing cho một feature có input dạng số/khoảng/độ dài. Đọc skill testing-index trước để lấy module slug/TC prefix. Tiếp tục đánh số TC từ skill domain-testing (không reset về 001). Đầu ra bắt buộc gồm bộ test case VÀ giải thích từng bước — yêu cầu chấm điểm HW02 mục 6.2.
---

# Boundary Value Analysis (BVA)

BVA chỉ áp dụng cho input có **thứ tự** (ordered domain): số, độ dài chuỗi, ngày/giờ, kích
thước mảng. Input dạng enum không thứ tự (vd. `status: pending/confirmed/...`) KHÔNG dùng BVA —
dùng State Transition Testing (xem ghi chú FR-10mb trong skill `testing-index`).

## Quy trình bắt buộc (phải xuất hiện trong báo cáo)

### Bước 1 — Chọn input có domain dạng khoảng/thứ tự
Lấy lại danh sách input đã liệt kê ở `domain-testing`, lọc ra input có range hoặc length giới
hạn. Với mỗi input còn thiếu thông tin range trong API spec (vd. `quantity` trong giỏ hàng
không được spec định nghĩa min/max), ghi rõ đây là **giả định cần xác minh** — nếu UI/API không
chặn, đó chính là ứng viên bug và cũng là nội dung cho `ai-gap-analysis`.

### Bước 2 — Xác định cận (boundaries)
Với mỗi input, xác định: `min`, `max` (nếu có), và liệt kê các giá trị cần test theo 2 trường
phái:
- **2-value BVA** (ISTQB cơ bản): `min`, `min-1` (invalid), `max`, `max+1` (invalid).
- **3-value / Robust BVA** (khuyến nghị dùng cho HW02 vì "comprehensive coverage"): thêm
  `min+1` và `max-1` để chắc chắn off-by-one không bị che bởi giá trị min/max trùng nhau khi
  range hẹp, cộng thêm 1 giá trị `nominal` ở giữa làm baseline so sánh.

### Bước 3 — Phân loại từng giá trị: hợp lệ hay không hợp lệ
`min-1` và `max+1` luôn thuộc Invalid (robustness testing — kiểm tra hệ thống có chặn đúng
không, không phải kiểm tra chức năng chính).

### Bước 4 — Với input không có cận rõ ràng trong spec
Tự đặt giả thuyết cận dựa trên: kiểu dữ liệu DB phổ biến (vd. `price` là số nguyên VNĐ → giả
định `>= 0`), giới hạn UI (input `maxlength`), hoặc business rule hợp lý (vd. `quantity` đặt
hàng không nên vượt tồn kho). Bắt buộc ghi chú "giả định, cần xác minh qua exploratory testing"
để giám khảo thấy rõ đây không phải AI bịa số ngẫu nhiên.

### Bước 5 — Map → test case + giải thích
Mỗi giá trị biên → 1 TC, tiếp nối số thứ tự từ bộ TC domain-testing đã có trong cùng module
(không tạo prefix riêng cho BVA — dùng chung `TC-[PREFIX]-NNN`, chỉ khác trường "Kỹ thuật" và
"Class/Boundary kiểm tra" trong template).

## Output bắt buộc

1. Bảng biên (boundary table) — dùng mục "Boundary Value Analysis" trong
   `../domain-testing/assets/tc-template.md`.
2. Tiếp tục file/đánh số TC trong `tests/test-cases/[module-slug]/` bằng:
   ```bash
   node ../domain-testing/scripts/new-tc-file.js <module-slug> <PREFIX>
   ```
   (script tự lấy số tiếp theo, không phân biệt domain hay BVA).
3. Cập nhật `tests/fixtures/test-data.js`: thêm các hằng số biên, đặt tên rõ ràng
   (vd. `CART_QUANTITY_MIN = 1`, `COUPON_MIN_ORDER_AMOUNT`).
4. Đoạn giải thích kỹ thuật theo 5 bước trên, chèn vào báo cáo Markdown — mục
   "Boundary Value Analysis — FR-XX".

## Ví dụ áp dụng (FR-16 — Product Import từ CSV, field `price`)

Spec không nêu range của `price` (xem `POST /api/admin/import-products`). Áp dụng Bước 4: giả
định `price >= 0` (giá không âm) và không có max rõ ràng trong spec → cận trên cần exploratory
testing để xác nhận (UI có giới hạn `Number.MAX_SAFE_INTEGER`? validate kiểu integer hay cho
phép decimal?).

| Giá trị | Phân loại | Mục đích |
|---|---|---|
| `-1` | Invalid (min-1, robustness) | Giá âm có bị từ chối không |
| `0` | Boundary (min) | Sản phẩm miễn phí — hợp lệ hay phải > 0? (giả thuyết cần xác minh) |
| `1` | min+1 | Baseline cận dưới |
| `100000` | Nominal | Giá trị điển hình |
| `999999999` | max-1/giả định | Giá rất lớn nhưng còn trong safe integer |
| `1e21` hoặc chuỗi số quá lớn | max+1/giả định | Kiểm tra overflow/kiểu dữ liệu khi parse JSON |
| `1000.5` | Biên kiểu dữ liệu | Có cho phép số thập phân không (VNĐ thường là integer) |

Đây cũng là ví dụ tốt cho `ai-gap-analysis`: nếu AI chỉ generate `price: -1, 0, 100000` mà bỏ
qua trường hợp overflow hoặc kiểu thập phân, đó là gap do "độ phức tạp tiềm ẩn của feature"
(CSV import liên quan tới parsing, không chỉ validate đơn thuần).

## Lưu ý khi dùng AI

Cũng như `domain-testing`, lưu nguyên văn prompt + output đầu tiên vào `ai-docs/prompt_log.md`.
Một lỗi thường gặp khi prompt AI làm BVA: không cho AI biết input có cận hay không — AI có xu
hướng "bịa" cận hợp lý nghe có vẻ đúng (vd. tự đặt max=100 cho quantity dù spec không nói gì).
Luôn yêu cầu AI trích dẫn rõ cận đó lấy từ đâu (spec, UI, hay giả định của AI) để bạn audit lại.
