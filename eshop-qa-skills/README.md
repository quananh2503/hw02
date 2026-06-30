# EShop QA Skills — bộ Skill cho Cursor (HW02 Domain Testing & BVA)

Bộ 6 skill (chuẩn open `SKILL.md`, tương thích Cursor Agent Skills, Claude Code, v.v.) hỗ trợ
toàn bộ quy trình HW02 — CS423/CSC13003 (Kiểm chứng Phần mềm, HCMUS): từ thiết kế test case
bằng Domain Testing + Boundary Value Analysis, đến gap analysis, bug reporting, và tổng hợp hồ
sơ AI Audit bắt buộc nộp.

## Cài đặt vào project Playwright của bạn

Cursor đọc skill từ thư mục `.cursor/skills/` ngay trong project (không có thư mục skill toàn
cục — phải copy vào từng project). Copy đúng thư mục `.cursor/skills/` này vào root của repo
`eshop-tests/` (cùng cấp với `playwright.config.js`, `package.json`):

```bash
cp -r .cursor/skills <đường-dẫn-tới-repo-eshop-tests>/.cursor/
```

Sau đó **reload Cursor window** (Cmd/Ctrl+Shift+P → "Developer: Reload Window") để Cursor nhận
skill mới. Gõ `/` trong Agent chat để xem danh sách skill và gọi thủ công, hoặc cứ nói chuyện
bình thường — Agent tự nhận diện skill phù hợp dựa trên `description` trong frontmatter.

## Danh sách skill

| Skill (gõ `/` để gọi tay) | Vai trò |
|---|---|
| `testing-index` | Bản đồ FR → module → file path. Luôn được Agent tham khảo trước các skill khác. |
| `domain-testing` | Equivalence Partitioning theo ISTQB FL §4.3 — sinh bộ test case + giải thích từng bước. |
| `boundary-value-analysis` | BVA cho input có khoảng/thứ tự — tiếp nối số TC từ domain-testing. |
| `ai-gap-analysis` | So sánh AI draft gốc vs bộ TC đầy đủ, phân loại nguyên nhân gap, soạn AI Critique. |
| `bug-reporting` | Bug report chuẩn + tạo GitHub Issue + cập nhật Traceability Matrix/Test Run Log. |
| `ai-audit-report` | Tổng hợp cuối buổi: AI Audit Report, Disclosure Form, Privacy Checklist, AI Critique. |

## Quy trình khuyến nghị cho mỗi feature (1 FR)

```
testing-index (đọc bản đồ)
   → domain-testing (TC-PREFIX-001..00N)
   → boundary-value-analysis (TC-PREFIX-00(N+1)..)
   → viết tests/e2e/[module-slug].spec.js, chạy npx playwright test
   → ai-gap-analysis (nếu cần)  +  bug-reporting (nếu test fail do bug thật)
   → git commit theo từng bước
```

Lặp lại cho cả 8 FR đã phân công (xem bảng đầy đủ trong `testing-index/SKILL.md`), sau đó gọi
`ai-audit-report` một lần duy nhất ở cuối buổi để tổng hợp toàn bộ.

## FR được phân công (Member 1)

| FR | Chức năng | Module slug | TC prefix |
|---|---|---|---|
| FR-03 | Forgot/Reset password (2 bước) | `forgot-password-reset` | `PWRESET` |
| FR-07 | Shopping cart | `shopping-cart` | `CART` |
| FR-16 | Product import từ CSV | `product-import-csv` | `CSVIMPORT` |
| FR-13 | Dashboard (Admin) | `admin-dashboard` | `DASHBOARD` |
| FR-04mb | Personal profile (Mobile) | `mobile-profile` | `MBPROFILE` |
| FR-06mb | Product detail view (Mobile) | `mobile-product-detail` | `MBPRODUCT` |
| FR-10mb | Order state machine (Mobile) | `mobile-order-state` | `MBORDERSTATE` |
| FR-11mb | Order history view (Mobile) | `mobile-order-history` | `MBORDERHISTORY` |

## Cấu trúc thư mục được tạo ra trong repo của bạn khi dùng các skill

```
eshop-tests/
├── tests/
│   ├── test-cases/[module-slug]/TC-[PREFIX]-NNN.md
│   ├── fixtures/test-data.js
│   └── e2e/[module-slug].spec.js
└── ai-docs/
    ├── prompt_log.md
    ├── gap-analysis-[module-slug].md
    ├── traceability-matrix.md
    ├── test-run-log.md
    ├── ai-audit-report.md
    ├── ai-use-disclosure-form.md
    ├── privacy-responsible-ai-checklist.md
    ├── ai-critique.md
    └── git-commit-log.txt
```

## Ghi chú quan trọng

- Các template trong `ai-audit-report/assets/` được chuyển thể trực tiếp từ 3 biểu mẫu chính
  thức của môn (AI Audit Report, AI Use Disclosure Form, Privacy & Responsible AI Use Checklist
  — FIT@HCMUS, CS423/CSC13003, 2026 v1.0). Giữ nguyên cấu trúc cột/mục bắt buộc, chỉ chuyển từ
  format bảng Word/Google Docs sang Markdown để khớp yêu cầu nộp bài bằng text-based format.
- Bộ skill này KHÔNG thay thế việc người dùng (sinh viên) review từng output AI — đây là yêu
  cầu "Human review" bắt buộc trong HW02 mục 2. Các skill được thiết kế để ép quy trình đúng kỹ
  thuật (không cho AI "tự do" generate), nhưng quyết định cuối cùng và trách nhiệm vẫn thuộc về
  người dùng.
- FR-13 (Dashboard) không có endpoint trong tài liệu API spec — skill `testing-index` đã đánh
  dấu đây là điểm cần explore/exploratory testing trước khi áp dụng Domain Testing.
- FR-10mb (Order state machine) cần kết hợp thêm State Transition Testing ngoài Domain
  Testing/BVA thuần — xem ghi chú trong `testing-index/SKILL.md`.
