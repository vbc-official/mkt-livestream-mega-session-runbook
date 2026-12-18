#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
  "id": "160",
  "slug": "mkt-livestream-mega-session-runbook",
  "title": "Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng",
  "description": "Lập kịch bản dẫn dắt chi tiết theo từng khung giờ (Run-of-Show), phân công vai trò đội ngũ (Host, Co-host, Điều phối kỹ thuật, Chốt đơn) và bộ quy tắc xử lý sự cố cho phiên Mega Livestream đạt doanh thu cao và đúng luật.",
  "category": "SEO, Nội dung, Social & Thương hiệu",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Thông tin phiên Live",
      "detail": "Nền tảng (TikTok/Shopee/Facebook), thời lượng dự kiến, mục tiêu doanh thu (GMV) và mắt xem."
    },
    {
      "field": "Danh sách Sản phẩm & Deal",
      "detail": "Sản phẩm mồi (Phễu giá sốc), sản phẩm chủ lực (Key), sản phẩm combo/upsell, số lượng voucher và quà tặng."
    },
    {
      "field": "Nhân sự tham gia",
      "detail": "Số lượng Host/Co-host (trợ lý ghim giỏ, tung deal), kỹ thuật ánh sáng/âm thanh, CSKH trực chat."
    },
    {
      "field": "Ngân sách hỗ trợ (nếu có)",
      "detail": "Ngân sách chạy Ads đẩy mắt xem (Live Ads) hoặc thuê KOC xuất hiện."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Hoạch định Cấu trúc Phễu sản phẩm và Nhịp sóng phiên Live",
      "actions": [
        "Chia phiên live thành các chu kỳ lặp lại 30-45 phút (Warm-up kéo tương tác -> Tung Deal Mồi -> Bán sản phẩm Chủ lực -> Chốt Combo/Upsell -> Đếm ngược Flash Sale).",
        "Sắp xếp thứ tự sản phẩm trong giỏ hàng (Ghim số 1 luôn là sản phẩm đang nói hoặc deal mồi giữ chân)."
      ]
    },
    {
      "stepTitle": "Soạn Kịch bản dẫn dắt cho Host và Co-host (Script & Talking Points)",
      "actions": [
        "Viết kịch bản mở phiên (0-15 phút đầu): tạo năng lượng, kêu gọi thả tim/chia sẻ, nhá hàng quà tặng khung giờ vàng.",
        "Viết bộ thẻ thông tin (Cue Card) cho từng SKU: Nỗi đau khách hàng -> Trải nghiệm/Test trực tiếp trên live -> Giá gốc vs. Giá trên live -> Thời hạn deal -> CTA chốt đơn."
      ]
    },
    {
      "stepTitle": "Lập Runbook phân vai Hậu trường và Điều phối kỹ thuật",
      "actions": [
        "Phân công rõ 4 vị trí: Host (nói & test sản phẩm), Co-host (đọc bình luận, nhắc giờ, tung hiệu ứng/chuông), Operator (ghim link, bật tắt flash sale, theo dõi chỉ số real-time), CSKH (trả lời tin nhắn, xử lý đơn lỗi).",
        "Quy định các tín hiệu tay/bảng nhắc (bảng nhắc tăng tốc, bảng báo sắp hết hàng, bảng cảnh báo từ cấm)."
      ]
    },
    {
      "stepTitle": "Kiểm tra Pre-flight Kỹ thuật và Pháp lý trước giờ G (T-60 phút)",
      "actions": [
        "Kiểm tra mạng dự phòng (2 đường truyền), micro không dây, đèn key/fill, góc máy dọc 9:16 và phông nền gọn gàng hiển thị rõ mã sản phẩm.",
        "Rà soát danh sách từ cấm nền tảng (không nhắc giá so sánh sai sự thật, không dùng từ chữa bệnh, không để lộ số điện thoại/mã QR ngân hàng cá nhân trên TikTok Shop)."
      ]
    },
    {
      "stepTitle": "Kế hoạch xử lý sự cố và Tổng kết sau Live (Post-mortem)",
      "actions": [
        "Soạn sẵn phương án dự phòng khi: tụt mắt xem đột ngột (tung mini-game/voucher 0đ), rớt mạng, hết hàng giữa chừng hoặc khách bình luận tiêu cực.",
        "Đo lường các chỉ số sau phiên: GMV, GPM (Doanh thu trên 1.000 lượt xem), Tỷ lệ giữ chân (Retention), Tỷ lệ chuyển đổi đơn và rút kinh nghiệm cho phiên sau."
      ]
    }
  ],
  "rules": [
    "Nhịp lặp lại Thông tin (Rule of 3 Minutes): Cứ mỗi 3-5 phút phải nhắc lại 1 lần tên sản phẩm đang ghim, mức ưu đãi và cách bấm giỏ hàng cho người mới vào xem.",
    "Tỷ lệ sản phẩm Phễu / Chủ lực: Dành 20% thời lượng cho Deal Mồi kéo tương tác và 80% thời lượng cho sản phẩm Chủ lực + Combo mang lại lợi nhuận.",
    "Quy tắc Minh bạch Khuyến mãi: Giá gốc niêm yết và số lượng quà tặng phải công bố rõ ràng, không tạo khan hiếm giả mạo gây khiếu nại."
  ],
  "pitfalls": [
    "Host nói liên tục 1 sản phẩm quá lâu (20-30 phút) hoặc chỉ ngồi đọc bình luận rời rạc làm người xem mới thoát ra.",
    "Không có người điều phối ghim sản phẩm đồng bộ khiến Host nói sản phẩm A nhưng trên màn hình vẫn ghim sản phẩm B.",
    "Vô tình đọc số điện thoại, nhắc tên sàn đối thủ hoặc khẳng định công dụng quá đà làm phiên live bị bóp tương tác hoặc ngắt sóng."
  ],
  "checklist": [
    "Bảng Run-of-Show chi tiết theo từng khung 15-30 phút suốt phiên Live.",
    "Bộ Cue Card kịch bản nói và test trực tiếp cho từng mã sản phẩm (SKU).",
    "Bảng phân công vai trò đội ngũ (Host, Co-host, Operator, CSKH) và Tín hiệu điều phối.",
    "Checklist Pre-flight kỹ thuật + Danh sách từ cấm & Kịch bản xử lý sự cố trên sóng."
  ]
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
