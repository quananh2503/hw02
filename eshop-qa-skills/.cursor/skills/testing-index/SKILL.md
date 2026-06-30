---
name: testing-index
description: Kỹ năng điều phối (orchestrator) cho dự án kiểm thử EShop (HW02 - Domain Testing & Boundary Value Analysis, CS423/CSC13003, HCMUS 2026). LUÔN tham khảo kỹ năng này ĐẦU TIÊN trong mọi phiên làm việc liên quan đến testing EShop, trước khi gọi domain-testing, boundary-value-analysis, ai-gap-analysis, bug-reporting, hoặc ai-audit-report. Dùng khi người dùng nhắc tới "EShop", "HW02", một mã FR (FR-03, FR-07, FR-13, FR-16, FR-04mb, FR-06mb, FR-10mb, FR-11mb), hoặc hỏi về cấu trúc thư mục/quy ước đặt tên file của dự án. Kỹ năng này KHÔNG tự thiết kế test case — nó chỉ cung cấp bản đồ FR→module→file path mà các kỹ năng khác phải tuân theo để toàn bộ output nhất quán.
---

# Testing Index — Bản đồ dự án EShop (HW02)

Đây là "bộ não trung tâm" của bộ 6 skill kiểm thử cho HW02. Mọi skill khác (domain-testing,
boundary-value-analysis, ai-gap-analysis, bug-reporting, ai-audit-report) đều giả định Agent
đã đọc file này trước, để dùng đúng module slug, đúng TC prefix, đúng đường dẫn file.

## 1. Kiến trúc dự án (Playwright + Node.js + POM)

```
eshop-tests/
├── playwright.config.js      # headless Chrome, screenshot tự động khi FAIL (only-on-failure)
├── package.json               # npm run test:all, v.v.
├── tests/
│   ├── fixtures/test-data.js  # NGUỒN DUY NHẤT cho dữ liệu test (domain + boundary values)
│   ├── helpers/                # auth.js (loginViaUI, loginViaAPI), cart.js
│   ├── pages/                  # Page Object: BasePage, LoginPage, CartPage, ...
│   ├── e2e/                    # *.spec.js — implement test case bằng Playwright
│   └── test-cases/[module]/    # Tài liệu test case dạng Markdown (output của domain-testing & BVA)
└── ai-docs/                    # Hồ sơ kiểm toán AI bắt buộc theo HW02 mục 9-10
```

**Quy tắc bất di bất dịch:** bất kỳ giá trị biên/miền giá trị mới nào được phát hiện trong quá
trình thiết kế test case đều phải được thêm vào `tests/fixtures/test-data.js` TRƯỚC KHI viết
file `*.spec.js` tương ứng. Không hard-code giá trị biên trực tiếp trong spec file.

## 2. Bảng FR được phân công (Member 1) → Module slug → TC prefix → API liên quan

Tham chiếu API đầy đủ nằm ở tài liệu "Tài liệu Đặc tả API — EShop" (base URL `http://localhost:3000`).

| FR | Tên chức năng | Pool | Module slug (thư mục) | TC prefix | Endpoint API chính |
|---|---|---|---|---|---|
| FR-03 | Forgot password & reset password (2 bước) | A | `forgot-password-reset` | `PWRESET` | `POST /api/forgot-password`, `POST /api/reset-password` |
| FR-07 | Shopping cart | B | `shopping-cart` | `CART` | `GET /api/cart`, `POST /api/cart` |
| FR-16 | Product import từ CSV | C | `product-import-csv` | `CSVIMPORT` | `POST /api/admin/import-products` |
| FR-13 | Dashboard (Admin) | C | `admin-dashboard` | `DASHBOARD` | *(không có trong API spec — xem ghi chú bên dưới)* |
| FR-04mb | Personal profile management (Mobile) | D | `mobile-profile` | `MBPROFILE` | `GET/PUT /api/users/me` |
| FR-06mb | Product detail view (Mobile) | D | `mobile-product-detail` | `MBPRODUCT` | `GET /api/products/:id` |
| FR-10mb | Order state machine (Mobile) | D | `mobile-order-state` | `MBORDERSTATE` | `PUT /api/admin/orders/:id/status`, `PUT /api/orders/:id/cancel` |
| FR-11mb | Order history view (Mobile) | D | `mobile-order-history` | `MBORDERHISTORY` | `GET /api/orders/my-orders`, `GET /api/orders/:id` |

**Ghi chú quan trọng — FR-13 Dashboard:** API spec hiện không liệt kê endpoint dashboard
(`/api/admin/dashboard` hay tương tự). Đây là một gap cần khai báo: hoặc (a) explore UI/Network
tab để tìm endpoint thật, hoặc (b) coi đây là input cho `ai-gap-analysis` — "tool limitation: AI
không biết endpoint vì spec không cung cấp". Không tự bịa endpoint.

**Ghi chú — FR-10mb Order state machine:** đây là kỹ thuật **State Transition Testing**, không
chỉ Domain Testing/BVA thuần túy. Khi thiết kế test cho FR-10mb, dùng domain-testing/BVA cho
TỪNG trường input của mỗi transition (vd. status value hợp lệ/không hợp lệ), nhưng phải bổ sung
thêm bảng chuyển trạng thái: `pending → confirmed → shipping → delivered`, và nhánh `→ canceled`
(chỉ hợp lệ khi đơn chưa giao, theo mục 4.6 API spec).

## 3. Quy ước đặt tên file (mọi skill phải tuân theo)

| Loại artifact | Đường dẫn |
|---|---|
| Test case (Domain + BVA) | `tests/test-cases/[module-slug]/TC-[PREFIX]-NNN.md` (NNN = 001, 002, ... liên tục, không tách riêng số cho Domain và BVA) |
| Playwright spec | `tests/e2e/[module-slug].spec.js` |
| Dữ liệu test tập trung | `tests/fixtures/test-data.js` |
| Gap analysis | `ai-docs/gap-analysis-[module-slug].md` |
| Prompt log (bắt buộc, dán nguyên văn) | `ai-docs/prompt_log.md` |
| Traceability matrix | `ai-docs/traceability-matrix.md` |
| Test run log | `ai-docs/test-run-log.md` |
| AI Audit Report | `ai-docs/ai-audit-report.md` |
| AI Use Disclosure Form | `ai-docs/ai-use-disclosure-form.md` |
| Privacy & Responsible AI Checklist | `ai-docs/privacy-responsible-ai-checklist.md` |
| AI Critique (200–300 từ) | `ai-docs/ai-critique.md` |
| Bug | GitHub Issue `#NN` + dòng tương ứng trong traceability-matrix.md và test-run-log.md |

## 4. Quy trình end-to-end cho MỖI feature (1 FR)

1. Gọi **domain-testing** → sinh `TC-[PREFIX]-001..00N` (kỹ thuật Equivalence Partitioning).
2. Gọi **boundary-value-analysis** → tiếp tục đánh số `TC-[PREFIX]-00(N+1)..` cho các input có thứ tự/khoảng giá trị.
3. Viết `tests/e2e/[module-slug].spec.js` dựa trên các TC ở bước 1-2, dùng Page Object có sẵn
   trong `tests/pages/`. Cập nhật `tests/fixtures/test-data.js` nếu chưa có.
4. Chạy `npx playwright test tests/e2e/[module-slug].spec.js`.
5. Nếu phát hiện test case AI generate ban đầu thiếu hoặc test fail do bug thật → gọi
   **ai-gap-analysis** (so sánh AI draft vs bộ TC đầy đủ) và/hoặc **bug-reporting** (nếu là bug
   của ứng dụng, không phải lỗi test).
6. Git commit riêng cho từng bước (xem quy ước commit bên dưới).
7. Sau khi hoàn tất TẤT CẢ feature trong buổi làm việc → gọi **ai-audit-report** để tổng hợp
   4 file trong `ai-docs/`.

## 5. Quy ước Git commit (HW02 mục 12 — bắt buộc mỗi bước 1 commit)

```
test(<module-slug>): add domain testing test cases
test(<module-slug>): add boundary value analysis test cases
test(<module-slug>): implement playwright spec
fix(<module-slug>): bug #NN - <mô tả ngắn>
docs(<module-slug>): add ai gap analysis
docs(ai-audit): update audit report after <module-slug>
```

Sau khi hoàn tất, xuất log bằng `git log --oneline --reverse > ai-docs/git-commit-log.txt`
(yêu cầu nộp ở HW02 mục 12 và mục 14).

## 6. Khi nào KHÔNG dùng AI (theo Privacy & Responsible AI Checklist của môn)

Không paste dữ liệu cá nhân thật (email/sđt thật của bạn bè), không paste nguyên văn tài liệu có
bản quyền, không paste code của bên thứ ba có license giới hạn. Mọi prompt + output AI phải được
ghi log nguyên văn (không paraphrase) vào `ai-docs/prompt_log.md` kèm timestamp — đây là input
bắt buộc cho skill `ai-audit-report` ở cuối buổi.
