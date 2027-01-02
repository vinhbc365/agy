# agy

Kho lưu trữ các **Skill cá nhân** dùng chung cho Antigravity (`agy` CLI / IDE) và các AI coding agent trên Ubuntu Server / Linux / macOS.

Đây là **kho gốc duy nhất** cho toàn bộ skill (kèm `assets/`). Danh mục tóm tắt và ghi chú chung được lưu tại Google Drive (`antigravity/agy/README.md`).

## Cấu trúc thư mục

```text
agy/
└── skills/
    ├── dashboard/
    │   ├── apple/
    │   │   ├── SKILL.md
    │   │   └── assets/apple.html
    │   ├── aurora/
    │   │   ├── SKILL.md
    │   │   └── assets/aurora.html
    │   ├── glassy/
    │   │   ├── SKILL.md
    │   │   └── assets/glassy.html
    │   └── google/
    │       ├── SKILL.md
    │       └── assets/google.html
    ├── login/
    │   ├── README.md
    │   └── inspired/
    │       ├── SKILL.md
    │       └── assets/inspired.html
    └── otp/
        ├── README.md
        └── liquidglass/
            ├── SKILL.md
            └── assets/liquidglass.html
```

## Danh sách Skill hiện có

| Skill | Đường dẫn | Mô tả |
| :--- | :--- | :--- |
| `apple` | `skills/dashboard/apple/` | Dashboard **Apple Liquid Glass (Apple Light Glass mặc định + Dark Glass toggle)** kèm **Floating Glass Left Sidebar** thu gọn capsule `72px` (luôn hiện ở cả split-pane, trượt drawer trên mobile), viên thuốc kính trượt, tìm nhanh `⌘K`, cây lọc trạng thái, vòng mục tiêu đồng tâm + 2×2 KPI, biểu đồ cột-miền & bảng lọc trực tiếp. |
| `aurora` | `skills/dashboard/aurora/` | Dashboard thống kê **Dark Glass mặc định (+ Apple Light Glass toggle)** với ánh sáng aurora, **Floating Glass Left Sidebar** chứa cây lọc nhanh, **5 thẻ KPI**, **3 biểu đồ cột ngang lọc chéo** & bảng dữ liệu tự mở. |
| `glassy` | `skills/dashboard/glassy/` | Dashboard **Warm Coral & Champagne Glassmorphism (Glassy Dashboard V24)** với sidebar kính đất nung thu gọn (`72px`), ô tìm AI orb `⌘K`, banner Sprint san hô kèm vòng tiến độ `68%` có avatar xoay quanh, lịch tuần tương tác, **4 `StatsCard` KPI có sparkline**, 6 nút tác vụ nhanh & biểu đồ Revenue/Channel. |
| `google` | `skills/dashboard/google/` | Dashboard **Google Material Design 3 (Material You / Workspace & Gemini)** phẳng sắc nét (`#f0f4f9` + sheet trắng / Dark Gemini `#131314`), Navigation Rail thu gọn + nút **Extended FAB `＋ Tạo mới`**, thanh tìm kiếm viên thuốc (`/`), banner tóm tắt AI kiểu Gemini, Segmented Button có `✓`, 4 thẻ KPI 4 màu Google, thanh phân bổ 4 màu & Filter Chips lọc bảng trực tiếp. |
| `inspired` | `skills/login/inspired/` | Trang đăng nhập **Glass-Inspired Liquid Glass** (Dark Dusk mặc định + Light Misty toggle), tab kéo/trượt `Sign in / Create account`, input dạng viên thuốc, nút `Sign in + →` biến hình `Signing in...`, công tắc `Enterprise SSO`, hiệu ứng sóng kính lan tỏa & OAuth `GitHub / Google`. |
| `liquidglass` | `skills/otp/liquidglass/` | Màn hình nhập mã xác thực **Liquid Glass OTP Input** (`Type · melt · verify`) không khung trên nền obsidian lưới vuông (`#07080d`), vật lý lò xo `Spring` + WebGL GLSL SDF metaball hòa tan các giọt kính thành dải sáng liên tục (có fallback Canvas 2D), tự động xác thực khi đủ 6 số (sai rung đỏ `Incorrect code` tự reset; đúng hội tụ thành huy hiệu kính vàng + dấu tick `Verified`). |

---

## Cài đặt trên Ubuntu Server (chỉ làm 1 lần)

```bash
# 1. Clone repo về máy ảo Ubuntu (dùng HTTPS hoặc SSH)
git clone https://github.com/vinhbc365/agy.git ~/agy

# 2. Chạy script gắn symlink vào ~/.gemini/config/skills/
chmod +x ~/agy/install.sh
~/agy/install.sh
```

> **Lưu ý với repo Private:**
> - Nếu clone bằng HTTPS, bạn có thể đăng nhập sẵn bằng GitHub CLI (`gh auth login`) hoặc dùng Personal Access Token (PAT).
> - Hoặc dùng SSH key (`git clone git@github.com:vinhbc365/agy.git ~/agy`).

## Cập nhật sau này

Mỗi khi có chỉnh sửa hoặc thêm skill mới trên GitHub, trên Ubuntu Server chỉ cần chạy:

```bash
cd ~/agy && git pull && ./install.sh
```

*(Script `install.sh` sẽ tự dọn symlink cũ bị gãy khi có skill đổi tên/di chuyển/xóa.)*

## Cách sử dụng trong Conversation

Mở bất kỳ conversation mới nào và nhắn:

> *"Áp dụng skill glassy cho giao diện dự án này."*
