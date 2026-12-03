import OMAReductions.R_arxiv_2511_05603_R1
set_option maxHeartbeats 2000000 in
example : ∀ n : ℕ, 0 < n → n ≤ 10 →
    2 ≤ ((Finset.Ioo (n ^ 2) ((n + 1) ^ 2)).filter Nat.Prime).card := by
  intro n h0 h10
  interval_cases n
  · exact Finset.one_lt_card.mpr ⟨2, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 3, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨5, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 7, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨11, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 13, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨17, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 19, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨29, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 31, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨37, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 41, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨53, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 59, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨67, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 71, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨83, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 89, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
  · exact Finset.one_lt_card.mpr ⟨101, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, 103, Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by norm_num⟩, by norm_num⟩
