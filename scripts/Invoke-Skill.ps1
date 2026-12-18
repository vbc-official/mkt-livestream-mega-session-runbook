<#
.SYNOPSIS
PowerShell runner for standalone skill repository mkt-livestream-mega-session-runbook.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/mkt-livestream-mega-session-runbook'
)

$ErrorActionPreference = 'Stop'
$SkillId = '160'
$SkillSlug = 'mkt-livestream-mega-session-runbook'
$RepoUrl = 'https://github.com/vbc-official/mkt-livestream-mega-session-runbook.git'

$RequiredInputs = @(
    @{ Field = 'Thông tin phiên Live'; Detail = 'Nền tảng (TikTok/Shopee/Facebook), thời lượng dự kiến, mục tiêu doanh thu (GMV) và mắt xem.' },
    @{ Field = 'Danh sách Sản phẩm & Deal'; Detail = 'Sản phẩm mồi (Phễu giá sốc), sản phẩm chủ lực (Key), sản phẩm combo/upsell, số lượng voucher và quà tặng.' },
    @{ Field = 'Nhân sự tham gia'; Detail = 'Số lượng Host/Co-host (trợ lý ghim giỏ, tung deal), kỹ thuật ánh sáng/âm thanh, CSKH trực chat.' },
    @{ Field = 'Ngân sách hỗ trợ (nếu có)'; Detail = 'Ngân sách chạy Ads đẩy mắt xem (Live Ads) hoặc thuê KOC xuất hiện.' }
)
$Checklist = @(
    'Bảng Run-of-Show chi tiết theo từng khung 15-30 phút suốt phiên Live.',
    'Bộ Cue Card kịch bản nói và test trực tiếp cho từng mã sản phẩm (SKU).',
    'Bảng phân công vai trò đội ngũ (Host, Co-host, Operator, CSKH) và Tín hiệu điều phối.',
    'Checklist Pre-flight kỹ thuật + Danh sách từ cấm & Kịch bản xử lý sự cố trên sóng.'
)

$WorkflowSteps = @(
    @{ Step = 'Hoạch định Cấu trúc Phễu sản phẩm và Nhịp sóng phiên Live'; Actions = @('Chia phiên live thành các chu kỳ lặp lại 30-45 phút (Warm-up kéo tương tác -> Tung Deal Mồi -> Bán sản phẩm Chủ lực -> Chốt Combo/Upsell -> Đếm ngược Flash Sale).', 'Sắp xếp thứ tự sản phẩm trong giỏ hàng (Ghim số 1 luôn là sản phẩm đang nói hoặc deal mồi giữ chân).') },
    @{ Step = 'Soạn Kịch bản dẫn dắt cho Host và Co-host (Script & Talking Points)'; Actions = @('Viết kịch bản mở phiên (0-15 phút đầu): tạo năng lượng, kêu gọi thả tim/chia sẻ, nhá hàng quà tặng khung giờ vàng.', 'Viết bộ thẻ thông tin (Cue Card) cho từng SKU: Nỗi đau khách hàng -> Trải nghiệm/Test trực tiếp trên live -> Giá gốc vs. Giá trên live -> Thời hạn deal -> CTA chốt đơn.') },
    @{ Step = 'Lập Runbook phân vai Hậu trường và Điều phối kỹ thuật'; Actions = @('Phân công rõ 4 vị trí: Host (nói & test sản phẩm), Co-host (đọc bình luận, nhắc giờ, tung hiệu ứng/chuông), Operator (ghim link, bật tắt flash sale, theo dõi chỉ số real-time), CSKH (trả lời tin nhắn, xử lý đơn lỗi).', 'Quy định các tín hiệu tay/bảng nhắc (bảng nhắc tăng tốc, bảng báo sắp hết hàng, bảng cảnh báo từ cấm).') },
    @{ Step = 'Kiểm tra Pre-flight Kỹ thuật và Pháp lý trước giờ G (T-60 phút)'; Actions = @('Kiểm tra mạng dự phòng (2 đường truyền), micro không dây, đèn key/fill, góc máy dọc 9:16 và phông nền gọn gàng hiển thị rõ mã sản phẩm.', 'Rà soát danh sách từ cấm nền tảng (không nhắc giá so sánh sai sự thật, không dùng từ chữa bệnh, không để lộ số điện thoại/mã QR ngân hàng cá nhân trên TikTok Shop).') },
    @{ Step = 'Kế hoạch xử lý sự cố và Tổng kết sau Live (Post-mortem)'; Actions = @('Soạn sẵn phương án dự phòng khi: tụt mắt xem đột ngột (tung mini-game/voucher 0đ), rớt mạng, hết hàng giữa chừng hoặc khách bình luận tiêu cực.', 'Đo lường các chỉ số sau phiên: GMV, GPM (Doanh thu trên 1.000 lượt xem), Tỷ lệ giữ chân (Retention), Tỷ lệ chuyển đổi đơn và rút kinh nghiệm cho phiên sau.') }
)
$Rules = @(
    'Nhịp lặp lại Thông tin (Rule of 3 Minutes): Cứ mỗi 3-5 phút phải nhắc lại 1 lần tên sản phẩm đang ghim, mức ưu đãi và cách bấm giỏ hàng cho người mới vào xem.',
    'Tỷ lệ sản phẩm Phễu / Chủ lực: Dành 20% thời lượng cho Deal Mồi kéo tương tác và 80% thời lượng cho sản phẩm Chủ lực + Combo mang lại lợi nhuận.',
    'Quy tắc Minh bạch Khuyến mãi: Giá gốc niêm yết và số lượng quà tặng phải công bố rõ ràng, không tạo khan hiếm giả mạo gây khiếu nại.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kịch bản và Runbook vận hành phiên Mega Livestream bán hàng'
            Category = 'SEO, Nội dung, Social & Thương hiệu'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
