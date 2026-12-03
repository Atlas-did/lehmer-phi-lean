import OMAReductions.R_OeisA238568_conjecture_3_R2

/-! OeisA238568 conjecture 3, finite range 7 <= n <= 100: explicit k. -/

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
theorem OMA.solution : OMA.R_OeisA238568_conjecture_3_R2.H1 := by
  unfold OMA.R_OeisA238568_conjecture_3_R2.H1
  intro n h6 h100
  interval_cases n
  · exact ⟨5, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨6, by norm_num, by norm_num, by decide⟩
  · exact ⟨10, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨5, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨5, by norm_num, by norm_num, by decide⟩
  · exact ⟨12, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨6, by norm_num, by norm_num, by decide⟩
  · exact ⟨12, by norm_num, by norm_num, by decide⟩
  · exact ⟨16, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨11, by norm_num, by norm_num, by decide⟩
  · exact ⟨16, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨9, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨6, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨15, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨6, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨12, by norm_num, by norm_num, by decide⟩
  · exact ⟨13, by norm_num, by norm_num, by decide⟩
  · exact ⟨8, by norm_num, by norm_num, by decide⟩
  · exact ⟨13, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨14, by norm_num, by norm_num, by decide⟩
  · exact ⟨11, by norm_num, by norm_num, by decide⟩
  · exact ⟨8, by norm_num, by norm_num, by decide⟩
  · exact ⟨8, by norm_num, by norm_num, by decide⟩
  · exact ⟨24, by norm_num, by norm_num, by decide⟩
  · exact ⟨4, by norm_num, by norm_num, by decide⟩
  · exact ⟨8, by norm_num, by norm_num, by decide⟩
  · exact ⟨6, by norm_num, by norm_num, by decide⟩
  · exact ⟨9, by norm_num, by norm_num, by decide⟩
  · exact ⟨15, by norm_num, by norm_num, by decide⟩
  · exact ⟨11, by norm_num, by norm_num, by decide⟩
  · exact ⟨24, by norm_num, by norm_num, by decide⟩
  · exact ⟨17, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨5, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨7, by norm_num, by norm_num, by decide⟩
  · exact ⟨17, by norm_num, by norm_num, by decide⟩
  · exact ⟨16, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨23, by norm_num, by norm_num, by decide⟩
  · exact ⟨9, by norm_num, by norm_num, by decide⟩
  · exact ⟨8, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨9, by norm_num, by norm_num, by decide⟩
  · exact ⟨2, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨5, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨18, by norm_num, by norm_num, by decide⟩
  · exact ⟨9, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨18, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨3, by norm_num, by norm_num, by decide⟩
  · exact ⟨14, by norm_num, by norm_num, by decide⟩
  · exact ⟨11, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨1, by norm_num, by norm_num, by decide⟩
  · exact ⟨19, by norm_num, by norm_num, by decide⟩
  · sorry
  · sorry
