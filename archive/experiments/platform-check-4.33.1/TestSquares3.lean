import Mathlib

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
example : ∀ n : ℕ, 0 < n → n ≤ 100 →
    2 ≤ ((Finset.Ioo (n ^ 2) ((n + 1) ^ 2)).filter Nat.Prime).card := by
  intro n h0 h100
  interval_cases n
  · refine Finset.one_lt_card.mpr ⟨2, ?_, 3, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5, ?_, 7, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨11, ?_, 13, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨17, ?_, 19, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨29, ?_, 31, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨37, ?_, 41, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨53, ?_, 59, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨67, ?_, 71, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨83, ?_, 89, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨101, ?_, 103, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨127, ?_, 131, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨149, ?_, 151, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨173, ?_, 179, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨197, ?_, 199, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨227, ?_, 229, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨257, ?_, 263, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨293, ?_, 307, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨331, ?_, 337, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨367, ?_, 373, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨401, ?_, 409, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨443, ?_, 449, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨487, ?_, 491, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨541, ?_, 547, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨577, ?_, 587, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨631, ?_, 641, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨677, ?_, 683, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨733, ?_, 739, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨787, ?_, 797, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨853, ?_, 857, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨907, ?_, 911, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨967, ?_, 971, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1031, ?_, 1033, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1091, ?_, 1093, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1163, ?_, 1171, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1229, ?_, 1231, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1297, ?_, 1301, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1373, ?_, 1381, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1447, ?_, 1451, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1523, ?_, 1531, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1601, ?_, 1607, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1693, ?_, 1697, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1777, ?_, 1783, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1861, ?_, 1867, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨1949, ?_, 1951, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2027, ?_, 2029, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2129, ?_, 2131, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2213, ?_, 2221, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2309, ?_, 2311, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2411, ?_, 2417, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2503, ?_, 2521, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2609, ?_, 2617, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2707, ?_, 2711, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2819, ?_, 2833, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨2917, ?_, 2927, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3037, ?_, 3041, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3137, ?_, 3163, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3251, ?_, 3253, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3371, ?_, 3373, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3491, ?_, 3499, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3607, ?_, 3613, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3727, ?_, 3733, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3847, ?_, 3851, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨3989, ?_, 4001, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4099, ?_, 4111, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4229, ?_, 4231, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4357, ?_, 4363, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4493, ?_, 4507, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4637, ?_, 4639, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4783, ?_, 4787, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨4903, ?_, 4909, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5051, ?_, 5059, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5189, ?_, 5197, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5333, ?_, 5347, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5477, ?_, 5479, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5639, ?_, 5641, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5779, ?_, 5783, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨5939, ?_, 5953, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6089, ?_, 6091, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6247, ?_, 6257, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6421, ?_, 6427, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6563, ?_, 6569, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6733, ?_, 6737, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨6899, ?_, 6907, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7057, ?_, 7069, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7229, ?_, 7237, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7411, ?_, 7417, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7573, ?_, 7577, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7753, ?_, 7757, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨7927, ?_, 7933, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨8101, ?_, 8111, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨8287, ?_, 8291, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨8467, ?_, 8501, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨8663, ?_, 8669, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨8837, ?_, 8839, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨9029, ?_, 9041, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨9221, ?_, 9227, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨9413, ?_, 9419, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨9613, ?_, 9619, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨9803, ?_, 9811, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
  · refine Finset.one_lt_card.mpr ⟨10007, ?_, 10009, ?_, by norm_num⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_Ioo.mpr ⟨by norm_num, by norm_num⟩, by decide⟩
