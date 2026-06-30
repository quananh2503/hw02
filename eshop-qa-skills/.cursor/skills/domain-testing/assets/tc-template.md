# Test Case File Template

> Lưu tại: `tests/test-cases/[module-slug]/TC-[PREFIX]-NNN.md`
> Một file có thể chứa nhiều TC liên quan (vd. toàn bộ partition của 1 field), miễn giữ heading riêng từng TC.

## 0. Bảng phân vùng / bảng biên (điền 1 trong 2 hoặc cả 2 tùy kỹ thuật)

### Equivalence Partitioning (nếu áp dụng domain-testing)
| Class | Mô tả | Đại diện chọn |
|---|---|---|
| VEC1 | | |
| IEC1 | | |

### Boundary Value Analysis (nếu áp dụng boundary-value-analysis)
| Biến | Min | Min+1 | Nominal | Max-1 | Max | Ghi chú robustness (min-1 / max+1) |
|---|---|---|---|---|---|---|

---

## TC-[PREFIX]-NNN

| Field | Value |
|---|---|
| **Tên test case** | |
| **FR liên quan** | |
| **Kỹ thuật** | Domain Testing (Equivalence Partitioning) / Boundary Value Analysis |
| **Class/Boundary kiểm tra** | (vd. IEC2 hoặc "max boundary của field X") |
| **Mức ưu tiên** | High / Medium / Low |
| **Tiền điều kiện** | |
| **Input (request body / form data)** | ```json\n{}\n``` |
| **Các bước thực hiện** | 1. ...\n2. ...\n3. ... |
| **Kết quả mong đợi (Expected)** | |
| **Kết quả thực tế (Actual)** | *(điền sau khi chạy)* |
| **Trạng thái** | Not Executed / Pass / Fail |
| **Lý do chọn giá trị này (rationale)** | *(bắt buộc — giải thích tại sao giá trị này đại diện cho class/boundary nêu trên)* |
| **Bug liên quan (nếu Fail)** | GitHub Issue #NN |
