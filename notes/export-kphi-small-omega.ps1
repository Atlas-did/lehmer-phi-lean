$ErrorActionPreference = 'Stop'
$taskRoot = Split-Path -Parent $PSScriptRoot
$taskLeanRoot = Join-Path $taskRoot 'lean\lehmer'
$taskResults = Join-Path $taskRoot 'results'
& (Join-Path $PSScriptRoot 'export-small-omega.ps1') | Out-Null
$taskBase = Get-Content -LiteralPath (Join-Path $taskResults 'lehmer_small_omega.lean') -Raw -Encoding utf8
$taskExtension = Get-Content -LiteralPath (Join-Path $taskLeanRoot 'KPhiSmallOmega.lean') -Raw -Encoding utf8
$taskExtension = [regex]::Replace($taskExtension, '(?m)^import [^\r\n]+\r?\n', '')
$taskBundle = $taskBase + "`n/- Source: KPhiSmallOmega.lean -/`n" + $taskExtension
$taskOutput = Join-Path $taskResults 'kphi_small_omega.lean'
Set-Content -LiteralPath $taskOutput -Value $taskBundle -Encoding utf8
$taskAudit = $taskBundle + @'

-- The excluded boundaries are real exceptions to overly broad statements.
example : 2 * (0 : ℕ).totient = 0 - 1 := by norm_num
example : 1 * (3 : ℕ).totient = 3 - 1 := by
  rw [Nat.totient_prime (by norm_num : Nat.Prime 3)]
example : (3 : ℕ).totient ∣ 3 - 1 := by
  simpa only [Nat.totient_prime (by norm_num : Nat.Prime 3)] using (dvd_refl (3 - 1 : ℕ))
#print axioms LehmerK.totient_lower_bound
#print axioms LehmerK.k_totient_ne_of_small_omega
#print axioms LehmerK.totient_not_dvd_pred
#print axioms LehmerK.six_le_prime_factors_card
#print axioms LehmerK.a037225_small_omega
#check LehmerK.k_totient_ne_of_small_omega
#check LehmerK.totient_not_dvd_pred
#check LehmerK.a037225_small_omega
'@
Set-Content -LiteralPath (Join-Path $taskLeanRoot 'KPhiSmallOmegaBundleAudit.lean') -Value $taskAudit -Encoding utf8
Set-Content -LiteralPath (Join-Path $taskRoot 'lean\formal-conjectures\formal-conjectures-main\KPhiSmallOmegaBundleAudit.lean') -Value $taskAudit -Encoding utf8
Get-FileHash -LiteralPath $taskOutput -Algorithm SHA256
