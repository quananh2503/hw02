---
name: bug-reporting
description: Tạo bug report chuẩn và GitHub Issue khi một test case của EShop FAIL do lỗi thật của ứng dụng (không phải lỗi test script). PHẢI dùng kỹ năng này khi người dùng nói "bug", "lỗi", "phát hiện lỗi", "test fail", "report bug", "tạo github issue", hoặc khi `npx playwright test` trả về FAIL và cần xác nhận đây là defect. Tự động đính kèm screenshot (Playwright chụp tự động khi FAIL theo `only-on-failure`), cập nhật song song Traceability Matrix và Test Run Log, và nhắc commit Git riêng cho bug fix/log. Đây là yêu cầu bắt buộc HW02 mục 6.4 ("Report all discovered bugs both in the Markdown report and on GitHub Issues").
---

# Bug Reporting

## Bước 0 — Xác nhận đây là bug, không phải lỗi test
Trước khi report, loại trừ: (1) test script sai selector/data, (2) môi trường local chưa seed
đúng dữ liệu, (3) race condition do thiếu `await`/wait đúng cách trong Playwright. Chỉ report
khi hành vi thực tế của ứng dụng khác với Expected đã định nghĩa trong TC, VÀ bạn đã reproduce
lại được tối thiểu 2 lần.

## Bước 1 — Lấy screenshot
`playwright.config.js` đã cấu hình chụp screenshot tự động khi FAIL (`only-on-failure`), lưu ở
`test-results/`. Tìm đúng ảnh tương ứng với lần chạy fail, copy/giữ lại để đính kèm — KHÔNG để
ảnh tự bị Playwright xoá ở lần chạy kế tiếp.

## Bước 2 — Điền bug report
Dùng template `assets/bug-report-template.md`. Các trường bắt buộc: Title, Severity, Priority,
Module/FR, TC ID gây ra phát hiện, Preconditions, Steps to reproduce (đánh số rõ ràng, đủ để
người khác tái hiện không cần hỏi lại), Expected, Actual, Environment, Screenshot.

Thang Severity/Priority gợi ý (ISTQB-style):
- **Severity**: Critical (chặn luồng chính, mất dữ liệu) / Major (sai chức năng nhưng có
  workaround) / Minor (UI/UX, không chặn luồng) / Trivial (chính tả, layout nhỏ).
- **Priority**: P1 (fix ngay) / P2 (fix trước release) / P3 (fix khi rảnh) / P4 (backlog).

## Bước 3 — Tạo GitHub Issue
Có thể tạo thủ công trên GitHub Issues của repo nhóm, hoặc dùng `gh` CLI nếu đã cài và đã
`gh auth login`:
```bash
bash .cursor/skills/bug-reporting/scripts/new-bug-issue.sh <module-slug> <bug-report-path> <screenshot-path>
```
Script tạo issue với label `bug,<module-slug>`, đính kèm nội dung report. Số issue `#NN` do
GitHub tự sinh — đây chính là Bug ID dùng xuyên suốt báo cáo (KHÔNG tự đặt mã BUG-XXX riêng,
để tránh lệch số với GitHub thật).

## Bước 4 — Cập nhật Traceability Matrix
Thêm 1 dòng vào `ai-docs/traceability-matrix.md` (template ở `assets/traceability-matrix-template.md`):
TC ID ↔ FR ↔ GitHub Issue # ↔ Trạng thái hiện tại (Open/Fixed/Won't Fix/Duplicate).

## Bước 5 — Cập nhật Test Run Log
Thêm dòng vào `ai-docs/test-run-log.md`: timestamp, TC ID đã chạy, kết quả (Pass/Fail), issue
liên kết nếu Fail. File này là input cho bảng "test summary report" yêu cầu ở `README.md` nộp
bài (HW02 mục 14 — số TC executed/passed/failed/not yet executed, số bug).

## Bước 6 — Cập nhật báo cáo Markdown chính
Copy nội dung bug report (rút gọn) vào mục "Bug Reports" của báo cáo chính, kèm link tới GitHub
Issue — HW02 mục 6.4 yêu cầu report ở CẢ HAI nơi, không chỉ 1 trong 2.

## Bước 7 — Git commit
```
fix(<module-slug>): log bug #NN found by TC-PREFIX-NNN
```
(Dùng `fix(...)` ngay cả khi bạn chỉ LOG bug, chưa sửa code ứng dụng — vì đây là repo test, hành
động "fix" ở đây nghĩa là bổ sung test/báo cáo phản ánh đúng defect, không phải sửa source app.)

## Đầu ra tổng hợp khi feature hoàn tất
Nhắc người dùng: số bug tìm được trên mỗi feature là 1 phần của tiêu chí chấm điểm
("the quantity and quality of... bug reports" — HW02 mục 2). Không bỏ qua bug nhỏ (Minor/Trivial)
chỉ vì "không nghiêm trọng" — vẫn phải log đầy đủ.
