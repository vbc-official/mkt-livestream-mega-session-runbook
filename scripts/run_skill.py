#!/usr/bin/env python3
"""Python runner and input validator for mkt-livestream-mega-session-runbook."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
