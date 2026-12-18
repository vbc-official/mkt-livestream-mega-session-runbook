#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="160"
SKILL_SLUG="mkt-livestream-mega-session-runbook"
REPO_URL="https://github.com/vbc-official/mkt-livestream-mega-session-runbook.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Thông tin phiên Live" "Nền tảng (TikTok/Shopee/Facebook), thời lượng dự kiến, mục tiêu doanh thu (GMV) và mắt xem."
  printf '  - %s: %s\n' "Danh sách Sản phẩm & Deal" "Sản phẩm mồi (Phễu giá sốc), sản phẩm chủ lực (Key), sản phẩm combo/upsell, số lượng voucher và quà tặng."
  printf '  - %s: %s\n' "Nhân sự tham gia" "Số lượng Host/Co-host (trợ lý ghim giỏ, tung deal), kỹ thuật ánh sáng/âm thanh, CSKH trực chat."
  printf '  - %s: %s\n' "Ngân sách hỗ trợ (nếu có)" "Ngân sách chạy Ads đẩy mắt xem (Live Ads) hoặc thuê KOC xuất hiện."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng Run-of-Show chi tiết theo từng khung 15-30 phút suốt phiên Live."
  printf '%s\n' "2. [ ] Bộ Cue Card kịch bản nói và test trực tiếp cho từng mã sản phẩm (SKU)."
  printf '%s\n' "3. [ ] Bảng phân công vai trò đội ngũ (Host, Co-host, Operator, CSKH) và Tín hiệu điều phối."
  printf '%s\n' "4. [ ] Checklist Pre-flight kỹ thuật + Danh sách từ cấm & Kịch bản xử lý sự cố trên sóng."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
