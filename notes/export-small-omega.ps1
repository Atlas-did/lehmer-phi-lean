$ErrorActionPreference = 'Stop'
$taskRoot = Split-Path -Parent $PSScriptRoot
$taskLeanRoot = Join-Path $taskRoot 'lean\lehmer'
$taskResultRoot = Join-Path $taskRoot 'results'
$taskSources = @('Lehmer2.lean', 'Lehmer3.lean', 'Lehmer4.lean', 'Lehmer5.lean', 'LehmerSmallOmega.lean')
$taskParts = @('import Mathlib', '/-! Standalone export of the positive-integer omega-at-most-five Lehmer result. -/',
    'set_option maxHeartbeats 1000000')
foreach ($taskSource in $taskSources) {
    $taskPath = Join-Path $taskLeanRoot $taskSource
    $taskText = Get-Content -LiteralPath $taskPath -Raw -Encoding utf8
    $taskText = [regex]::Replace($taskText, '(?m)^import [^\r\n]+\r?\n', '')
    $taskParts += "/- Source: $taskSource -/`n$taskText"
}
$taskBundle = ($taskParts -join "`n`n")
$taskOutput = Join-Path $taskResultRoot 'lehmer_small_omega.lean'
Set-Content -LiteralPath $taskOutput -Value $taskBundle -Encoding utf8
$taskAudit = $taskBundle + @'

-- Boundary checks: positivity is necessary; one is included in the exclusion.
example : 2 * (0 : ℕ).totient = 0 - 1 := by norm_num
example : 2 * (1 : ℕ).totient ≠ 1 - 1 := by norm_num
#print axioms totient_ne_of_small_omega
#print axioms six_le_prime_factors_card_of_two_totient_eq
#print axioms a037225_small_omega
#check totient_ne_of_small_omega
#check six_le_prime_factors_card_of_two_totient_eq
#check a037225_small_omega
'@
Set-Content -LiteralPath (Join-Path $taskLeanRoot 'LehmerSmallOmegaBundleAudit.lean') -Value $taskAudit -Encoding utf8
Set-Content -LiteralPath (Join-Path $taskRoot 'lean\formal-conjectures\formal-conjectures-main\LehmerSmallOmegaBundleAudit.lean') -Value $taskAudit -Encoding utf8
Get-FileHash -LiteralPath $taskOutput -Algorithm SHA256
