# Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng

> **Nhóm chuyên môn:** SEO, Nội dung, Social & Thương hiệu | **Kho độc lập:** `vbc-official/mkt-livestream-mega-session-runbook` | **Giấy phép:** MIT

Lập kịch bản dẫn dắt chi tiết theo từng khung giờ (Run-of-Show), phân công vai trò đội ngũ (Host, Co-host, Điều phối kỹ thuật, Chốt đơn) và bộ quy tắc xử lý sự cố cho phiên Mega Livestream đạt doanh thu cao và đúng luật.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Chuẩn bị phiên Mega Livestream ngày đôi (9.9, 10.10, 11.11, 12.12), ra mắt sản phẩm mới hoặc xả kho lớn trên TikTok Shop/Shopee Live/Facebook.
- Phiên live trước đây bị rời rạc, tụt mắt xem giữa chừng, rớt đơn do thiếu kịch bản giữ chân và điều phối giỏ hàng.
- Cần chuẩn hóa quy trình vận hành (SOP) để Host và đội hậu trường phối hợp nhịp nhàng suốt 2-6 tiếng.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `mkt-livestream-mega-session-runbook` để thực hiện: Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Chính sách bán hàng qua Livestream của TikTok Shop, Shopee Live, Facebook (chống hàng giả, không điều hướng giao dịch ngoài sàn khi chưa cho phép).
- Luật Bảo vệ quyền lợi người tiêu dùng 2023 và Nghị định 52/2013/NĐ-CP (sửa đổi bởi NĐ 85/2021/NĐ-CP) về minh bạch giá, khuyến mãi, chính sách đổi trả.
- Luật Quảng cáo sửa đổi 75/2025/QH15 về trách nhiệm thông tin trung thực của người livestream bán hàng / KOL.

## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Thông tin phiên Live** | Nền tảng (TikTok/Shopee/Facebook), thời lượng dự kiến, mục tiêu doanh thu (GMV) và mắt xem. |
| **Danh sách Sản phẩm & Deal** | Sản phẩm mồi (Phễu giá sốc), sản phẩm chủ lực (Key), sản phẩm combo/upsell, số lượng voucher và quà tặng. |
| **Nhân sự tham gia** | Số lượng Host/Co-host (trợ lý ghim giỏ, tung deal), kỹ thuật ánh sáng/âm thanh, CSKH trực chat. |
| **Ngân sách hỗ trợ (nếu có)** | Ngân sách chạy Ads đẩy mắt xem (Live Ads) hoặc thuê KOC xuất hiện. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Thông tin phiên Live": "<Nền tảng (TikTok/Shopee/Facebook), thời lượng dự>",
  "Danh sách Sản phẩm & Deal": "<Sản phẩm mồi (Phễu giá sốc), sản phẩm chủ lực (K>",
  "Nhân sự tham gia": "<Số lượng Host/Co-host (trợ lý ghim giỏ, tung dea>",
  "Ngân sách hỗ trợ (nếu có)": "<Ngân sách chạy Ads đẩy mắt xem (Live Ads) hoặc t>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Hoạch định Cấu trúc Phễu sản phẩm và Nhịp sóng phiên Live
  - Chia phiên live thành các chu kỳ lặp lại 30-45 phút (Warm-up kéo tương tác -> Tung Deal Mồi -> Bán sản phẩm Chủ lực -> Chốt Combo/Upsell -> Đếm ngược Flash Sale).
  - Sắp xếp thứ tự sản phẩm trong giỏ hàng (Ghim số 1 luôn là sản phẩm đang nói hoặc deal mồi giữ chân).

### Bước 2: Soạn Kịch bản dẫn dắt cho Host và Co-host (Script & Talking Points)
  - Viết kịch bản mở phiên (0-15 phút đầu): tạo năng lượng, kêu gọi thả tim/chia sẻ, nhá hàng quà tặng khung giờ vàng.
  - Viết bộ thẻ thông tin (Cue Card) cho từng SKU: Nỗi đau khách hàng -> Trải nghiệm/Test trực tiếp trên live -> Giá gốc vs. Giá trên live -> Thời hạn deal -> CTA chốt đơn.

### Bước 3: Lập Runbook phân vai Hậu trường và Điều phối kỹ thuật
  - Phân công rõ 4 vị trí: Host (nói & test sản phẩm), Co-host (đọc bình luận, nhắc giờ, tung hiệu ứng/chuông), Operator (ghim link, bật tắt flash sale, theo dõi chỉ số real-time), CSKH (trả lời tin nhắn, xử lý đơn lỗi).
  - Quy định các tín hiệu tay/bảng nhắc (bảng nhắc tăng tốc, bảng báo sắp hết hàng, bảng cảnh báo từ cấm).

### Bước 4: Kiểm tra Pre-flight Kỹ thuật và Pháp lý trước giờ G (T-60 phút)
  - Kiểm tra mạng dự phòng (2 đường truyền), micro không dây, đèn key/fill, góc máy dọc 9:16 và phông nền gọn gàng hiển thị rõ mã sản phẩm.
  - Rà soát danh sách từ cấm nền tảng (không nhắc giá so sánh sai sự thật, không dùng từ chữa bệnh, không để lộ số điện thoại/mã QR ngân hàng cá nhân trên TikTok Shop).

### Bước 5: Kế hoạch xử lý sự cố và Tổng kết sau Live (Post-mortem)
  - Soạn sẵn phương án dự phòng khi: tụt mắt xem đột ngột (tung mini-game/voucher 0đ), rớt mạng, hết hàng giữa chừng hoặc khách bình luận tiêu cực.
  - Đo lường các chỉ số sau phiên: GMV, GPM (Doanh thu trên 1.000 lượt xem), Tỷ lệ giữ chân (Retention), Tỷ lệ chuyển đổi đơn và rút kinh nghiệm cho phiên sau.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Nhịp lặp lại Thông tin (Rule of 3 Minutes): Cứ mỗi 3-5 phút phải nhắc lại 1 lần tên sản phẩm đang ghim, mức ưu đãi và cách bấm giỏ hàng cho người mới vào xem.
- Tỷ lệ sản phẩm Phễu / Chủ lực: Dành 20% thời lượng cho Deal Mồi kéo tương tác và 80% thời lượng cho sản phẩm Chủ lực + Combo mang lại lợi nhuận.
- Quy tắc Minh bạch Khuyến mãi: Giá gốc niêm yết và số lượng quà tặng phải công bố rõ ràng, không tạo khan hiếm giả mạo gây khiếu nại.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Host nói liên tục 1 sản phẩm quá lâu (20-30 phút) hoặc chỉ ngồi đọc bình luận rời rạc làm người xem mới thoát ra.
- [!] Không có người điều phối ghim sản phẩm đồng bộ khiến Host nói sản phẩm A nhưng trên màn hình vẫn ghim sản phẩm B.
- [!] Vô tình đọc số điện thoại, nhắc tên sàn đối thủ hoặc khẳng định công dụng quá đà làm phiên live bị bóp tương tác hoặc ngắt sóng.

### Checklist đầu ra bắt buộc
- [ ] Bảng Run-of-Show chi tiết theo từng khung 15-30 phút suốt phiên Live.
- [ ] Bộ Cue Card kịch bản nói và test trực tiếp cho từng mã sản phẩm (SKU).
- [ ] Bảng phân công vai trò đội ngũ (Host, Co-host, Operator, CSKH) và Tín hiệu điều phối.
- [ ] Checklist Pre-flight kỹ thuật + Danh sách từ cấm & Kịch bản xử lý sự cố trên sóng.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/mkt-livestream-mega-session-runbook.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\mkt-livestream-mega-session-runbook` (Windows) hoặc `~/.gemini/config/plugins/mkt-livestream-mega-session-runbook` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/mkt-livestream-mega-session-runbook/` vào `.agents/skills/mkt-livestream-mega-session-runbook` hoặc `.claude/skills/mkt-livestream-mega-session-runbook`.

### Cấu trúc tệp trong Repository
```text
mkt-livestream-mega-session-runbook/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/mkt-livestream-mega-session-runbook/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
