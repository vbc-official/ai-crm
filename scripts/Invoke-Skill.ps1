<#
.SYNOPSIS
PowerShell runner for ai-crm.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Template', 'Validate')]
    [string]$Mode = 'Info',
    [string]$Path = ''
)

$ErrorActionPreference = 'Stop'
$SkillSlug = 'ai-crm'
$Fields = @('goal', 'context', 'audience', 'outputFormat')

$SuggestedPrompts = @(
    'Khi cần xây dựng hoặc rà soát bảng theo dõi pipeline bán hàng theo các giai đoạn Lead -> Qualified -> Proposal -> Negotiation -> Won/Lost',
    'Khi cần phân khúc tệp khách hàng hiện tại theo mô hình RFM (Recency, Frequency, Monetary) để ưu tiên ngân sách và nhân lực chăm sóc',
    'Khi cần thiết lập lịch follow-up tự động theo mốc thời gian (Ngày 1, 3, 7, 14, 30) sau báo giá, dùng thử hoặc mua hàng'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{ Slug = $SkillSlug; Title = 'AI CRM - Track customer pipelines and follow-up schedules | Theo dõi khách hàng và lịch chăm sóc'; Fields = ($Fields -join ', ') } | Format-List
    }
    'Template' {
        $out = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($f in $Fields) { $tpl[$f] = '' }
        $tpl | ConvertTo-Json | Set-Content -Path $out -Encoding UTF8
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide -Path to JSON." }
        $obj = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @($Fields | Where-Object { [string]::IsNullOrWhiteSpace([string]$obj.$_) })
        [PSCustomObject]@{ Slug = $SkillSlug; Ready = ($missing.Count -eq 0); Missing = $missing } | ConvertTo-Json
    }
}
