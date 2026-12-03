import DefectCertificate
open DefectCertificate
set_option maxRecDepth 100000
set_option maxHeartbeats 2000000
theorem defect_check_1 : Check 1 [(3,1), (5,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_3 : Check 3 [(5,1), (13,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_4 : Check 4 [(2,4), (3,1), (5,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_5 : Check 5 [(3,1), (7,1), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_6 : Check 6 [(2,8), (5,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_7 : Check 7 [(3,2), (5,1), (53,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_8 : Check 8 [(2,4), (3,1), (5,1), (17,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_9 : Check 9 [(5,1), (7,1), (11,1), (17,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_10 : Check 10 [(2,8), (3,1), (13,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_11 : Check 11 [(3,2), (5,3), (13,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_12 : Check 12 [(2,4), (5,1), (7,1), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_13 : Check 13 [(3,1), (5,1), (11,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_14 : Check 14 [(2,9), (3,1), (5,2)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_15 : Check 15 [(13,1), (17,1), (229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_16 : Check 16 [(2,4), (3,2), (5,1), (7,1), (13,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_17 : Check 17 [(3,1), (5,1), (19,1), (293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_18 : Check 18 [(2,9), (5,1), (41,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_19 : Check 19 [(3,1), (5,1), (7,1), (17,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_20 : Check 20 [(2,4), (3,2), (11,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_21 : Check 21 [(5,1), (19,1), (23,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_22 : Check 22 [(2,8), (3,1), (5,1), (61,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_23 : Check 23 [(3,1), (5,2), (7,1), (13,1), (41,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_24 : Check 24 [(2,4), (5,1), (11,1), (13,1), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_25 : Check 25 [(3,3), (17,1), (23,1), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_26 : Check 26 [(2,8), (3,1), (5,1), (7,1), (17,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_27 : Check 27 [(5,2), (29,1), (733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_28 : Check 28 [(2,4), (3,1), (5,1), (13,1), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_29 : Check 29 [(3,3), (5,1), (13,2), (31,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_30 : Check 30 [(2,10), (7,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_31 : Check 31 [(3,1), (5,1), (11,1), (29,1), (193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_32 : Check 32 [(2,4), (3,1), (5,1), (17,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_33 : Check 33 [(5,1), (7,1), (31,1), (1093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_34 : Check 34 [(2,10), (3,2), (5,1), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_35 : Check 35 [(3,1), (11,1), (37,1), (1229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_36 : Check 36 [(2,4), (5,2), (13,1), (17,1), (19,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_37 : Check 37 [(3,1), (5,1), (7,1), (13,1), (1373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_38 : Check 38 [(2,8), (3,2), (5,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_39 : Check 39 [(5,2), (37,1), (41,1), (61,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_40 : Check 40 [(2,4), (3,1), (7,1), (19,1), (401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_41 : Check 41 [(3,1), (5,1), (13,1), (43,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_42 : Check 42 [(2,8), (5,1), (11,1), (13,1), (17,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_43 : Check 43 [(3,2), (5,1), (17,1), (41,1), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_44 : Check 44 [(2,4), (3,1), (5,1), (7,1), (23,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_45 : Check 45 [(43,1), (47,1), (2029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_46 : Check 46 [(2,9), (3,1), (5,1), (11,1), (53,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_47 : Check 47 [(3,2), (5,1), (7,2), (2213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_48 : Check 48 [(2,4), (5,2), (23,1), (577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_49 : Check 49 [(3,1), (5,1), (13,1), (17,1), (37,1), (47,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_50 : Check 50 [(2,9), (3,1), (13,1), (313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_51 : Check 51 [(5,1), (7,2), (53,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_52 : Check 52 [(2,4), (3,3), (5,2), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_53 : Check 53 [(3,1), (5,1), (11,1), (17,1), (29,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_54 : Check 54 [(2,8), (5,1), (7,1), (13,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_55 : Check 55 [(3,1), (13,1), (19,1), (53,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_56 : Check 56 [(2,4), (3,3), (5,1), (29,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_57 : Check 57 [(5,1), (11,1), (59,1), (3253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_58 : Check 58 [(2,8), (3,1), (5,1), (7,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_59 : Check 59 [(3,1), (5,1), (17,1), (19,1), (41,1), (61,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_60 : Check 60 [(2,4), (17,1), (29,1), (31,1), (53,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_61 : Check 61 [(3,2), (5,2), (7,1), (59,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_62 : Check 62 [(2,11), (3,1), (5,1), (13,1), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_63 : Check 63 [(5,1), (13,1), (29,1), (61,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_64 : Check 64 [(2,4), (3,1), (5,2), (11,1), (31,1), (41,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_65 : Check 65 [(3,2), (7,1), (67,1), (4229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_66 : Check 66 [(2,11), (5,1), (17,1), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_67 : Check 67 [(3,1), (5,1), (13,1), (23,1), (4493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_68 : Check 68 [(2,4), (3,1), (5,1), (7,1), (11,1), (13,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_69 : Check 69 [(5,1), (67,1), (71,1), (953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_70 : Check 70 [(2,8), (3,2), (17,1), (613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_71 : Check 71 [(3,1), (5,1), (23,1), (73,1), (1009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_72 : Check 72 [(2,4), (5,1), (7,1), (37,1), (1297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_73 : Check 73 [(3,1), (5,2), (71,1), (5333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_74 : Check 74 [(2,8), (3,2), (5,1), (19,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_75 : Check 75 [(7,1), (11,1), (13,1), (73,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_76 : Check 76 [(2,4), (3,1), (5,1), (13,1), (17,2), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_77 : Check 77 [(3,1), (5,2), (17,1), (79,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_78 : Check 78 [(2,9), (5,1), (19,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_79 : Check 79 [(3,4), (5,1), (7,1), (11,1), (1249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_80 : Check 80 [(2,4), (3,1), (13,1), (41,1), (1601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_81 : Check 81 [(5,1), (13,1), (79,1), (83,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_82 : Check 82 [(2,9), (3,1), (5,1), (7,1), (29,2)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_83 : Check 83 [(3,4), (5,1), (17,1), (61,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_84 : Check 84 [(2,4), (5,1), (41,1), (43,1), (353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_85 : Check 85 [(3,1), (29,1), (83,1), (7229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_86 : Check 86 [(2,8), (3,1), (5,2), (7,1), (11,1), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_87 : Check 87 [(5,1), (17,1), (89,1), (7573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_88 : Check 88 [(2,4), (3,2), (5,1), (13,1), (43,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_89 : Check 89 [(3,1), (5,2), (7,1), (13,1), (29,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_90 : Check 90 [(2,8), (11,1), (23,1), (1013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_91 : Check 91 [(3,1), (5,1), (31,1), (89,1), (1657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_92 : Check 92 [(2,4), (3,2), (5,1), (29,1), (47,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_93 : Check 93 [(5,1), (7,1), (13,1), (17,1), (19,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_94 : Check 94 [(2,10), (3,1), (5,1), (13,1), (17,1), (23,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_95 : Check 95 [(3,1), (31,1), (97,1), (9029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_96 : Check 96 [(2,4), (5,1), (7,2), (47,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_97 : Check 97 [(3,2), (5,1), (11,1), (19,1), (9413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_98 : Check 98 [(2,10), (3,1), (5,2), (1201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_99 : Check 99 [(5,1), (37,1), (53,1), (97,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_100 : Check 100 [(2,4), (3,1), (7,2), (17,1), (41,1), (61,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_101 : Check 101 [(3,2), (5,1), (11,1), (13,1), (103,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_102 : Check 102 [(2,8), (5,2), (13,1), (1301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_103 : Check 103 [(3,1), (5,1), (7,1), (101,1), (10613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_104 : Check 104 [(2,4), (3,1), (5,1), (17,1), (53,1), (541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_105 : Check 105 [(41,1), (103,1), (107,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_106 : Check 106 [(2,8), (3,3), (5,1), (13,1), (281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_107 : Check 107 [(3,1), (5,1), (7,1), (13,1), (109,1), (881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_108 : Check 108 [(2,4), (5,1), (11,1), (53,1), (2917,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_109 : Check 109 [(3,1), (5,1), (37,1), (107,1), (2377,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_110 : Check 110 [(2,9), (3,3), (7,1), (17,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_111 : Check 111 [(5,2), (17,1), (29,1), (109,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_112 : Check 112 [(2,4), (3,1), (5,1), (11,1), (19,1), (3137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_113 : Check 113 [(3,1), (5,1), (23,1), (37,1), (53,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_114 : Check 114 [(2,9), (5,3), (7,1), (13,1), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_115 : Check 115 [(3,2), (13,1), (113,1), (13229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_116 : Check 116 [(2,4), (3,1), (5,1), (19,1), (59,1), (673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_117 : Check 117 [(5,1), (7,1), (17,1), (23,1), (13693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_118 : Check 118 [(2,8), (3,1), (5,1), (29,1), (1741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_119 : Check 119 [(3,2), (5,1), (11,2), (13,1), (2833,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_120 : Check 120 [(2,4), (13,1), (59,1), (61,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_121 : Check 121 [(3,1), (5,1), (7,1), (17,1), (29,1), (41,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_122 : Check 122 [(2,8), (3,1), (5,1), (31,1), (1861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_123 : Check 123 [(5,3), (11,2), (37,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_124 : Check 124 [(2,4), (3,2), (5,1), (7,1), (61,1), (769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_125 : Check 125 [(3,1), (41,1), (127,1), (15629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_126 : Check 126 [(2,12), (5,1), (31,1), (397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_127 : Check 127 [(3,1), (5,3), (13,1), (17,1), (43,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_128 : Check 128 [(2,4), (3,2), (5,1), (7,1), (13,1), (17,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_129 : Check 129 [(5,1), (127,1), (131,1), (3329,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_130 : Check 130 [(2,12), (3,1), (11,1), (2113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_131 : Check 131 [(3,1), (5,1), (7,1), (19,1), (43,1), (3433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_132 : Check 132 [(2,4), (5,1), (13,1), (67,1), (4357,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_133 : Check 133 [(3,3), (5,1), (13,1), (131,1), (1361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_134 : Check 134 [(2,8), (3,1), (5,1), (11,1), (17,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_135 : Check 135 [(7,1), (19,1), (137,1), (18229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_136 : Check 136 [(2,4), (3,1), (5,3), (23,1), (37,1), (67,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_137 : Check 137 [(3,3), (5,1), (139,1), (18773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_138 : Check 138 [(2,8), (5,1), (7,1), (17,1), (2381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_139 : Check 139 [(3,1), (5,2), (47,1), (137,1), (773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_140 : Check 140 [(2,4), (3,1), (13,2), (23,1), (29,1), (71,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_141 : Check 141 [(5,1), (11,1), (13,1), (41,1), (97,1), (139,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_142 : Check 142 [(2,9), (3,2), (5,1), (7,1), (2521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_143 : Check 143 [(3,1), (5,1), (29,1), (47,1), (113,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_144 : Check 144 [(2,4), (5,1), (17,1), (61,1), (71,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_145 : Check 145 [(3,1), (7,2), (11,1), (13,1), (17,1), (1237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_146 : Check 146 [(2,9), (3,2), (5,1), (13,1), (37,1), (41,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_147 : Check 147 [(5,1), (29,1), (149,1), (21613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_148 : Check 148 [(2,4), (3,1), (5,2), (73,1), (5477,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_149 : Check 149 [(3,1), (5,1), (7,2), (151,1), (4441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_150 : Check 150 [(2,8), (19,1), (29,1), (37,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_151 : Check 151 [(3,2), (5,1), (17,1), (149,1), (4561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_152 : Check 152 [(2,4), (3,1), (5,2), (7,1), (11,1), (53,1), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_153 : Check 153 [(5,1), (13,1), (31,1), (151,1), (1801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_154 : Check 154 [(2,8), (3,1), (5,1), (13,1), (19,1), (593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_155 : Check 155 [(3,2), (17,1), (157,1), (24029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_156 : Check 156 [(2,4), (5,1), (7,1), (11,1), (79,1), (1217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_157 : Check 157 [(3,1), (5,1), (31,1), (53,1), (89,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_158 : Check 158 [(2,10), (3,1), (5,1), (13,1), (3121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_159 : Check 159 [(5,1), (7,1), (13,1), (23,1), (157,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_160 : Check 160 [(2,4), (3,4), (37,1), (79,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_161 : Check 161 [(3,1), (5,2), (17,1), (53,1), (61,1), (163,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_162 : Check 162 [(2,10), (5,1), (17,1), (41,1), (193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_163 : Check 163 [(3,1), (5,1), (7,1), (11,1), (23,1), (26573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_164 : Check 164 [(2,4), (3,4), (5,2), (83,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_165 : Check 165 [(73,1), (163,1), (167,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_166 : Check 166 [(2,8), (3,1), (5,1), (7,1), (13,1), (41,1), (53,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_167 : Check 167 [(3,1), (5,1), (11,1), (13,2), (27893,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_168 : Check 168 [(2,4), (5,1), (17,1), (83,1), (7057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_169 : Check 169 [(3,2), (5,1), (19,1), (29,1), (167,1), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_170 : Check 170 [(2,8), (3,1), (7,1), (43,1), (3613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_171 : Check 171 [(5,1), (13,2), (173,1), (5849,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_172 : Check 172 [(2,4), (3,1), (5,1), (13,1), (17,1), (29,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_173 : Check 173 [(3,2), (5,2), (7,1), (19,1), (37,1), (809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_174 : Check 174 [(2,9), (5,1), (11,1), (43,1), (757,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_175 : Check 175 [(3,1), (59,1), (109,1), (173,1), (281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_176 : Check 176 [(2,4), (3,1), (5,1), (29,1), (89,1), (1549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_177 : Check 177 [(5,2), (7,1), (179,1), (31333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_178 : Check 178 [(2,9), (3,2), (5,1), (11,1), (17,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_179 : Check 179 [(3,1), (5,1), (13,1), (17,1), (29,1), (59,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_180 : Check 180 [(2,4), (7,1), (13,1), (89,1), (8101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_181 : Check 181 [(3,1), (5,1), (61,1), (179,1), (6553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_182 : Check 182 [(2,8), (3,2), (5,1), (23,1), (41,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_183 : Check 183 [(5,1), (37,1), (181,1), (33493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_184 : Check 184 [(2,4), (3,1), (5,1), (7,1), (13,1), (31,1), (1693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_185 : Check 185 [(3,1), (11,1), (13,1), (17,1), (61,1), (2633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_186 : Check 186 [(2,8), (5,2), (23,1), (47,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_187 : Check 187 [(3,3), (5,1), (7,1), (37,1), (41,1), (853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_188 : Check 188 [(2,4), (3,1), (5,1), (19,1), (31,1), (8837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_189 : Check 189 [(5,2), (11,1), (17,1), (191,1), (1429,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_190 : Check 190 [(2,11), (3,1), (47,1), (4513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_191 : Check 191 [(3,3), (5,1), (7,1), (193,1), (7297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_192 : Check 192 [(2,4), (5,1), (13,1), (19,1), (97,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_193 : Check 193 [(3,1), (5,1), (13,1), (191,1), (37253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_194 : Check 194 [(2,11), (3,1), (5,1), (7,2), (941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_195 : Check 195 [(17,1), (193,1), (197,1), (2237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_196 : Check 196 [(2,4), (3,2), (5,1), (11,1), (17,1), (97,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_197 : Check 197 [(3,1), (5,1), (13,1), (37,1), (199,1), (1049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_198 : Check 198 [(2,8), (5,2), (7,2), (13,2), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_199 : Check 199 [(3,1), (5,1), (67,1), (89,2), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_200 : Check 200 [(2,4), (3,2), (11,1), (73,1), (101,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_201 : Check 201 [(5,1), (7,1), (29,1), (199,1), (8081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_202 : Check 202 [(2,8), (3,1), (5,2), (17,1), (5101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_203 : Check 203 [(3,1), (5,1), (41,1), (67,1), (41213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_204 : Check 204 [(2,4), (5,1), (101,1), (103,1), (2081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_205 : Check 205 [(3,2), (7,1), (13,1), (23,1), (29,1), (53,1), (61,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_206 : Check 206 [(2,9), (3,1), (5,1), (13,1), (17,1), (1061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_207 : Check 207 [(5,1), (11,1), (19,1), (41,1), (42853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_208 : Check 208 [(2,4), (3,1), (5,1), (7,1), (29,1), (103,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_209 : Check 209 [(3,2), (5,1), (23,1), (211,1), (8737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_210 : Check 210 [(2,9), (13,1), (37,1), (53,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_211 : Check 211 [(3,1), (5,2), (11,1), (13,1), (19,1), (71,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_212 : Check 212 [(2,4), (3,1), (5,1), (7,1), (17,1), (107,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_213 : Check 213 [(5,1), (17,2), (43,1), (157,1), (211,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_214 : Check 214 [(2,8), (3,3), (5,2), (53,1), (229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_215 : Check 215 [(3,1), (7,1), (31,1), (71,1), (46229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_216 : Check 216 [(2,4), (5,1), (107,1), (109,1), (2333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_217 : Check 217 [(3,1), (5,1), (43,1), (73,1), (47093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_218 : Check 218 [(2,8), (3,3), (5,1), (11,1), (13,1), (457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_219 : Check 219 [(5,1), (7,1), (13,1), (17,1), (31,1), (53,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_220 : Check 220 [(2,4), (3,1), (37,1), (109,1), (12101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_221 : Check 221 [(3,1), (5,1), (73,1), (223,1), (9769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_222 : Check 222 [(2,10), (5,1), (7,1), (11,1), (61,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_223 : Check 223 [(3,2), (5,2), (13,1), (17,1), (41,1), (1213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_224 : Check 224 [(2,4), (3,1), (5,1), (13,1), (37,1), (113,1), (193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_225 : Check 225 [(197,1), (223,1), (227,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_226 : Check 226 [(2,10), (3,1), (5,1), (7,1), (19,1), (1277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_227 : Check 227 [(3,2), (5,2), (29,1), (229,1), (1777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_228 : Check 228 [(2,4), (5,1), (23,1), (41,1), (113,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_229 : Check 229 [(3,1), (5,1), (7,1), (11,1), (17,1), (227,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_230 : Check 230 [(2,8), (3,1), (17,1), (19,1), (29,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_231 : Check 231 [(5,1), (13,1), (229,1), (233,1), (821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_232 : Check 232 [(2,4), (3,2), (5,1), (13,1), (23,1), (13457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_233 : Check 233 [(3,1), (5,1), (7,1), (11,1), (47,1), (54293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_234 : Check 234 [(2,8), (5,1), (29,1), (37,2), (59,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_235 : Check 235 [(3,1), (79,1), (233,1), (55229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_236 : Check 236 [(2,4), (3,2), (5,2), (7,1), (13,1), (17,1), (557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_237 : Check 237 [(5,1), (13,1), (29,1), (47,1), (149,1), (239,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_238 : Check 238 [(2,9), (3,1), (5,1), (59,1), (73,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_239 : Check 239 [(3,1), (5,3), (79,1), (241,1), (457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_240 : Check 240 [(2,4), (7,1), (11,2), (17,1), (14401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_241 : Check 241 [(3,5), (5,1), (239,1), (11617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_242 : Check 242 [(2,9), (3,1), (5,1), (61,1), (7321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_243 : Check 243 [(5,1), (7,2), (241,1), (59053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_244 : Check 244 [(2,4), (3,1), (5,1), (11,2), (13,1), (41,1), (229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_245 : Check 245 [(3,5), (13,1), (19,1), (60029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_246 : Check 246 [(2,8), (5,1), (17,1), (31,1), (61,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_247 : Check 247 [(3,1), (5,1), (7,2), (17,1), (37,1), (83,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_248 : Check 248 [(2,4), (3,1), (5,3), (41,1), (15377,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_249 : Check 249 [(5,1), (13,1), (19,1), (251,1), (12401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_250 : Check 250 [(2,8), (3,2), (7,1), (13,1), (31,1), (601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_251 : Check 251 [(3,1), (5,1), (11,1), (23,1), (83,1), (12601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_252 : Check 252 [(2,4), (5,3), (127,1), (15877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_253 : Check 253 [(3,1), (5,1), (17,1), (251,1), (64013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_254 : Check 254 [(2,13), (3,2), (5,1), (7,1), (1613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_255 : Check 255 [(11,1), (23,1), (257,1), (65029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_256 : Check 256 [(2,4), (3,1), (5,1), (29,1), (43,1), (113,1), (127,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_257 : Check 257 [(3,1), (5,1), (7,1), (13,1), (17,1), (37,1), (5081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_258 : Check 258 [(2,13), (5,1), (13,1), (53,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_259 : Check 259 [(3,2), (5,1), (29,1), (257,1), (13417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_260 : Check 260 [(2,4), (3,1), (43,1), (131,1), (16901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_261 : Check 261 [(5,4), (7,1), (37,1), (109,1), (263,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_262 : Check 262 [(2,8), (3,1), (5,1), (11,1), (13,1), (8581,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_263 : Check 263 [(3,2), (5,1), (13,1), (17,1), (29,1), (53,1), (313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_264 : Check 264 [(2,4), (5,2), (7,1), (17,1), (19,1), (41,1), (131,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_265 : Check 265 [(3,1), (89,1), (263,1), (70229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_266 : Check 266 [(2,8), (3,1), (5,1), (11,1), (29,1), (61,1), (67,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_267 : Check 267 [(5,1), (53,1), (269,1), (71293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_268 : Check 268 [(2,4), (3,3), (5,1), (7,1), (19,1), (17957,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_269 : Check 269 [(3,1), (5,1), (41,1), (89,1), (271,1), (353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_270 : Check 270 [(2,9), (13,1), (17,1), (67,1), (701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_271 : Check 271 [(3,1), (5,1), (7,1), (13,1), (37,1), (269,1), (397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_272 : Check 272 [(2,4), (3,3), (5,1), (53,1), (137,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_273 : Check 273 [(5,2), (11,1), (73,1), (271,1), (1021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_274 : Check 274 [(2,9), (3,1), (5,1), (17,1), (23,1), (1877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_275 : Check 275 [(3,1), (7,1), (13,1), (277,1), (75629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_276 : Check 276 [(2,4), (5,1), (13,1), (137,1), (139,1), (293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_277 : Check 277 [(3,2), (5,2), (11,1), (31,1), (76733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_278 : Check 278 [(2,8), (3,1), (5,1), (7,1), (23,1), (9661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_279 : Check 279 [(5,1), (277,1), (281,1), (15569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_280 : Check 280 [(2,4), (3,1), (17,1), (47,1), (139,1), (1153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_281 : Check 281 [(3,2), (5,1), (17,1), (31,1), (283,1), (929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_282 : Check 282 [(2,8), (5,1), (7,1), (71,1), (9941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_283 : Check 283 [(3,1), (5,1), (13,1), (19,1), (61,1), (101,1), (281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_284 : Check 284 [(2,4), (3,1), (5,1), (11,1), (13,1), (37,1), (47,1), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_285 : Check 285 [(7,1), (29,1), (41,1), (283,1), (2801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_286 : Check 286 [(2,10), (3,2), (5,2), (71,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_287 : Check 287 [(3,1), (5,1), (17,2), (19,1), (82373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_288 : Check 288 [(2,4), (5,1), (11,1), (13,1), (29,1), (89,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_289 : Check 289 [(3,1), (5,2), (7,1), (13,1), (41,1), (97,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_290 : Check 290 [(2,10), (3,2), (73,1), (10513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_291 : Check 291 [(5,1), (17,2), (293,1), (16937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_292 : Check 292 [(2,4), (3,1), (5,1), (7,2), (29,1), (21317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_293 : Check 293 [(3,1), (5,1), (59,1), (97,1), (85853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_294 : Check 294 [(2,8), (5,1), (37,1), (73,1), (2161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_295 : Check 295 [(3,3), (11,1), (29,1), (293,1), (3001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_296 : Check 296 [(2,4), (3,1), (5,1), (7,2), (13,1), (149,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_297 : Check 297 [(5,1), (13,1), (17,1), (23,1), (59,1), (5189,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_298 : Check 298 [(2,8), (3,1), (5,2), (17,1), (37,1), (653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_299 : Check 299 [(3,3), (5,1), (7,1), (11,1), (43,1), (17881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_300 : Check 300 [(2,4), (149,1), (151,1), (22501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_301 : Check 301 [(3,1), (5,1), (13,1), (23,1), (101,1), (18121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_302 : Check 302 [(2,9), (3,1), (5,2), (13,1), (19,1), (877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_303 : Check 303 [(5,1), (7,1), (43,1), (61,1), (91813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_304 : Check 304 [(2,4), (3,2), (5,1), (17,1), (151,1), (4621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_305 : Check 305 [(3,1), (41,1), (101,1), (307,1), (2269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_306 : Check 306 [(2,9), (5,1), (7,1), (11,1), (19,1), (2341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_307 : Check 307 [(3,1), (5,1), (61,1), (103,1), (94253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_308 : Check 308 [(2,4), (3,2), (5,1), (17,1), (31,1), (37,1), (641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_309 : Check 309 [(5,1), (13,2), (113,1), (307,1), (311,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_310 : Check 310 [(2,8), (3,1), (7,1), (11,1), (13,1), (41,1), (293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_311 : Check 311 [(3,1), (5,2), (53,1), (73,1), (103,1), (313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_312 : Check 312 [(2,4), (5,1), (31,1), (157,1), (24337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_313 : Check 313 [(3,2), (5,1), (7,1), (311,1), (97973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_314 : Check 314 [(2,8), (3,1), (5,2), (13,1), (17,1), (29,1), (79,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_315 : Check 315 [(13,1), (17,1), (313,1), (317,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_316 : Check 316 [(2,4), (3,1), (5,1), (53,1), (157,1), (4993,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_317 : Check 317 [(3,2), (5,1), (7,1), (11,1), (29,1), (100493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_318 : Check 318 [(2,11), (5,1), (79,1), (12641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_319 : Check 319 [(3,1), (5,1), (107,1), (317,1), (20353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_320 : Check 320 [(2,4), (3,1), (7,1), (23,1), (53,1), (25601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_321 : Check 321 [(5,1), (11,1), (17,1), (19,1), (29,1), (37,1), (557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_322 : Check 322 [(2,11), (3,4), (5,1), (13,1), (997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_323 : Check 323 [(3,1), (5,2), (13,1), (101,1), (107,1), (1033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_324 : Check 324 [(2,4), (5,1), (7,1), (23,1), (29,1), (163,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_325 : Check 325 [(3,1), (17,1), (19,1), (53,1), (109,1), (1993,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_326 : Check 326 [(2,8), (3,4), (5,1), (41,1), (2657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_327 : Check 327 [(5,2), (7,1), (13,1), (47,1), (61,1), (1753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_328 : Check 328 [(2,4), (3,1), (5,1), (11,1), (13,1), (163,1), (2069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_329 : Check 329 [(3,1), (5,1), (109,1), (331,1), (21649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_330 : Check 330 [(2,8), (41,1), (83,1), (13613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_331 : Check 331 [(3,2), (5,1), (7,1), (17,1), (37,1), (47,1), (1289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_332 : Check 332 [(2,4), (3,1), (5,1), (11,1), (17,1), (167,1), (1621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_333 : Check 333 [(5,1), (67,1), (173,1), (331,1), (641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_334 : Check 334 [(2,9), (3,1), (5,1), (7,1), (83,1), (2789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_335 : Check 335 [(3,2), (13,1), (37,1), (89,1), (97,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_336 : Check 336 [(2,4), (5,2), (13,2), (167,1), (1129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_337 : Check 337 [(3,1), (5,1), (67,1), (113,1), (137,1), (829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_338 : Check 338 [(2,9), (3,1), (5,1), (7,1), (17,1), (14281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_339 : Check 339 [(5,2), (11,1), (31,1), (337,1), (4597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_340 : Check 340 [(2,4), (3,2), (13,2), (19,1), (28901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_341 : Check 341 [(3,1), (5,1), (7,3), (13,1), (113,1), (1789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_342 : Check 342 [(2,8), (5,1), (17,1), (43,1), (14621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_343 : Check 343 [(3,1), (5,1), (11,1), (23,1), (29,1), (31,1), (4057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_344 : Check 344 [(2,4), (3,2), (5,1), (19,1), (61,1), (97,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_345 : Check 345 [(7,3), (37,1), (347,1), (3217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_346 : Check 346 [(2,8), (3,1), (5,1), (29,1), (41,1), (43,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_347 : Check 347 [(3,1), (5,1), (23,1), (349,1), (120413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_348 : Check 348 [(2,4), (5,2), (7,1), (13,1), (17,1), (137,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_349 : Check 349 [(3,3), (5,1), (13,1), (17,1), (347,1), (1433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_350 : Check 350 [(2,10), (3,1), (11,1), (29,1), (15313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_351 : Check 351 [(5,1), (41,1), (349,1), (353,1), (601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_352 : Check 352 [(2,4), (3,1), (5,2), (7,1), (59,1), (30977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_353 : Check 353 [(3,3), (5,1), (13,1), (29,1), (71,1), (4297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_354 : Check 354 [(2,10), (5,1), (11,1), (13,1), (89,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_355 : Check 355 [(3,1), (7,1), (17,1), (193,1), (353,1), (653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_356 : Check 356 [(2,4), (3,1), (5,1), (59,1), (179,1), (6337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_357 : Check 357 [(5,1), (71,1), (359,1), (127453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_358 : Check 358 [(2,8), (3,2), (5,1), (37,1), (89,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_359 : Check 359 [(3,1), (5,1), (7,1), (17,1), (19,2), (149,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_360 : Check 360 [(2,4), (179,1), (181,1), (32401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_361 : Check 361 [(3,1), (5,2), (11,2), (13,1), (359,1), (401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_362 : Check 362 [(2,8), (3,2), (5,1), (7,1), (13,1), (16381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_363 : Check 363 [(5,1), (19,2), (73,1), (313,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_364 : Check 364 [(2,4), (3,1), (5,4), (53,1), (61,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_365 : Check 365 [(3,1), (11,2), (17,2), (367,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_366 : Check 366 [(2,9), (5,1), (7,1), (13,1), (17,1), (23,1), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_367 : Check 367 [(3,2), (5,1), (13,2), (41,1), (73,1), (797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_368 : Check 368 [(2,4), (3,1), (5,1), (37,1), (61,1), (33857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_369 : Check 369 [(5,1), (7,1), (53,1), (113,1), (241,1), (367,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_370 : Check 370 [(2,9), (3,1), (23,1), (31,1), (109,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_371 : Check 371 [(3,2), (5,1), (41,1), (373,1), (27529,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_372 : Check 372 [(2,4), (5,1), (11,1), (17,1), (29,1), (37,1), (1193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_373 : Check 373 [(3,1), (5,3), (7,1), (53,1), (139133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_374 : Check 374 [(2,8), (3,1), (5,1), (13,1), (31,1), (47,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_375 : Check 375 [(13,1), (29,1), (373,1), (140629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_376 : Check 376 [(2,4), (3,3), (5,1), (7,1), (11,1), (17,1), (7069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_377 : Check 377 [(3,1), (5,3), (89,1), (379,1), (1597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_378 : Check 378 [(2,8), (5,1), (19,1), (47,1), (53,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_379 : Check 379 [(3,1), (5,1), (13,1), (29,1), (127,1), (28729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_380 : Check 380 [(2,4), (3,3), (7,1), (13,1), (191,1), (2777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_381 : Check 381 [(5,1), (379,1), (383,1), (29033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_382 : Check 382 [(2,12), (3,1), (5,1), (17,1), (19,1), (29,1), (37,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_383 : Check 383 [(3,1), (5,1), (7,1), (11,1), (17,1), (127,1), (8629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_384 : Check 384 [(2,4), (5,1), (73,1), (101,1), (191,1), (193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_385 : Check 385 [(3,2), (43,1), (383,1), (148229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_386 : Check 386 [(2,12), (3,1), (5,3), (97,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_387 : Check 387 [(5,1), (7,1), (11,1), (13,1), (41,1), (281,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_388 : Check 388 [(2,4), (3,1), (5,1), (13,1), (61,1), (193,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_389 : Check 389 [(3,2), (5,2), (17,1), (23,1), (43,1), (6053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_390 : Check 390 [(2,8), (7,2), (97,1), (19013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_391 : Check 391 [(3,1), (5,1), (131,1), (389,1), (30577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_392 : Check 392 [(2,4), (3,1), (5,1), (13,1), (41,1), (197,1), (937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_393 : Check 393 [(5,1), (13,1), (17,1), (23,1), (79,1), (109,2)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_394 : Check 394 [(2,8), (3,2), (5,1), (7,2), (11,1), (3881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_395 : Check 395 [(3,1), (37,1), (131,1), (397,1), (4217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_396 : Check 396 [(2,4), (5,1), (197,1), (199,1), (7841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_397 : Check 397 [(3,1), (5,1), (7,1), (19,1), (79,1), (277,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_398 : Check 398 [(2,9), (3,2), (5,2), (11,1), (19801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_399 : Check 399 [(5,1), (17,1), (397,1), (401,1), (1873,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_400 : Check 400 [(2,4), (3,1), (13,1), (17,1), (67,1), (181,1), (199,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_401 : Check 401 [(3,1), (5,1), (7,1), (13,1), (19,1), (29,1), (31,1), (1109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_402 : Check 402 [(2,9), (5,2), (101,1), (20201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_403 : Check 403 [(3,4), (5,1), (401,1), (162413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_404 : Check 404 [(2,4), (3,1), (5,1), (7,1), (29,1), (67,1), (8161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_405 : Check 405 [(11,1), (13,1), (31,1), (37,1), (61,1), (2689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_406 : Check 406 [(2,8), (3,1), (5,1), (13,1), (17,1), (101,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_407 : Check 407 [(3,4), (5,1), (409,1), (165653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_408 : Check 408 [(2,4), (5,1), (7,1), (29,1), (41,1), (41617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_409 : Check 409 [(3,1), (5,1), (11,1), (37,1), (137,1), (33457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_410 : Check 410 [(2,8), (3,1), (17,1), (103,1), (21013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_411 : Check 411 [(5,2), (7,1), (29,1), (59,1), (233,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_412 : Check 412 [(2,4), (3,2), (5,1), (23,1), (41,1), (42437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_413 : Check 413 [(3,1), (5,1), (13,1), (83,1), (137,1), (13121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_414 : Check 414 [(2,10), (5,2), (13,1), (103,1), (857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_415 : Check 415 [(3,1), (7,1), (59,1), (139,1), (157,1), (1097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_416 : Check 416 [(2,4), (3,2), (5,1), (11,1), (17,1), (19,1), (23,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_417 : Check 417 [(5,1), (17,1), (53,1), (83,1), (193,1), (419,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_418 : Check 418 [(2,10), (3,1), (5,1), (7,1), (13,1), (21841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_419 : Check 419 [(3,1), (5,1), (13,1), (37,1), (73,1), (139,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_420 : Check 420 [(2,4), (11,1), (19,1), (211,1), (44101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_421 : Check 421 [(3,2), (5,1), (47,1), (419,1), (35449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_422 : Check 422 [(2,8), (3,1), (5,1), (7,1), (53,1), (113,1), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_423 : Check 423 [(5,2), (17,1), (421,1), (178933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_424 : Check 424 [(2,4), (3,1), (5,1), (71,1), (89,1), (101,1), (211,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_425 : Check 425 [(3,2), (7,1), (47,1), (61,1), (180629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_426 : Check 426 [(2,8), (5,1), (13,1), (53,1), (107,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_427 : Check 427 [(3,1), (5,2), (11,1), (13,1), (17,1), (182333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_428 : Check 428 [(2,4), (3,1), (5,1), (41,1), (43,1), (71,1), (1117,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_429 : Check 429 [(5,1), (7,1), (61,1), (431,1), (36809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_430 : Check 430 [(2,9), (3,3), (29,1), (107,1), (797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_431 : Check 431 [(3,1), (5,1), (11,1), (13,1), (53,1), (433,1), (701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_432 : Check 432 [(2,4), (5,1), (7,1), (13,1), (31,1), (37,1), (43,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_433 : Check 433 [(3,1), (5,1), (17,1), (29,1), (41,1), (269,1), (431,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_434 : Check 434 [(2,9), (3,3), (5,1), (17,1), (109,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_435 : Check 435 [(19,1), (23,1), (433,1), (189229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_436 : Check 436 [(2,4), (3,1), (5,2), (7,1), (31,1), (73,1), (1901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_437 : Check 437 [(3,1), (5,1), (29,1), (353,1), (439,1), (541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_438 : Check 438 [(2,8), (5,1), (11,1), (109,1), (23981,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_439 : Check 439 [(3,2), (5,2), (7,2), (13,1), (19,1), (23,1), (593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_440 : Check 440 [(2,4), (3,1), (13,1), (17,1), (29,1), (73,1), (1669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_441 : Check 441 [(5,1), (97,1), (401,1), (439,1), (443,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_442 : Check 442 [(2,8), (3,1), (5,1), (11,1), (37,1), (24421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_443 : Check 443 [(3,2), (5,1), (7,2), (89,1), (229,1), (857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_444 : Check 444 [(2,4), (5,1), (13,1), (17,1), (223,1), (9857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_445 : Check 445 [(3,1), (13,1), (149,1), (443,1), (15233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_446 : Check 446 [(2,11), (3,1), (5,1), (7,1), (37,1), (4973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_447 : Check 447 [(5,1), (89,1), (449,1), (199813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_448 : Check 448 [(2,4), (3,2), (5,2), (223,1), (50177,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_449 : Check 449 [(3,1), (5,1), (11,1), (41,1), (61,1), (149,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_450 : Check 450 [(2,11), (7,1), (17,1), (113,1), (1489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_451 : Check 451 [(3,1), (5,1), (17,1), (151,1), (449,1), (2393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_452 : Check 452 [(2,4), (3,2), (5,2), (13,1), (227,1), (3929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_453 : Check 453 [(5,1), (7,1), (11,1), (13,1), (41,1), (205213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_454 : Check 454 [(2,8), (3,1), (5,1), (19,1), (113,1), (5153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_455 : Check 455 [(3,1), (151,1), (457,1), (207029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_456 : Check 456 [(2,4), (5,1), (37,1), (227,1), (229,1), (281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_457 : Check 457 [(3,3), (5,1), (7,1), (13,1), (17,1), (73,1), (2861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_458 : Check 458 [(2,8), (3,1), (5,1), (13,1), (19,1), (23,1), (2017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_459 : Check 459 [(5,1), (29,1), (457,1), (461,1), (1453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_460 : Check 460 [(2,4), (3,1), (7,1), (11,1), (229,1), (52901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_461 : Check 461 [(3,3), (5,2), (17,1), (463,1), (8501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_462 : Check 462 [(2,9), (5,1), (23,1), (29,1), (26681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_463 : Check 463 [(3,1), (5,1), (31,1), (461,1), (214373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_464 : Check 464 [(2,4), (3,1), (5,2), (7,1), (11,1), (233,1), (2153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_465 : Check 465 [(13,1), (463,1), (467,1), (16633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_466 : Check 466 [(2,9), (3,2), (5,1), (13,1), (29,1), (61,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_467 : Check 467 [(3,1), (5,1), (7,1), (17,1), (31,1), (67,1), (12829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_468 : Check 468 [(2,4), (5,1), (17,1), (47,1), (233,1), (3221,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_469 : Check 469 [(3,1), (5,1), (29,1), (37,1), (41,1), (157,1), (467,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_470 : Check 470 [(2,8), (3,2), (13,1), (53,1), (59,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_471 : Check 471 [(5,1), (7,1), (11,1), (13,1), (43,1), (67,1), (3413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_472 : Check 472 [(2,4), (3,1), (5,1), (47,1), (79,1), (55697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_473 : Check 473 [(3,1), (5,2), (19,1), (157,1), (229,1), (977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_474 : Check 474 [(2,8), (5,1), (7,1), (17,1), (41,1), (59,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_475 : Check 475 [(3,2), (11,1), (43,1), (53,1), (225629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_476 : Check 476 [(2,4), (3,1), (5,1), (79,1), (239,1), (11329,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_477 : Check 477 [(5,2), (19,1), (479,1), (227533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_478 : Check 478 [(2,10), (3,1), (5,1), (7,1), (13,4), (17,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_479 : Check 479 [(3,2), (5,1), (13,1), (37,1), (53,1), (109,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_480 : Check 480 [(2,4), (239,1), (241,1), (57601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_481 : Check 481 [(3,1), (5,1), (7,1), (23,1), (479,1), (46273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_482 : Check 482 [(2,10), (3,1), (5,1), (11,2), (113,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_483 : Check 483 [(5,1), (13,1), (37,1), (97,1), (233293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_484 : Check 484 [(2,4), (3,5), (5,1), (13,1), (17,1), (53,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_485 : Check 485 [(3,1), (7,1), (17,1), (23,1), (101,1), (137,1), (487,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_486 : Check 486 [(2,8), (5,2), (11,2), (61,1), (1181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_487 : Check 487 [(3,1), (5,1), (97,1), (163,1), (237173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_488 : Check 488 [(2,4), (3,5), (5,1), (7,2), (29,1), (2053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_489 : Check 489 [(5,3), (487,1), (491,1), (1913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_490 : Check 490 [(2,8), (3,1), (41,1), (61,1), (30013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_491 : Check 491 [(3,1), (5,1), (13,1), (17,1), (29,1), (163,1), (3709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_492 : Check 492 [(2,4), (5,1), (7,2), (13,1), (19,1), (73,1), (829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_493 : Check 493 [(3,2), (5,1), (11,1), (37,1), (491,1), (6569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_494 : Check 494 [(2,9), (3,1), (5,1), (31,1), (41,1), (6101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_495 : Check 495 [(7,1), (17,1), (29,1), (71,1), (245029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_496 : Check 496 [(2,4), (3,1), (5,1), (13,1), (19,1), (83,1), (12301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_497 : Check 497 [(3,2), (5,1), (11,1), (13,1), (499,1), (19001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_498 : Check 498 [(2,9), (5,3), (29,1), (31,1), (1069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_499 : Check 499 [(3,1), (5,1), (7,1), (71,1), (167,1), (49801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_500 : Check 500 [(2,4), (3,1), (83,1), (251,1), (62501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_501 : Check 501 [(5,1), (17,1), (499,1), (503,1), (2953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_502 : Check 502 [(2,8), (3,2), (5,3), (7,1), (17,2), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_503 : Check 503 [(3,1), (5,1), (101,1), (167,1), (253013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_504 : Check 504 [(2,4), (5,1), (11,1), (13,1), (23,1), (251,1), (977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_505 : Check 505 [(3,1), (13,2), (181,1), (503,1), (1409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_506 : Check 506 [(2,8), (3,2), (5,1), (7,1), (37,1), (127,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_507 : Check 507 [(5,1), (101,1), (509,1), (257053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_508 : Check 508 [(2,4), (3,1), (5,1), (11,1), (17,1), (23,1), (149,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_509 : Check 509 [(3,1), (5,1), (7,1), (13,2), (73,1), (51817,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_510 : Check 510 [(2,14), (13,1), (41,1), (61,1), (127,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_511 : Check 511 [(3,3), (5,3), (19,1), (509,1), (2089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_512 : Check 512 [(2,4), (3,1), (5,1), (17,1), (257,1), (65537,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_513 : Check 513 [(5,1), (7,1), (73,1), (89,1), (103,1), (2957,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_514 : Check 514 [(2,14), (3,1), (5,2), (43,1), (1321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_515 : Check 515 [(3,3), (11,1), (19,1), (41,1), (47,1), (6469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_516 : Check 516 [(2,4), (5,1), (7,1), (37,1), (257,1), (13313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_517 : Check 517 [(3,1), (5,1), (13,1), (29,1), (103,1), (173,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_518 : Check 518 [(2,8), (3,1), (5,1), (13,1), (17,1), (43,1), (1973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_519 : Check 519 [(5,1), (11,1), (17,1), (47,1), (521,1), (3169,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_520 : Check 520 [(2,4), (3,2), (7,1), (29,1), (37,1), (67601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_521 : Check 521 [(3,1), (5,1), (173,1), (233,2), (523,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_522 : Check 522 [(2,8), (5,1), (13,1), (131,1), (34061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_523 : Check 523 [(3,1), (5,2), (7,1), (13,1), (53,1), (397,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_524 : Check 524 [(2,4), (3,2), (5,1), (29,1), (263,1), (13729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_525 : Check 525 [(17,1), (31,1), (101,1), (523,1), (2729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_526 : Check 526 [(2,9), (3,1), (5,1), (11,1), (131,1), (6917,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_527 : Check 527 [(3,1), (5,2), (7,1), (23,2), (29,1), (61,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_528 : Check 528 [(2,4), (5,1), (53,1), (263,1), (69697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_529 : Check 529 [(3,2), (5,1), (17,1), (31,1), (59,1), (97,1), (577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_530 : Check 530 [(2,9), (3,1), (7,1), (11,1), (13,1), (19,1), (37,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_531 : Check 531 [(5,1), (13,1), (23,2), (41,1), (56393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_532 : Check 532 [(2,4), (3,1), (5,1), (53,1), (89,1), (173,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_533 : Check 533 [(3,2), (5,1), (59,1), (107,1), (284093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_534 : Check 534 [(2,8), (5,1), (7,1), (19,1), (67,1), (7129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_535 : Check 535 [(3,1), (13,1), (17,1), (41,1), (113,1), (149,1), (179,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_536 : Check 536 [(2,4), (3,1), (5,2), (13,2), (17,1), (89,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_537 : Check 537 [(5,1), (7,2), (11,1), (53,1), (107,1), (5441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_538 : Check 538 [(2,8), (3,3), (5,1), (67,1), (97,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_539 : Check 539 [(3,1), (5,2), (179,1), (541,1), (11621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_540 : Check 540 [(2,4), (269,1), (271,1), (72901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_541 : Check 541 [(3,1), (5,1), (7,2), (11,1), (181,1), (58537,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_542 : Check 542 [(2,10), (3,3), (5,1), (17,1), (36721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_543 : Check 543 [(5,1), (13,1), (37,1), (109,1), (541,1), (613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_544 : Check 544 [(2,4), (3,1), (5,1), (7,1), (13,1), (271,1), (14797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_545 : Check 545 [(3,1), (181,1), (317,1), (547,1), (937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_546 : Check 546 [(2,10), (5,1), (17,1), (29,1), (137,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_547 : Check 547 [(3,2), (5,1), (61,1), (109,1), (299213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_548 : Check 548 [(2,4), (3,1), (5,2), (7,1), (11,1), (13,1), (193,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_549 : Check 549 [(5,1), (13,1), (19,1), (29,1), (547,1), (4637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_550 : Check 550 [(2,8), (3,1), (23,1), (137,1), (37813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_551 : Check 551 [(3,2), (5,1), (7,1), (41,1), (61,1), (79,1), (1481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_552 : Check 552 [(2,4), (5,2), (11,1), (17,1), (277,1), (4481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_553 : Check 553 [(3,1), (5,1), (17,1), (19,1), (29,1), (37,1), (17989,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_554 : Check 554 [(2,8), (3,1), (5,1), (23,1), (139,1), (7673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_555 : Check 555 [(7,1), (79,1), (89,1), (557,1), (3461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_556 : Check 556 [(2,4), (3,2), (5,1), (13,1), (29,1), (31,1), (41,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_557 : Check 557 [(3,1), (5,1), (13,1), (37,1), (43,1), (461,1), (673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_558 : Check 558 [(2,9), (5,1), (7,1), (139,1), (38921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_559 : Check 559 [(3,1), (5,1), (11,1), (17,1), (557,1), (62497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_560 : Check 560 [(2,4), (3,2), (31,1), (281,1), (78401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_561 : Check 561 [(5,2), (13,1), (43,1), (563,1), (12589,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_562 : Check 562 [(2,9), (3,1), (5,1), (7,1), (13,1), (47,1), (3037,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_563 : Check 563 [(3,1), (5,1), (11,1), (17,1), (113,1), (197,1), (1609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_564 : Check 564 [(2,4), (5,2), (281,1), (283,1), (3181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_565 : Check 565 [(3,4), (7,1), (73,1), (563,1), (4373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_566 : Check 566 [(2,8), (3,1), (5,1), (47,1), (71,1), (8009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_567 : Check 567 [(5,1), (37,1), (113,1), (569,1), (8689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_568 : Check 568 [(2,4), (3,1), (5,1), (19,1), (283,1), (80657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_569 : Check 569 [(3,4), (5,1), (7,1), (13,1), (17,1), (293,1), (571,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_570 : Check 570 [(2,8), (11,1), (13,1), (17,1), (71,1), (2389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_571 : Check 571 [(3,1), (5,1), (61,1), (191,1), (569,1), (1069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_572 : Check 572 [(2,4), (3,1), (5,1), (7,1), (19,1), (41,1), (157,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_573 : Check 573 [(5,2), (23,1), (571,1), (328333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_574 : Check 574 [(2,11), (3,2), (5,1), (11,1), (13,1), (8237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_575 : Check 575 [(3,1), (13,1), (29,1), (191,1), (577,1), (877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_576 : Check 576 [(2,4), (5,1), (7,1), (17,2), (41,1), (53,1), (313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_577 : Check 577 [(3,1), (5,2), (23,1), (193,1), (332933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_578 : Check 578 [(2,11), (3,2), (5,1), (29,1), (41761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_579 : Check 579 [(5,1), (7,1), (83,1), (577,1), (67049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_580 : Check 580 [(2,4), (3,1), (17,2), (37,1), (97,1), (2273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_581 : Check 581 [(3,1), (5,1), (11,1), (53,1), (181,1), (193,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_582 : Check 582 [(2,8), (5,1), (13,1), (29,1), (73,1), (3257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_583 : Check 583 [(3,2), (5,1), (7,1), (13,1), (83,1), (449,1), (757,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_584 : Check 584 [(2,4), (3,1), (5,1), (97,1), (293,1), (17053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_585 : Check 585 [(11,1), (29,1), (53,1), (587,1), (11801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_586 : Check 586 [(2,8), (3,1), (5,2), (7,2), (17,1), (73,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_587 : Check 587 [(3,2), (5,1), (13,1), (17,1), (19,1), (31,1), (20269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_588 : Check 588 [(2,4), (5,1), (13,1), (59,1), (61,1), (109,1), (293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_589 : Check 589 [(3,1), (5,2), (197,1), (587,1), (13877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_590 : Check 590 [(2,9), (3,1), (7,2), (37,1), (53,1), (821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_591 : Check 591 [(5,1), (19,1), (31,1), (593,1), (69857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_592 : Check 592 [(2,4), (3,3), (5,1), (11,1), (41,1), (59,1), (2137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_593 : Check 593 [(3,1), (5,1), (7,1), (17,1), (197,1), (351653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_594 : Check 594 [(2,9), (5,1), (37,1), (149,1), (8821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_595 : Check 595 [(3,1), (13,1), (113,1), (199,1), (241,1), (593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_596 : Check 596 [(2,4), (3,3), (5,1), (11,1), (13,1), (23,1), (17761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_597 : Check 597 [(5,1), (7,1), (17,1), (41,1), (599,1), (8693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_598 : Check 598 [(2,8), (3,1), (5,2), (149,1), (44701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_599 : Check 599 [(3,1), (5,1), (199,1), (601,1), (71761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_600 : Check 600 [(2,4), (7,1), (13,1), (23,1), (43,1), (90001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_601 : Check 601 [(3,2), (5,1), (13,1), (67,1), (599,1), (5557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_602 : Check 602 [(2,8), (3,1), (5,2), (89,1), (151,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_603 : Check 603 [(5,1), (11,2), (17,1), (73,1), (293,1), (601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_604 : Check 604 [(2,4), (3,1), (5,1), (7,1), (17,1), (29,1), (37,1), (43,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_605 : Check 605 [(3,2), (67,1), (607,1), (366029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_606 : Check 606 [(2,10), (5,1), (19,1), (151,1), (9181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_607 : Check 607 [(3,1), (5,1), (7,1), (11,2), (29,1), (368453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_608 : Check 608 [(2,4), (3,1), (5,1), (13,1), (61,1), (101,1), (7109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_609 : Check 609 [(5,1), (13,1), (47,1), (607,1), (74177,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_610 : Check 610 [(2,10), (3,2), (17,1), (19,1), (193,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_611 : Check 611 [(3,1), (5,2), (7,1), (29,1), (109,1), (137,1), (613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_612 : Check 612 [(2,4), (5,1), (61,1), (307,1), (93637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_613 : Check 613 [(3,1), (5,1), (13,1), (41,1), (47,1), (375773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_614 : Check 614 [(2,8), (3,2), (5,3), (7,1), (11,1), (13,1), (17,1), (29,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_615 : Check 615 [(613,1), (617,1), (378229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_616 : Check 616 [(2,4), (3,1), (5,1), (103,1), (307,1), (18973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_617 : Check 617 [(3,1), (5,1), (37,1), (41,1), (619,1), (10289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_618 : Check 618 [(2,8), (5,1), (7,1), (11,1), (31,1), (47741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_619 : Check 619 [(3,3), (5,1), (23,1), (197,1), (389,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_620 : Check 620 [(2,4), (3,1), (17,1), (103,1), (311,1), (5653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_621 : Check 621 [(5,1), (7,1), (13,1), (17,1), (89,1), (349,1), (619,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_622 : Check 622 [(2,9), (3,1), (5,1), (13,1), (31,1), (137,1), (353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_623 : Check 623 [(3,3), (5,4), (23,1), (388133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_624 : Check 624 [(2,4), (5,1), (311,1), (313,1), (19469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_625 : Check 625 [(3,1), (7,1), (11,1), (19,1), (89,1), (577,1), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_626 : Check 626 [(2,9), (3,1), (5,1), (13,1), (97,1), (101,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_627 : Check 627 [(5,4), (13,1), (17,1), (37,1), (30241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_628 : Check 628 [(2,4), (3,2), (5,1), (7,1), (313,1), (98597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_629 : Check 629 [(3,1), (5,1), (11,1), (19,1), (53,1), (631,1), (1493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_630 : Check 630 [(2,8), (79,1), (157,1), (49613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_631 : Check 631 [(3,1), (5,1), (17,1), (37,1), (211,1), (79633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_632 : Check 632 [(2,4), (3,2), (5,1), (7,1), (61,1), (317,1), (1637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_633 : Check 633 [(5,1), (29,1), (41,1), (127,1), (337,1), (631,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_634 : Check 634 [(2,8), (3,1), (5,1), (13,1), (53,1), (79,1), (773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_635 : Check 635 [(3,1), (7,2), (13,1), (97,1), (211,1), (4157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_636 : Check 636 [(2,4), (5,3), (11,1), (29,1), (317,1), (809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_637 : Check 637 [(3,2), (5,1), (17,1), (71,1), (127,1), (23869,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_638 : Check 638 [(2,12), (3,1), (5,1), (17,1), (41,1), (53,1), (73,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_639 : Check 639 [(5,2), (7,2), (13,1), (641,1), (16333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_640 : Check 640 [(2,4), (3,1), (11,1), (13,1), (29,1), (107,1), (7877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_641 : Check 641 [(3,2), (5,1), (37,1), (71,1), (643,1), (2221,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_642 : Check 642 [(2,12), (5,1), (7,1), (23,1), (51521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_643 : Check 643 [(3,1), (5,1), (29,1), (43,1), (53,1), (269,1), (641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_644 : Check 644 [(2,4), (3,1), (5,1), (17,1), (19,1), (89,1), (107,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_645 : Check 645 [(541,1), (643,1), (647,1), (769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_646 : Check 646 [(2,8), (3,4), (5,1), (7,1), (23,1), (10433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_647 : Check 647 [(3,1), (5,1), (11,1), (13,2), (43,1), (59,1), (2477,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_648 : Check 648 [(2,4), (5,2), (13,1), (17,1), (19,1), (113,1), (929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_649 : Check 649 [(3,1), (5,1), (7,1), (31,1), (61,1), (647,1), (1381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_650 : Check 650 [(2,8), (3,4), (163,1), (52813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_651 : Check 651 [(5,1), (11,1), (59,1), (653,1), (84761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_652 : Check 652 [(2,4), (3,1), (5,2), (13,1), (109,1), (106277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_653 : Check 653 [(3,1), (5,1), (7,1), (13,1), (31,1), (131,1), (32801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_654 : Check 654 [(2,9), (5,1), (17,2), (37,1), (41,1), (163,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_655 : Check 655 [(3,2), (17,1), (73,1), (653,1), (25237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_656 : Check 656 [(2,4), (3,1), (5,1), (7,1), (47,1), (109,1), (21517,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_657 : Check 657 [(5,1), (131,1), (149,1), (659,1), (2897,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_658 : Check 658 [(2,9), (3,1), (5,1), (11,1), (41,1), (54121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_659 : Check 659 [(3,2), (5,1), (73,1), (661,1), (86857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_660 : Check 660 [(2,4), (7,1), (13,1), (47,1), (331,1), (8377,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_661 : Check 661 [(3,1), (5,2), (13,1), (17,1), (659,1), (17477,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_662 : Check 662 [(2,8), (3,1), (5,1), (11,1), (29,1), (83,1), (1889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_663 : Check 663 [(5,1), (7,1), (19,1), (661,1), (439573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_664 : Check 664 [(2,4), (3,2), (5,2), (37,1), (331,1), (4409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_665 : Check 665 [(3,1), (13,1), (17,1), (23,1), (29,1), (442229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_666 : Check 666 [(2,8), (5,1), (13,1), (83,1), (167,1), (853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_667 : Check 667 [(3,1), (5,1), (7,1), (19,1), (223,1), (444893,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_668 : Check 668 [(2,4), (3,2), (5,1), (37,1), (67,1), (281,1), (397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_669 : Check 669 [(5,1), (11,1), (23,1), (29,1), (61,1), (89513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_670 : Check 670 [(2,10), (3,1), (7,1), (167,1), (56113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_671 : Check 671 [(3,1), (5,1), (17,1), (223,1), (673,1), (5297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_672 : Check 672 [(2,4), (5,1), (17,1), (29,1), (67,1), (229,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_673 : Check 673 [(3,3), (5,2), (11,1), (13,1), (61,1), (34841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_674 : Check 674 [(2,10), (3,1), (5,1), (7,1), (13,2), (41,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_675 : Check 675 [(457,1), (673,1), (677,1), (997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_676 : Check 676 [(2,4), (3,1), (5,1), (73,1), (113,1), (313,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_677 : Check 677 [(3,3), (5,2), (7,1), (97,1), (458333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_678 : Check 678 [(2,8), (5,1), (13,2), (17,1), (37,1), (1553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_679 : Check 679 [(3,1), (5,1), (13,1), (41,1), (173,1), (227,1), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_680 : Check 680 [(2,4), (3,1), (11,1), (31,1), (113,1), (115601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_681 : Check 681 [(5,1), (7,1), (97,1), (683,1), (92753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_682 : Check 682 [(2,8), (3,2), (5,1), (17,1), (19,1), (53,1), (1097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_683 : Check 683 [(3,1), (5,1), (137,1), (227,1), (613,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_684 : Check 684 [(2,4), (5,1), (7,3), (11,1), (31,1), (149,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_685 : Check 685 [(3,1), (229,1), (683,1), (469229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_686 : Check 686 [(2,9), (3,2), (5,2), (13,1), (19,1), (43,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_687 : Check 687 [(5,1), (13,1), (53,1), (101,1), (137,1), (4673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_688 : Check 688 [(2,4), (3,1), (5,1), (7,3), (17,1), (23,1), (6961,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_689 : Check 689 [(3,1), (5,2), (17,1), (229,1), (691,1), (1117,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_690 : Check 690 [(2,9), (43,1), (173,1), (59513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_691 : Check 691 [(3,2), (5,1), (7,1), (11,1), (13,1), (29,1), (37,1), (53,1), (89,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_692 : Check 692 [(2,4), (3,1), (5,1), (13,1), (23,1), (347,1), (9209,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_693 : Check 693 [(5,1), (61,1), (139,1), (691,1), (7873,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_694 : Check 694 [(2,8), (3,1), (5,1), (29,1), (173,1), (12041,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_695 : Check 695 [(3,2), (7,1), (11,1), (17,1), (41,1), (409,1), (1181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_696 : Check 696 [(2,4), (5,1), (53,1), (347,1), (349,1), (457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_697 : Check 697 [(3,1), (5,1), (109,1), (139,1), (233,1), (4457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_698 : Check 698 [(2,8), (3,1), (5,2), (7,1), (29,1), (60901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_699 : Check 699 [(5,1), (13,1), (17,1), (41,1), (701,1), (7517,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_700 : Check 700 [(2,4), (3,3), (13,1), (349,1), (122501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_701 : Check 701 [(3,1), (5,1), (19,1), (29,1), (37,1), (233,1), (3389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_702 : Check 702 [(2,11), (5,2), (7,1), (11,1), (229,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_703 : Check 703 [(3,1), (5,1), (47,1), (701,1), (494213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_704 : Check 704 [(2,4), (3,3), (5,1), (13,1), (353,1), (24781,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_705 : Check 705 [(7,1), (13,2), (17,1), (19,1), (37,1), (101,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_706 : Check 706 [(2,11), (3,1), (5,1), (11,1), (17,1), (59,1), (733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_707 : Check 707 [(3,1), (5,1), (47,1), (709,1), (499853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_708 : Check 708 [(2,4), (5,1), (71,1), (113,1), (353,1), (1109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_709 : Check 709 [(3,2), (5,1), (7,1), (79,1), (101,1), (100537,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_710 : Check 710 [(2,8), (3,1), (59,1), (61,1), (89,1), (1033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_711 : Check 711 [(5,2), (23,1), (31,1), (73,1), (277,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_712 : Check 712 [(2,4), (3,1), (5,1), (7,1), (13,1), (17,1), (71,1), (9749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_713 : Check 713 [(3,2), (5,1), (11,1), (13,1), (79,1), (508373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_714 : Check 714 [(2,8), (5,2), (89,1), (179,1), (2549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_715 : Check 715 [(3,1), (23,1), (31,1), (37,1), (41,1), (239,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_716 : Check 716 [(2,4), (3,1), (5,1), (7,1), (17,1), (359,1), (25633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_717 : Check 717 [(5,1), (11,1), (13,1), (719,1), (514093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_718 : Check 718 [(2,9), (3,2), (5,1), (13,1), (179,1), (4957,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_719 : Check 719 [(3,1), (5,1), (7,1), (103,1), (239,1), (103393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_720 : Check 720 [(2,4), (19,2), (29,1), (41,1), (109,1), (359,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_721 : Check 721 [(3,1), (5,1), (241,1), (719,1), (103969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_722 : Check 722 [(2,9), (3,2), (5,1), (17,1), (181,1), (3833,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_723 : Check 723 [(5,2), (7,1), (17,1), (29,1), (97,1), (103,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_724 : Check 724 [(2,4), (3,1), (5,1), (11,2), (19,2), (26209,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_725 : Check 725 [(3,1), (13,1), (241,1), (727,1), (40433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_726 : Check 726 [(2,8), (5,1), (7,1), (13,1), (181,1), (13177,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_727 : Check 727 [(3,6), (5,2), (29,1), (101,1), (5233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_728 : Check 728 [(2,4), (3,1), (5,1), (11,2), (37,1), (73,1), (3581,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_729 : Check 729 [(5,1), (17,1), (43,1), (157,1), (677,1), (727,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_730 : Check 730 [(2,8), (3,1), (7,1), (13,1), (29,1), (61,1), (2297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_731 : Check 731 [(3,6), (5,1), (13,1), (733,1), (8221,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_732 : Check 732 [(2,4), (5,1), (73,1), (97,1), (367,1), (1381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_733 : Check 733 [(3,1), (5,1), (7,2), (17,1), (43,1), (89,1), (6037,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_734 : Check 734 [(2,10), (3,1), (5,1), (23,1), (61,1), (13469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_735 : Check 735 [(11,1), (53,1), (67,1), (733,1), (10193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_736 : Check 736 [(2,4), (3,2), (5,2), (41,1), (367,1), (5417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_737 : Check 737 [(3,1), (5,1), (7,2), (281,1), (739,1), (1933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_738 : Check 738 [(2,10), (5,1), (13,1), (23,1), (37,1), (5237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_739 : Check 739 [(3,1), (5,3), (11,1), (13,1), (17,1), (19,1), (67,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_740 : Check 740 [(2,4), (3,2), (7,1), (17,1), (41,1), (53,1), (8053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_741 : Check 741 [(5,1), (193,1), (569,1), (739,1), (743,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_742 : Check 742 [(2,8), (3,1), (5,1), (31,1), (37,1), (68821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_743 : Check 743 [(3,1), (5,1), (13,1), (19,1), (149,1), (552053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_744 : Check 744 [(2,4), (5,1), (7,1), (13,1), (53,1), (373,1), (2129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_745 : Check 745 [(3,2), (83,1), (743,1), (555029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_746 : Check 746 [(2,8), (3,1), (5,1), (11,1), (17,1), (31,1), (13913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_747 : Check 747 [(5,1), (7,1), (107,1), (149,1), (593,1), (941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_748 : Check 748 [(2,4), (3,1), (5,3), (137,1), (373,1), (1021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_749 : Check 749 [(3,2), (5,1), (29,1), (53,1), (73,1), (83,1), (751,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_750 : Check 750 [(2,9), (11,1), (17,1), (47,1), (70313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_751 : Check 751 [(3,1), (5,1), (7,1), (13,1), (107,1), (251,1), (8677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_752 : Check 752 [(2,4), (3,1), (5,3), (13,1), (29,1), (37,1), (3821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_753 : Check 753 [(5,1), (151,1), (751,1), (567013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_754 : Check 754 [(2,9), (3,3), (5,1), (7,1), (47,1), (61,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_755 : Check 755 [(3,1), (251,1), (757,1), (570029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_756 : Check 756 [(2,4), (5,1), (13,1), (17,1), (29,1), (41,2), (379,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_757 : Check 757 [(3,1), (5,1), (11,1), (13,1), (17,1), (23,1), (151,1), (2593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_758 : Check 758 [(2,8), (3,3), (5,1), (7,1), (19,1), (71821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_759 : Check 759 [(5,1), (29,2), (137,1), (757,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_760 : Check 760 [(2,4), (3,1), (127,1), (197,1), (379,1), (733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_761 : Check 761 [(3,1), (5,3), (7,1), (11,1), (23,1), (41,1), (109,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_762 : Check 762 [(2,8), (5,1), (19,1), (181,1), (191,1), (401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_763 : Check 763 [(3,2), (5,1), (17,1), (761,1), (582173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_764 : Check 764 [(2,4), (3,1), (5,2), (13,1), (127,1), (383,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_765 : Check 765 [(7,1), (13,1), (37,1), (59,1), (109,1), (15817,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_766 : Check 766 [(2,13), (3,1), (5,1), (191,1), (14669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_767 : Check 767 [(3,2), (5,1), (17,1), (769,1), (588293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_768 : Check 768 [(2,4), (5,1), (7,1), (11,1), (383,1), (147457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_769 : Check 769 [(3,1), (5,1), (13,1), (59,1), (257,1), (118273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_770 : Check 770 [(2,13), (3,1), (13,1), (193,1), (5701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_771 : Check 771 [(5,1), (61,1), (769,1), (773,1), (1949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_772 : Check 772 [(2,4), (3,2), (5,1), (7,1), (11,1), (43,1), (148997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_773 : Check 773 [(3,1), (5,2), (17,1), (31,1), (257,1), (35149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_774 : Check 774 [(2,8), (5,1), (17,1), (97,1), (193,1), (881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_775 : Check 775 [(3,1), (7,1), (37,1), (349,1), (773,1), (1721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_776 : Check 776 [(2,4), (3,2), (5,1), (43,1), (389,1), (30109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_777 : Check 777 [(5,2), (13,1), (19,1), (31,1), (41,1), (46441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_778 : Check 778 [(2,8), (3,1), (5,1), (13,1), (29,1), (97,1), (2609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_779 : Check 779 [(3,1), (5,1), (7,1), (11,1), (37,1), (71,1), (121369,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_780 : Check 780 [(2,4), (17,1), (23,1), (89,1), (389,1), (1709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_781 : Check 781 [(3,3), (5,1), (19,1), (29,1), (41,1), (121993,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_782 : Check 782 [(2,9), (3,1), (5,1), (7,2), (13,1), (76441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_783 : Check 783 [(5,1), (11,1), (13,1), (71,1), (157,1), (47161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_784 : Check 784 [(2,4), (3,1), (5,1), (17,1), (23,1), (73,1), (131,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_785 : Check 785 [(3,3), (29,1), (787,1), (616229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_786 : Check 786 [(2,9), (5,2), (7,2), (197,1), (3089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_787 : Check 787 [(3,1), (5,1), (157,1), (263,1), (619373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_788 : Check 788 [(2,4), (3,1), (5,1), (29,1), (53,1), (79,1), (101,1), (131,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_789 : Check 789 [(5,2), (7,1), (37,1), (113,1), (673,1), (787,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_790 : Check 790 [(2,8), (3,2), (11,1), (13,1), (17,1), (197,1), (353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_791 : Check 791 [(3,1), (5,1), (13,1), (17,2), (61,1), (263,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_792 : Check 792 [(2,4), (5,1), (79,1), (397,1), (156817,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_793 : Check 793 [(3,1), (5,1), (7,1), (53,1), (113,1), (557,1), (1129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_794 : Check 794 [(2,8), (3,2), (5,1), (11,1), (199,1), (15761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_795 : Check 795 [(13,1), (61,1), (797,1), (632029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_796 : Check 796 [(2,4), (3,1), (5,1), (7,1), (13,1), (19,1), (397,1), (2437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_797 : Check 797 [(3,1), (5,1), (17,1), (41,1), (47,1), (53,1), (15493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_798 : Check 798 [(2,10), (5,2), (199,1), (79601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_799 : Check 799 [(3,2), (5,1), (89,1), (797,1), (127681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_800 : Check 800 [(2,4), (3,1), (7,1), (19,1), (401,1), (160001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_801 : Check 801 [(5,1), (11,1), (17,1), (47,1), (73,1), (128321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_802 : Check 802 [(2,10), (3,1), (5,2), (37,1), (41,1), (53,1), (67,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_803 : Check 803 [(3,2), (5,1), (7,1), (13,1), (23,1), (89,1), (193,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_804 : Check 804 [(2,4), (5,1), (13,1), (31,1), (401,1), (32321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_805 : Check 805 [(3,1), (11,1), (73,1), (269,1), (648029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_806 : Check 806 [(2,8), (3,1), (5,1), (67,1), (101,1), (109,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_807 : Check 807 [(5,1), (7,1), (17,1), (23,1), (29,1), (809,1), (1321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_808 : Check 808 [(2,4), (3,4), (5,1), (13,1), (17,1), (31,1), (9601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_809 : Check 809 [(3,1), (5,1), (13,1), (269,1), (811,1), (10069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_810 : Check 810 [(2,8), (7,1), (29,1), (101,1), (82013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_811 : Check 811 [(3,1), (5,2), (271,1), (809,1), (26309,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_812 : Check 812 [(2,4), (3,4), (5,1), (11,1), (37,1), (164837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_813 : Check 813 [(5,1), (163,1), (811,1), (660973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_814 : Check 814 [(2,9), (3,1), (5,2), (7,1), (17,1), (29,1), (3313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_815 : Check 815 [(3,1), (19,1), (43,1), (61,1), (271,1), (10889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_816 : Check 816 [(2,4), (5,1), (11,1), (13,2), (37,1), (197,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_817 : Check 817 [(3,2), (5,1), (7,1), (13,1), (29,1), (163,1), (23017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_818 : Check 818 [(2,9), (3,1), (5,1), (17,1), (41,1), (83641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_819 : Check 819 [(5,1), (19,1), (43,1), (821,1), (134153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_820 : Check 820 [(2,4), (3,1), (97,1), (137,1), (409,1), (1733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_821 : Check 821 [(3,2), (5,1), (7,1), (13,1), (113,1), (823,1), (1193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_822 : Check 822 [(2,8), (5,1), (13,1), (41,1), (73,1), (89,1), (103,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_823 : Check 823 [(3,1), (5,2), (11,1), (821,1), (677333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_824 : Check 824 [(2,4), (3,1), (5,1), (7,1), (17,1), (59,1), (137,1), (1997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_825 : Check 825 [(17,1), (823,1), (827,1), (40037,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_826 : Check 826 [(2,8), (3,2), (5,1), (23,1), (37,1), (103,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_827 : Check 827 [(3,1), (5,2), (11,1), (829,1), (683933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_828 : Check 828 [(2,4), (5,1), (7,1), (59,1), (83,1), (101,1), (1697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_829 : Check 829 [(3,1), (5,1), (13,1), (97,1), (109,1), (277,1), (827,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_830 : Check 830 [(2,11), (3,2), (13,1), (23,1), (86113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_831 : Check 831 [(5,1), (7,2), (17,1), (829,1), (138113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_832 : Check 832 [(2,4), (3,1), (5,1), (61,1), (83,1), (139,1), (2837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_833 : Check 833 [(3,1), (5,1), (149,1), (167,1), (277,1), (4657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_834 : Check 834 [(2,11), (5,1), (11,1), (13,1), (19,1), (17389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_835 : Check 835 [(3,3), (7,2), (13,1), (17,1), (31,1), (53633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_836 : Check 836 [(2,4), (3,1), (5,2), (29,1), (139,1), (241,1), (419,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_837 : Check 837 [(5,1), (167,1), (839,1), (700573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_838 : Check 838 [(2,8), (3,1), (5,1), (7,1), (11,1), (19,1), (41,1), (2141,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_839 : Check 839 [(3,3), (5,2), (29,2), (31,1), (37,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_840 : Check 840 [(2,4), (419,1), (421,1), (176401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_841 : Check 841 [(3,1), (5,1), (17,1), (53,1), (157,1), (281,1), (839,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_842 : Check 842 [(2,8), (3,1), (5,1), (7,1), (13,1), (17,1), (211,1), (401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_843 : Check 843 [(5,1), (13,2), (29,2), (41,1), (17333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_844 : Check 844 [(2,4), (3,2), (5,1), (47,1), (421,1), (35617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_845 : Check 845 [(3,1), (7,1), (11,2), (281,1), (714029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_846 : Check 846 [(2,9), (5,1), (29,1), (53,1), (211,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_847 : Check 847 [(3,1), (5,1), (13,2), (283,1), (717413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_848 : Check 848 [(2,4), (3,2), (5,2), (13,1), (17,1), (47,1), (13829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_849 : Check 849 [(5,1), (7,1), (11,2), (23,1), (37,1), (144161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_850 : Check 850 [(2,9), (3,1), (53,1), (71,1), (90313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_851 : Check 851 [(3,1), (5,1), (241,1), (283,1), (601,1), (853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_852 : Check 852 [(2,4), (5,2), (7,1), (17,1), (61,1), (173,1), (1049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_853 : Check 853 [(3,2), (5,1), (19,1), (23,1), (37,1), (727613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_854 : Check 854 [(2,8), (3,1), (5,1), (71,1), (107,1), (18233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_855 : Check 855 [(13,1), (53,1), (853,1), (857,1), (1061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_856 : Check 856 [(2,4), (3,1), (5,1), (7,1), (11,1), (13,1), (61,1), (36637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_857 : Check 857 [(3,2), (5,1), (19,1), (73,1), (859,1), (10061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_858 : Check 858 [(2,8), (5,1), (17,1), (43,1), (107,1), (5413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_859 : Check 859 [(3,1), (5,1), (7,1), (17,1), (41,1), (857,1), (8681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_860 : Check 860 [(2,4), (3,1), (11,1), (13,1), (431,1), (184901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_861 : Check 861 [(5,2), (13,1), (859,1), (863,1), (2281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_862 : Check 862 [(2,10), (3,3), (5,1), (43,1), (293,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_863 : Check 863 [(3,1), (5,1), (7,1), (37,1), (41,1), (173,1), (20129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_864 : Check 864 [(2,4), (5,3), (431,1), (433,1), (1493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_865 : Check 865 [(3,1), (17,2), (29,1), (863,1), (25801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_866 : Check 866 [(2,10), (3,3), (5,1), (7,1), (31,1), (18749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_867 : Check 867 [(5,1), (11,1), (79,1), (173,1), (181,1), (4153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_868 : Check 868 [(2,4), (3,1), (5,1), (13,1), (29,1), (433,1), (14489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_869 : Check 869 [(3,1), (5,1), (13,1), (17,2), (67,1), (89,1), (1697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_870 : Check 870 [(2,8), (7,1), (31,1), (109,1), (94613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_871 : Check 871 [(3,2), (5,1), (11,1), (79,1), (97,1), (151729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_872 : Check 872 [(2,4), (3,1), (5,1), (19,1), (23,1), (29,1), (190097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_873 : Check 873 [(5,3), (7,1), (13,1), (67,1), (661,1), (1153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_874 : Check 874 [(2,8), (3,1), (5,1), (13,2), (73,1), (109,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_875 : Check 875 [(3,2), (17,1), (29,1), (97,1), (877,1), (1553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_876 : Check 876 [(2,4), (5,1), (17,1), (19,1), (23,1), (37,1), (61,1), (439,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_877 : Check 877 [(3,1), (5,3), (7,1), (233,1), (293,1), (3301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_878 : Check 878 [(2,9), (3,1), (5,1), (11,1), (73,1), (173,1), (557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_879 : Check 879 [(5,1), (41,1), (877,1), (881,1), (3769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_880 : Check 880 [(2,4), (3,2), (7,2), (439,1), (193601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_881 : Check 881 [(3,1), (5,1), (13,1), (293,1), (883,1), (11941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_882 : Check 882 [(2,9), (5,1), (11,1), (13,1), (17,1), (97241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_883 : Check 883 [(3,1), (5,1), (59,1), (881,1), (779693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_884 : Check 884 [(2,4), (3,2), (5,1), (7,2), (41,1), (443,1), (953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_885 : Check 885 [(137,1), (883,1), (887,1), (5717,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_886 : Check 886 [(2,8), (3,1), (5,4), (13,1), (17,1), (37,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_887 : Check 887 [(3,1), (5,1), (7,1), (13,1), (59,1), (127,1), (60521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_888 : Check 888 [(2,4), (5,1), (89,1), (443,1), (197137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_889 : Check 889 [(3,4), (5,2), (11,1), (101,1), (313,1), (887,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_890 : Check 890 [(2,8), (3,1), (37,1), (223,1), (99013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_891 : Check 891 [(5,1), (7,1), (19,1), (47,1), (127,1), (158777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_892 : Check 892 [(2,4), (3,1), (5,1), (17,1), (89,1), (149,1), (11701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_893 : Check 893 [(3,4), (5,1), (11,1), (17,1), (61,1), (179,1), (769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_894 : Check 894 [(2,12), (5,1), (7,1), (13,1), (29,1), (53,1), (223,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_895 : Check 895 [(3,1), (13,1), (19,1), (23,1), (47,1), (73,1), (10973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_896 : Check 896 [(2,4), (3,1), (5,1), (137,1), (149,1), (293,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_897 : Check 897 [(5,1), (29,1), (31,1), (179,1), (804613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_898 : Check 898 [(2,12), (3,2), (5,2), (7,1), (100801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_899 : Check 899 [(3,1), (5,1), (13,1), (17,1), (23,1), (53,1), (161641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_900 : Check 900 [(2,4), (11,1), (13,1), (37,1), (41,1), (421,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_901 : Check 901 [(3,1), (5,1), (7,1), (29,1), (31,1), (43,1), (229,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_902 : Check 902 [(2,8), (3,2), (5,2), (113,1), (101701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_903 : Check 903 [(5,1), (17,1), (53,1), (181,1), (815413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_904 : Check 904 [(2,4), (3,1), (5,1), (11,1), (29,1), (41,1), (151,1), (1409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_905 : Check 905 [(3,1), (7,1), (43,1), (907,1), (819029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_906 : Check 906 [(2,8), (5,1), (113,1), (227,1), (20521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_907 : Check 907 [(3,2), (5,1), (13,1), (101,1), (181,1), (63281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_908 : Check 908 [(2,4), (3,1), (5,1), (7,1), (13,1), (53,1), (151,1), (3889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_909 : Check 909 [(5,1), (17,1), (907,1), (911,1), (9721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_910 : Check 910 [(2,9), (3,1), (17,1), (19,1), (227,1), (6089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_911 : Check 911 [(3,2), (5,2), (11,1), (83,1), (89,1), (101,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_912 : Check 912 [(2,4), (5,1), (7,1), (13,1), (269,1), (457,1), (773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_913 : Check 913 [(3,1), (5,1), (13,1), (37,1), (61,1), (911,1), (1733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_914 : Check 914 [(2,9), (3,1), (5,2), (19,1), (229,1), (4177,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_915 : Check 915 [(7,1), (11,1), (83,1), (109,1), (131,1), (7681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_916 : Check 916 [(2,4), (3,3), (5,1), (17,1), (457,1), (41953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_917 : Check 917 [(3,1), (5,1), (61,1), (97,1), (919,1), (8669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_918 : Check 918 [(2,8), (5,1), (23,1), (229,1), (105341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_919 : Check 919 [(3,1), (5,1), (7,1), (131,1), (307,1), (168913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_920 : Check 920 [(2,4), (3,3), (13,1), (17,1), (41,1), (397,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_921 : Check 921 [(5,1), (13,1), (71,1), (919,1), (169649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_922 : Check 922 [(2,8), (3,1), (5,1), (7,1), (11,1), (23,1), (106261,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_923 : Check 923 [(3,1), (5,2), (29,2), (37,1), (307,1), (1013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_924 : Check 924 [(2,4), (5,1), (461,1), (463,1), (42689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_925 : Check 925 [(3,2), (13,1), (41,2), (71,1), (103,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_926 : Check 926 [(2,10), (3,1), (5,1), (7,1), (11,1), (13,1), (17,1), (29,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_927 : Check 927 [(5,2), (17,1), (37,1), (929,1), (50549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_928 : Check 928 [(2,4), (3,1), (5,1), (31,1), (463,1), (215297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_929 : Check 929 [(3,2), (5,1), (7,2), (19,1), (101,1), (103,1), (1709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_930 : Check 930 [(2,10), (29,1), (73,1), (233,1), (1481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_931 : Check 931 [(3,1), (5,1), (229,1), (311,1), (757,1), (929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_932 : Check 932 [(2,4), (3,1), (5,1), (31,1), (467,1), (217157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_933 : Check 933 [(5,1), (7,2), (11,1), (13,1), (17,1), (19,1), (29,1), (2309,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_934 : Check 934 [(2,8), (3,2), (5,1), (13,1), (113,1), (193,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_935 : Check 935 [(3,1), (311,1), (937,1), (874229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_936 : Check 936 [(2,4), (5,2), (7,1), (67,1), (467,1), (8761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_937 : Check 937 [(3,1), (5,1), (11,1), (17,1), (37,1), (61,1), (313,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_938 : Check 938 [(2,8), (3,2), (5,1), (13,1), (47,1), (109,1), (1009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_939 : Check 939 [(5,2), (13,1), (937,1), (941,1), (2713,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_940 : Check 940 [(2,4), (3,1), (7,1), (67,1), (157,1), (220901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_941 : Check 941 [(3,1), (5,1), (23,1), (41,1), (313,1), (409,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_942 : Check 942 [(2,9), (5,1), (47,1), (59,1), (110921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_943 : Check 943 [(3,3), (5,1), (7,1), (17,3), (181,1), (941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_944 : Check 944 [(2,4), (3,1), (5,1), (11,1), (17,1), (43,1), (157,1), (2621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_945 : Check 945 [(23,1), (41,1), (947,1), (893029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_946 : Check 946 [(2,9), (3,1), (5,1), (13,1), (59,1), (79,1), (1721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_947 : Check 947 [(3,3), (5,1), (7,1), (13,1), (53,1), (73,1), (16921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_948 : Check 948 [(2,4), (5,2), (11,1), (19,1), (43,1), (224677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_949 : Check 949 [(3,1), (5,1), (281,1), (317,1), (641,1), (947,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_950 : Check 950 [(2,8), (3,1), (7,1), (17,1), (37,1), (79,1), (3049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_951 : Check 951 [(5,1), (13,1), (73,1), (277,1), (653,1), (953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_952 : Check 952 [(2,4), (3,2), (5,2), (13,1), (19,1), (29,1), (53,1), (601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_953 : Check 953 [(3,1), (5,1), (191,1), (317,1), (908213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_954 : Check 954 [(2,8), (5,1), (7,1), (17,1), (61,1), (239,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_955 : Check 955 [(3,1), (11,1), (29,1), (149,1), (953,1), (6121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_956 : Check 956 [(2,4), (3,2), (5,1), (53,1), (479,1), (45697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_957 : Check 957 [(5,1), (7,1), (137,1), (191,1), (197,1), (4649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_958 : Check 958 [(2,11), (3,1), (5,1), (89,1), (239,1), (1289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_959 : Check 959 [(3,1), (5,1), (11,1), (13,1), (29,1), (31,2), (14149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_960 : Check 960 [(2,4), (13,1), (17,1), (37,1), (479,1), (13553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_961 : Check 961 [(3,2), (5,2), (7,1), (17,1), (41,1), (53,1), (107,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_962 : Check 962 [(2,11), (3,1), (5,1), (29,1), (241,1), (3989,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_963 : Check 963 [(5,1), (31,2), (193,1), (927373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_964 : Check 964 [(2,4), (3,1), (5,2), (7,1), (13,1), (23,1), (37,1), (9293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_965 : Check 965 [(3,2), (13,1), (107,1), (967,1), (71633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_966 : Check 966 [(2,8), (5,1), (11,2), (41,1), (241,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_967 : Check 967 [(3,1), (5,1), (17,1), (19,1), (193,1), (935093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_968 : Check 968 [(2,4), (3,1), (5,1), (7,1), (23,1), (73,1), (97,1), (3209,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_969 : Check 969 [(5,1), (967,1), (971,1), (187793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_970 : Check 970 [(2,8), (3,5), (11,2), (337,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_971 : Check 971 [(3,1), (5,1), (7,1), (17,1), (19,1), (139,1), (269,1), (701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_972 : Check 972 [(2,4), (5,1), (13,1), (97,1), (487,1), (18169,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_973 : Check 973 [(3,1), (5,2), (13,1), (971,1), (946733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_974 : Check 974 [(2,9), (3,5), (5,1), (37,1), (61,1), (641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_975 : Check 975 [(7,1), (139,1), (353,1), (977,1), (2693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_976 : Check 976 [(2,4), (3,1), (5,1), (163,1), (487,1), (47629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_977 : Check 977 [(3,1), (5,2), (11,1), (13,1), (17,1), (89,1), (56149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_978 : Check 978 [(2,9), (5,1), (7,2), (13,1), (17,1), (61,1), (541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_979 : Check 979 [(3,2), (5,1), (109,1), (977,1), (191689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_980 : Check 980 [(2,4), (3,1), (163,1), (491,1), (240101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_981 : Check 981 [(5,1), (11,1), (29,1), (89,1), (983,1), (6637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_982 : Check 982 [(2,8), (3,1), (5,1), (7,2), (41,1), (149,1), (809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_983 : Check 983 [(3,2), (5,1), (109,1), (197,1), (966293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_984 : Check 984 [(2,4), (5,1), (17,1), (29,1), (491,1), (48413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_985 : Check 985 [(3,1), (7,1), (13,2), (47,1), (983,1), (5741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_986 : Check 986 [(2,8), (3,1), (5,2), (13,1), (19,1), (41,1), (4861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_987 : Check 987 [(5,1), (23,1), (37,1), (43,1), (113,1), (197,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_988 : Check 988 [(2,4), (3,2), (5,1), (11,1), (17,1), (29,1), (277,1), (881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_989 : Check 989 [(3,1), (5,5), (7,1), (47,1), (313,1), (991,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_990 : Check 990 [(2,10), (13,1), (19,1), (31,1), (101,1), (1213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_991 : Check 991 [(3,1), (5,1), (13,1), (23,1), (29,1), (43,1), (331,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_992 : Check 992 [(2,4), (3,2), (5,1), (7,1), (11,1), (71,1), (246017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_993 : Check 993 [(5,1), (199,1), (991,1), (986053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_994 : Check 994 [(2,10), (3,1), (5,1), (17,1), (31,1), (83,1), (1453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_995 : Check 995 [(3,1), (17,1), (331,1), (997,1), (58237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_996 : Check 996 [(2,4), (5,1), (7,1), (71,1), (193,1), (257,1), (499,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_997 : Check 997 [(3,3), (5,1), (37,1), (199,1), (994013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_998 : Check 998 [(2,8), (3,1), (5,3), (13,1), (61,1), (83,1), (157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_999 : Check 999 [(5,1), (7,1), (11,1), (13,1), (997,1), (199601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1000 : Check 1000 [(2,4), (3,1), (53,2), (89,1), (167,1), (499,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1001 : Check 1001 [(3,3), (5,1), (17,1), (37,1), (59,1), (200401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1002 : Check 1002 [(2,8), (5,3), (41,1), (251,1), (3061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1003 : Check 1003 [(3,1), (5,1), (7,1), (11,1), (13,1), (67,1), (73,1), (13781,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1004 : Check 1004 [(2,4), (3,1), (5,1), (13,1), (167,1), (503,1), (3877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1005 : Check 1005 [(17,1), (19,1), (53,1), (59,1), (617,1), (1637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1006 : Check 1006 [(2,9), (3,2), (5,1), (7,1), (251,1), (25301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1007 : Check 1007 [(3,1), (5,1), (41,1), (67,1), (1009,1), (24733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1008 : Check 1008 [(2,4), (5,1), (101,1), (389,1), (503,1), (653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1009 : Check 1009 [(3,1), (5,1), (19,1), (53,1), (337,1), (203617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1010 : Check 1010 [(2,9), (3,2), (7,1), (11,1), (23,1), (29,1), (4397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1011 : Check 1011 [(5,3), (13,1), (17,1), (37,1), (1009,1), (1013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1012 : Check 1012 [(2,4), (3,1), (5,1), (13,2), (17,1), (101,1), (15061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1013 : Check 1013 [(3,1), (5,1), (7,1), (29,1), (197,1), (337,1), (5209,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1014 : Check 1014 [(2,8), (5,2), (11,1), (23,1), (53,1), (97,1), (127,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1015 : Check 1015 [(3,2), (61,1), (113,1), (1013,1), (16889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1016 : Check 1016 [(2,4), (3,1), (5,1), (13,2), (509,1), (51613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1017 : Check 1017 [(5,1), (7,1), (13,1), (29,1), (1019,1), (79561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1018 : Check 1018 [(2,8), (3,1), (5,1), (17,1), (127,1), (281,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1019 : Check 1019 [(3,2), (5,1), (113,1), (1021,1), (207673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1020 : Check 1020 [(2,4), (7,1), (29,1), (73,1), (509,1), (8969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1021 : Check 1021 [(3,1), (5,1), (11,1), (31,1), (1019,1), (208489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1022 : Check 1022 [(2,15), (3,1), (5,1), (17,1), (137,1), (953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1023 : Check 1023 [(5,2), (41,1), (97,1), (1021,1), (10789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1024 : Check 1024 [(2,4), (3,3), (5,1), (7,1), (13,1), (19,1), (37,1), (73,1), (109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1025 : Check 1025 [(3,1), (11,1), (13,1), (31,1), (79,1), (173,1), (6073,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1026 : Check 1026 [(2,15), (5,1), (257,1), (26317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1027 : Check 1027 [(3,1), (5,2), (7,3), (41,1), (1054733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1028 : Check 1028 [(2,4), (3,3), (5,1), (17,1), (19,1), (103,1), (15541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1029 : Check 1029 [(5,1), (13,1), (17,1), (79,1), (1031,1), (12457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1030 : Check 1030 [(2,8), (3,1), (13,1), (43,1), (101,2), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1031 : Check 1031 [(3,1), (5,1), (7,3), (1033,1), (212593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1032 : Check 1032 [(2,4), (5,1), (11,1), (47,1), (103,1), (449,1), (593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1033 : Check 1033 [(3,2), (5,1), (23,1), (137,1), (1031,1), (7789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1034 : Check 1034 [(2,8), (3,1), (5,1), (7,1), (37,1), (43,1), (26729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1035 : Check 1035 [(17,1), (61,1), (1033,1), (1071229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1036 : Check 1036 [(2,4), (3,1), (5,2), (11,1), (47,1), (173,1), (10733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1037 : Check 1037 [(3,2), (5,1), (13,1), (23,1), (1039,1), (82721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1038 : Check 1038 [(2,9), (5,1), (7,1), (13,1), (37,1), (134681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1039 : Check 1039 [(3,1), (5,2), (17,1), (29,1), (61,1), (347,1), (1489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1040 : Check 1040 [(2,4), (3,1), (173,1), (317,1), (521,1), (853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1041 : Check 1041 [(5,1), (7,1), (73,1), (149,1), (1039,1), (2969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1042 : Check 1042 [(2,9), (3,2), (5,1), (13,1), (29,1), (135721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1043 : Check 1043 [(3,1), (5,1), (11,1), (13,2), (19,1), (41,1), (157,1), (347,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1044 : Check 1044 [(2,4), (5,1), (521,1), (523,1), (54497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1045 : Check 1045 [(3,1), (7,1), (17,1), (149,1), (349,1), (64237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1046 : Check 1046 [(2,8), (3,2), (5,1), (17,1), (29,1), (131,1), (1609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1047 : Check 1047 [(5,1), (11,1), (19,1), (89,1), (109,1), (113,1), (1049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1048 : Check 1048 [(2,4), (3,1), (5,2), (7,1), (37,1), (41,1), (181,1), (523,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1049 : Check 1049 [(3,1), (5,1), (29,1), (349,1), (1051,1), (7589,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1050 : Check 1050 [(2,8), (13,1), (131,1), (263,1), (10601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1051 : Check 1051 [(3,4), (5,1), (13,1), (173,1), (1049,1), (1277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1052 : Check 1052 [(2,4), (3,1), (5,2), (7,1), (17,1), (31,1), (337,1), (821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1053 : Check 1053 [(5,1), (53,1), (211,1), (1051,1), (20921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1054 : Check 1054 [(2,10), (3,1), (5,1), (11,1), (263,1), (27773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1055 : Check 1055 [(3,4), (7,1), (13,1), (151,1), (1113029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1056 : Check 1056 [(2,4), (5,1), (13,1), (17,1), (23,2), (31,1), (4289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1057 : Check 1057 [(3,1), (5,1), (211,1), (353,1), (1117253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1058 : Check 1058 [(2,10), (3,1), (5,1), (11,1), (53,1), (139921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1059 : Check 1059 [(5,1), (7,1), (61,1), (151,1), (1061,1), (3677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1060 : Check 1060 [(2,4), (3,2), (23,2), (59,1), (257,1), (1093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1061 : Check 1061 [(3,1), (5,2), (37,1), (353,1), (1063,1), (1217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1062 : Check 1062 [(2,8), (5,1), (7,1), (17,1), (19,1), (53,1), (8293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1063 : Check 1063 [(3,1), (5,1), (13,1), (17,1), (71,1), (1061,1), (5113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1064 : Check 1064 [(2,4), (3,2), (5,2), (13,1), (41,1), (59,1), (11321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1065 : Check 1065 [(11,1), (97,1), (397,1), (1063,1), (2857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1066 : Check 1066 [(2,8), (3,1), (5,1), (7,1), (19,1), (89,1), (28409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1067 : Check 1067 [(3,1), (5,1), (53,1), (71,1), (1069,1), (21481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1068 : Check 1068 [(2,4), (5,1), (13,1), (29,1), (41,1), (107,1), (9833,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1069 : Check 1069 [(3,2), (5,1), (7,1), (11,1), (13,1), (17,1), (97,1), (17581,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1070 : Check 1070 [(2,9), (3,1), (67,1), (89,1), (143113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1071 : Check 1071 [(5,1), (29,1), (37,1), (1069,1), (229409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1072 : Check 1072 [(2,4), (3,1), (5,1), (107,1), (179,1), (287297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1073 : Check 1073 [(3,2), (5,2), (7,1), (17,1), (43,1), (1151333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1074 : Check 1074 [(2,9), (5,1), (67,1), (269,1), (28837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1075 : Check 1075 [(3,1), (29,1), (37,1), (359,1), (1155629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1076 : Check 1076 [(2,4), (3,1), (5,1), (7,2), (11,1), (13,1), (61,1), (73,1), (179,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1077 : Check 1077 [(5,2), (13,1), (43,1), (83,1), (241,1), (4813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1078 : Check 1078 [(2,8), (3,3), (5,1), (29,1), (269,1), (5009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1079 : Check 1079 [(3,1), (5,1), (17,1), (23,1), (47,1), (359,1), (13697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1080 : Check 1080 [(2,4), (7,2), (11,1), (17,2), (541,1), (1009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1081 : Check 1081 [(3,1), (5,1), (13,1), (19,2), (83,1), (233713,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1082 : Check 1082 [(2,8), (3,3), (5,1), (13,1), (271,1), (11257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1083 : Check 1083 [(5,1), (7,1), (23,1), (31,1), (47,1), (1172893,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1084 : Check 1084 [(2,4), (3,1), (5,1), (41,1), (181,1), (541,1), (1433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1085 : Check 1085 [(3,1), (19,2), (37,1), (1087,1), (31817,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1086 : Check 1086 [(2,11), (5,2), (17,1), (271,1), (5897,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1087 : Check 1087 [(3,2), (5,1), (7,1), (11,2), (31,1), (1181573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1088 : Check 1088 [(2,4), (3,1), (5,1), (109,1), (181,1), (295937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1089 : Check 1089 [(5,2), (13,1), (41,1), (89,1), (1087,1), (1091,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1090 : Check 1090 [(2,11), (3,1), (7,1), (13,1), (17,1), (148513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1091 : Check 1091 [(3,2), (5,1), (11,2), (101,1), (1093,1), (2357,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1092 : Check 1092 [(2,4), (5,1), (109,1), (241,1), (547,1), (1237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1093 : Check 1093 [(3,1), (5,1), (73,1), (521,1), (1091,1), (2293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1094 : Check 1094 [(2,8), (3,1), (5,1), (7,1), (13,1), (137,1), (29921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1095 : Check 1095 [(13,1), (1093,1), (1097,1), (92233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1096 : Check 1096 [(2,4), (3,2), (5,1), (17,1), (61,1), (547,1), (3533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1097 : Check 1097 [(3,1), (5,1), (7,1), (17,1), (29,1), (73,1), (157,1), (2441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1098 : Check 1098 [(2,8), (5,2), (11,1), (37,1), (137,1), (4073,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1099 : Check 1099 [(3,1), (5,1), (367,1), (1097,1), (241561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1100 : Check 1100 [(2,4), (3,2), (19,1), (29,1), (61,1), (113,1), (2677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1101 : Check 1101 [(5,1), (7,1), (157,1), (1103,1), (242441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1102 : Check 1102 [(2,9), (3,1), (5,2), (11,1), (13,1), (23,1), (11677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1103 : Check 1103 [(3,1), (5,1), (13,1), (17,1), (367,1), (1013,1), (1201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1104 : Check 1104 [(2,4), (5,1), (7,1), (19,1), (29,1), (79,1), (149,1), (409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1105 : Check 1105 [(3,3), (41,1), (1103,1), (1221029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1106 : Check 1106 [(2,9), (3,1), (5,1), (23,1), (53,1), (277,1), (577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1107 : Check 1107 [(5,1), (13,1), (17,1), (29,1), (1109,1), (42257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1108 : Check 1108 [(2,4), (3,1), (5,1), (7,1), (13,1), (37,1), (79,1), (23609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1109 : Check 1109 [(3,3), (5,1), (11,1), (41,1), (101,1), (245977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1110 : Check 1110 [(2,8), (139,1), (233,1), (277,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1111 : Check 1111 [(3,1), (5,2), (7,1), (53,1), (97,1), (509,1), (1109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1112 : Check 1112 [(2,4), (3,1), (5,1), (37,1), (557,1), (309137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1113 : Check 1113 [(5,1), (11,1), (17,1), (101,1), (223,1), (72869,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1114 : Check 1114 [(2,8), (3,2), (5,3), (17,1), (31,1), (73,1), (139,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1115 : Check 1115 [(3,1), (7,1), (13,1), (53,1), (1117,1), (95633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1116 : Check 1116 [(2,4), (5,1), (13,1), (43,1), (557,1), (62273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1117 : Check 1117 [(3,1), (5,1), (223,1), (373,1), (1247693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1118 : Check 1118 [(2,10), (3,2), (5,1), (7,1), (31,1), (156241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1119 : Check 1119 [(5,1), (19,1), (59,1), (1117,1), (250433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1120 : Check 1120 [(2,4), (3,1), (11,1), (13,1), (17,1), (43,1), (53,1), (61,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1121 : Check 1121 [(3,1), (5,1), (13,1), (373,1), (1123,1), (19333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1122 : Check 1122 [(2,10), (5,1), (7,1), (37,1), (281,1), (4253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1123 : Check 1123 [(3,2), (5,3), (19,1), (59,1), (1261133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1124 : Check 1124 [(2,4), (3,1), (5,1), (11,1), (17,1), (181,1), (349,1), (563,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1125 : Check 1125 [(7,2), (23,1), (41,1), (1123,1), (30869,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1126 : Check 1126 [(2,8), (3,1), (5,1), (29,1), (47,1), (281,1), (1093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1127 : Check 1127 [(3,2), (5,3), (193,1), (1129,1), (6581,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1128 : Check 1128 [(2,4), (5,1), (13,1), (113,1), (563,1), (24469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1129 : Check 1129 [(3,1), (5,1), (7,2), (13,1), (23,1), (29,1), (254929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1130 : Check 1130 [(2,8), (3,1), (17,1), (41,1), (47,1), (229,1), (283,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1131 : Check 1131 [(5,1), (11,1), (17,1), (101,1), (103,1), (149,1), (1129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1132 : Check 1132 [(2,4), (3,4), (5,1), (7,1), (113,1), (457,1), (701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1133 : Check 1133 [(3,1), (5,1), (13,1), (29,1), (109,1), (227,1), (11777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1134 : Check 1134 [(2,9), (5,1), (13,1), (71,1), (283,1), (2473,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1135 : Check 1135 [(3,1), (11,1), (37,2), (103,1), (379,1), (941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1136 : Check 1136 [(2,4), (3,4), (5,3), (7,1), (29,1), (89,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1137 : Check 1137 [(5,1), (17,1), (61,1), (67,1), (227,1), (21193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1138 : Check 1138 [(2,9), (3,1), (5,1), (19,1), (71,1), (161881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1139 : Check 1139 [(3,1), (5,2), (7,1), (163,1), (379,1), (51893,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1140 : Check 1140 [(2,4), (569,1), (571,1), (324901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1141 : Check 1141 [(3,2), (5,1), (13,1), (17,1), (67,1), (127,1), (20029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1142 : Check 1142 [(2,8), (3,1), (5,1), (11,1), (13,1), (19,1), (163021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1143 : Check 1143 [(5,1), (7,1), (163,1), (229,1), (353,1), (3701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1144 : Check 1144 [(2,4), (3,1), (5,1), (191,1), (571,1), (65437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1145 : Check 1145 [(3,2), (31,1), (37,1), (127,1), (1311029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1146 : Check 1146 [(2,8), (5,1), (7,1), (11,1), (13,1), (41,1), (32833,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1147 : Check 1147 [(3,1), (5,1), (13,1), (17,1), (229,1), (383,1), (5953,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1148 : Check 1148 [(2,4), (3,1), (5,2), (17,1), (23,1), (191,1), (19381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1149 : Check 1149 [(5,1), (31,1), (37,1), (73,1), (1151,1), (3617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1150 : Check 1150 [(2,12), (3,2), (7,1), (41,1), (165313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1151 : Check 1151 [(3,1), (5,1), (383,1), (1153,1), (264961,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1152 : Check 1152 [(2,4), (5,2), (23,1), (577,1), (331777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1153 : Check 1153 [(3,1), (5,1), (7,1), (11,1), (457,1), (1151,1), (2909,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1154 : Check 1154 [(2,12), (3,2), (5,1), (13,2), (17,2), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1155 : Check 1155 [(13,1), (29,1), (89,1), (157,1), (293,1), (1153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1156 : Check 1156 [(2,4), (3,1), (5,1), (109,1), (193,1), (577,1), (613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1157 : Check 1157 [(3,1), (5,1), (7,1), (11,1), (19,1), (61,1), (1338653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1158 : Check 1158 [(2,8), (5,1), (17,2), (29,1), (167621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1159 : Check 1159 [(3,3), (5,1), (13,1), (37,1), (43,1), (53,1), (89,1), (137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1160 : Check 1160 [(2,4), (3,1), (7,1), (13,1), (83,1), (113,1), (193,1), (229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1161 : Check 1161 [(5,2), (19,1), (61,1), (1163,1), (53917,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1162 : Check 1162 [(2,8), (3,1), (5,1), (29,1), (97,1), (168781,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1163 : Check 1163 [(3,3), (5,1), (43,1), (233,1), (401,1), (3373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1164 : Check 1164 [(2,4), (5,2), (7,1), (11,1), (17,1), (53,1), (83,1), (797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1165 : Check 1165 [(3,1), (17,1), (29,1), (389,1), (1163,1), (2753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1166 : Check 1166 [(2,9), (3,1), (5,1), (41,1), (73,1), (97,1), (829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1167 : Check 1167 [(5,1), (7,1), (13,1), (167,1), (233,1), (104761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1168 : Check 1168 [(2,4), (3,2), (5,1), (11,1), (13,1), (53,1), (341057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1169 : Check 1169 [(3,1), (5,1), (389,1), (1171,1), (273313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1170 : Check 1170 [(2,9), (73,1), (137,1), (293,1), (1249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1171 : Check 1171 [(3,1), (5,1), (7,1), (17,1), (23,1), (41,1), (167,1), (6689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1172 : Check 1172 [(2,4), (3,2), (5,1), (13,1), (37,1), (587,1), (9281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1173 : Check 1173 [(5,2), (13,1), (47,1), (53,1), (1171,1), (1997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1174 : Check 1174 [(2,8), (3,1), (5,1), (7,2), (293,1), (34457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1175 : Check 1175 [(3,1), (11,1), (17,1), (23,1), (107,1), (1380629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1176 : Check 1176 [(2,4), (5,1), (19,1), (31,1), (587,1), (69149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1177 : Check 1177 [(3,2), (5,2), (47,1), (131,1), (1385333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1178 : Check 1178 [(2,8), (3,1), (5,1), (7,2), (59,1), (89,1), (1949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1179 : Check 1179 [(5,1), (11,1), (107,1), (317,1), (877,1), (1181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1180 : Check 1180 [(2,4), (3,1), (13,1), (19,1), (31,1), (197,1), (26777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1181 : Check 1181 [(3,2), (5,1), (7,1), (13,2), (17,1), (61,1), (131,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1182 : Check 1182 [(2,10), (5,1), (17,1), (37,1), (59,1), (10273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1183 : Check 1183 [(3,1), (5,1), (79,1), (1181,1), (1399493,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1184 : Check 1184 [(2,4), (3,1), (5,1), (29,1), (197,1), (593,1), (2417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1185 : Check 1185 [(7,1), (13,2), (1187,1), (1404229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1186 : Check 1186 [(2,10), (3,3), (5,2), (11,1), (13,1), (37,1), (541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1187 : Check 1187 [(3,1), (5,1), (29,1), (41,1), (73,1), (79,1), (19301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1188 : Check 1188 [(2,4), (5,1), (7,1), (17,1), (593,1), (352837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1189 : Check 1189 [(3,1), (5,2), (193,1), (293,1), (397,1), (1187,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1190 : Check 1190 [(2,8), (3,3), (11,1), (149,1), (177013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1191 : Check 1191 [(5,1), (29,1), (41,1), (1193,1), (283697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1192 : Check 1192 [(2,4), (3,1), (5,1), (7,1), (17,1), (101,1), (199,1), (3517,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1193 : Check 1193 [(3,1), (5,1), (13,1), (239,1), (397,1), (109481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1194 : Check 1194 [(2,8), (5,1), (13,1), (23,1), (29,1), (149,1), (1229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1195 : Check 1195 [(3,2), (7,1), (19,1), (1193,1), (1428029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1196 : Check 1196 [(2,4), (3,1), (5,1), (37,1), (199,1), (599,1), (1933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1197 : Check 1197 [(5,1), (11,1), (109,1), (239,1), (1432813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1198 : Check 1198 [(2,9), (3,1), (5,2), (13,1), (17,1), (23,1), (61,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1199 : Check 1199 [(3,2), (5,1), (7,1), (13,1), (17,1), (19,1), (1201,1), (1301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1200 : Check 1200 [(2,4), (157,1), (599,1), (601,1), (2293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1201 : Check 1201 [(3,1), (5,1), (11,1), (109,1), (401,1), (288481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1202 : Check 1202 [(2,9), (3,1), (5,2), (7,1), (43,1), (313,1), (577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1203 : Check 1203 [(5,1), (241,1), (1201,1), (1447213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1204 : Check 1204 [(2,4), (3,2), (5,1), (67,1), (601,1), (72481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1205 : Check 1205 [(3,1), (17,1), (71,1), (401,1), (421,1), (3449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1206 : Check 1206 [(2,8), (5,1), (7,1), (13,1), (43,1), (151,1), (2797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1207 : Check 1207 [(3,1), (5,1), (13,1), (31,1), (41,1), (241,1), (35533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1208 : Check 1208 [(2,4), (3,2), (5,1), (11,2), (67,1), (97,1), (3761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1209 : Check 1209 [(5,1), (7,1), (17,1), (37,1), (71,1), (173,1), (7901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1210 : Check 1210 [(2,8), (3,1), (101,1), (151,1), (197,1), (929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1211 : Check 1211 [(3,1), (5,2), (13,1), (31,1), (1213,1), (58661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1212 : Check 1212 [(2,4), (5,1), (11,2), (13,2), (41,1), (53,1), (607,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1213 : Check 1213 [(3,5), (5,1), (7,1), (29,1), (113,1), (173,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1214 : Check 1214 [(2,11), (3,1), (5,2), (19,1), (101,1), (7369,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1215 : Check 1215 [(17,1), (1213,1), (1217,1), (86837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1216 : Check 1216 [(2,4), (3,1), (5,1), (7,1), (17,1), (29,1), (607,1), (4349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1217 : Check 1217 [(3,5), (5,1), (23,1), (53,1), (97,1), (15269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1218 : Check 1218 [(2,11), (5,1), (19,1), (61,1), (185441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1219 : Check 1219 [(3,1), (5,1), (11,1), (13,1), (37,1), (1217,1), (22861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1220 : Check 1220 [(2,4), (3,1), (7,1), (13,1), (29,1), (47,1), (233,1), (1597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1221 : Check 1221 [(5,1), (23,1), (53,1), (1223,1), (298169,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1222 : Check 1222 [(2,8), (3,2), (5,1), (17,1), (61,1), (73,1), (2557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1223 : Check 1223 [(3,1), (5,2), (7,2), (11,1), (29,1), (37,1), (51577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1224 : Check 1224 [(2,4), (5,1), (13,1), (47,1), (173,1), (433,1), (613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1225 : Check 1225 [(3,1), (13,1), (89,1), (409,1), (1223,1), (1297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1226 : Check 1226 [(2,8), (3,2), (5,1), (17,1), (53,1), (307,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1227 : Check 1227 [(5,2), (7,2), (797,1), (1229,1), (1889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1228 : Check 1228 [(2,4), (3,1), (5,1), (41,1), (277,1), (613,1), (1361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1229 : Check 1229 [(3,1), (5,1), (181,1), (409,1), (1231,1), (1669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1230 : Check 1230 [(2,9), (7,1), (11,1), (281,1), (307,1), (673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1231 : Check 1231 [(3,2), (5,1), (137,1), (1229,1), (303073,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1232 : Check 1232 [(2,4), (3,1), (5,1), (13,1), (17,2), (41,1), (101,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1233 : Check 1233 [(5,1), (13,1), (17,1), (19,1), (37,1), (1231,1), (2417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1234 : Check 1234 [(2,9), (3,1), (5,1), (7,1), (11,1), (103,1), (38069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1235 : Check 1235 [(3,2), (137,1), (1237,1), (1525229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1236 : Check 1236 [(2,4), (5,2), (617,1), (619,1), (15277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1237 : Check 1237 [(3,1), (5,1), (7,1), (13,1), (19,1), (59,1), (1530173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1238 : Check 1238 [(2,8), (3,1), (5,1), (13,1), (31,1), (103,1), (14737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1239 : Check 1239 [(5,3), (17,1), (73,1), (1237,1), (12281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1240 : Check 1240 [(2,4), (3,3), (23,1), (269,1), (619,1), (1429,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1241 : Check 1241 [(3,1), (5,1), (7,1), (11,1), (59,1), (113,1), (308017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1242 : Check 1242 [(2,8), (5,1), (29,1), (31,1), (61,1), (109,1), (311,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1243 : Check 1243 [(3,1), (5,1), (17,1), (73,1), (83,1), (401,1), (3853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1244 : Check 1244 [(2,4), (3,3), (5,1), (7,1), (23,1), (89,1), (77377,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1245 : Check 1245 [(11,1), (13,1), (29,1), (43,1), (113,1), (119233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1246 : Check 1246 [(2,10), (3,1), (5,1), (13,1), (37,1), (311,1), (1049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1247 : Check 1247 [(3,1), (5,1), (83,1), (1249,1), (1555013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1248 : Check 1248 [(2,4), (5,4), (7,1), (41,1), (89,1), (9497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1249 : Check 1249 [(3,2), (5,1), (17,1), (29,1), (43,1), (139,1), (18353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1250 : Check 1250 [(2,10), (3,1), (13,1), (17,1), (313,1), (11489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1251 : Check 1251 [(5,1), (7,1), (13,1), (179,1), (1249,1), (24077,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1252 : Check 1252 [(2,4), (3,1), (5,4), (11,1), (19,1), (29,1), (13513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1253 : Check 1253 [(3,2), (5,1), (41,1), (139,1), (149,1), (251,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1254 : Check 1254 [(2,8), (5,1), (157,1), (313,1), (39313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1255 : Check 1255 [(3,1), (7,1), (179,1), (419,1), (1575029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1256 : Check 1256 [(2,4), (3,1), (5,1), (11,1), (17,1), (19,1), (37,1), (78877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1257 : Check 1257 [(5,1), (251,1), (1259,1), (1580053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1258 : Check 1258 [(2,8), (3,2), (5,1), (7,1), (13,1), (157,1), (15217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1259 : Check 1259 [(3,1), (5,1), (13,1), (61,1), (97,1), (419,1), (5197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1260 : Check 1260 [(2,4), (17,1), (37,1), (73,1), (631,1), (5437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1261 : Check 1261 [(3,1), (5,3), (421,1), (1259,1), (12721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1262 : Check 1262 [(2,9), (3,2), (5,1), (7,1), (79,1), (199081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1263 : Check 1263 [(5,1), (11,1), (13,1), (23,1), (97,1), (1595173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1264 : Check 1264 [(2,4), (3,1), (5,2), (13,1), (211,1), (631,1), (1229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1265 : Check 1265 [(3,1), (7,1), (53,1), (109,1), (181,1), (277,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1266 : Check 1266 [(2,9), (5,1), (17,1), (79,1), (317,1), (2357,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1267 : Check 1267 [(3,3), (5,1), (11,1), (17,1), (23,1), (47,1), (89,1), (1061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1268 : Check 1268 [(2,4), (3,1), (5,1), (127,1), (211,1), (401957,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1269 : Check 1269 [(5,1), (7,1), (31,1), (41,1), (181,1), (322073,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1270 : Check 1270 [(2,8), (3,1), (37,1), (53,1), (317,1), (5449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1271 : Check 1271 [(3,3), (5,1), (13,1), (19,1), (29,1), (47,1), (67,1), (857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1272 : Check 1272 [(2,4), (5,1), (7,2), (13,1), (127,1), (404497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1273 : Check 1273 [(3,1), (5,2), (17,1), (31,1), (41,1), (113,1), (14341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1274 : Check 1274 [(2,8), (3,1), (5,1), (11,1), (29,1), (53,1), (40577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1275 : Check 1275 [(19,1), (67,1), (1277,1), (1625629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1276 : Check 1276 [(2,4), (3,2), (5,1), (7,2), (13,1), (71,1), (81409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1277 : Check 1277 [(3,1), (5,2), (13,1), (17,1), (1279,1), (125441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1278 : Check 1278 [(2,13), (5,1), (11,1), (29,1), (204161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1279 : Check 1279 [(3,1), (5,1), (7,1), (53,1), (61,1), (1277,1), (6173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1280 : Check 1280 [(2,4), (3,2), (71,1), (149,1), (641,1), (2749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1281 : Check 1281 [(5,1), (29,1), (1279,1), (1283,1), (11317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1282 : Check 1282 [(2,13), (3,1), (5,1), (107,1), (205441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1283 : Check 1283 [(3,1), (5,1), (7,1), (17,1), (37,1), (61,1), (257,1), (2617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1284 : Check 1284 [(2,4), (5,1), (13,1), (17,1), (373,1), (641,1), (643,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1285 : Check 1285 [(3,2), (11,1), (13,1), (1283,1), (1651229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1286 : Check 1286 [(2,8), (3,1), (5,2), (7,1), (23,1), (107,1), (8269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1287 : Check 1287 [(5,1), (257,1), (461,1), (1289,1), (3593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1288 : Check 1288 [(2,4), (3,1), (5,1), (43,1), (643,1), (414737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1289 : Check 1289 [(3,2), (5,2), (11,1), (13,1), (41,1), (1291,1), (1621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1290 : Check 1290 [(2,8), (7,1), (13,1), (17,1), (19,1), (23,1), (16001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1291 : Check 1291 [(3,1), (5,1), (431,1), (1289,1), (333337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1292 : Check 1292 [(2,4), (3,1), (5,1), (43,1), (647,1), (417317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1293 : Check 1293 [(5,1), (7,1), (37,1), (101,1), (1291,1), (16553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1294 : Check 1294 [(2,9), (3,4), (5,1), (17,1), (19,1), (41,1), (1021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1295 : Check 1295 [(3,1), (73,1), (431,1), (1297,1), (22973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1296 : Check 1296 [(2,4), (5,1), (11,1), (59,1), (137,1), (613,1), (647,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1297 : Check 1297 [(3,1), (5,1), (7,1), (13,1), (37,1), (433,1), (129401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1298 : Check 1298 [(2,9), (3,4), (5,2), (13,1), (210601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1299 : Check 1299 [(5,1), (281,1), (1201,1), (1297,1), (1301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1300 : Check 1300 [(2,4), (3,1), (7,1), (11,1), (17,1), (29,1), (31,1), (59,1), (857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1301 : Check 1301 [(3,1), (5,1), (17,1), (433,1), (1303,1), (19913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1302 : Check 1302 [(2,8), (5,2), (13,1), (163,1), (313,1), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1303 : Check 1303 [(3,2), (5,1), (13,1), (29,1), (61,1), (1301,1), (2141,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1304 : Check 1304 [(2,4), (3,1), (5,1), (7,1), (31,1), (653,1), (85021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1305 : Check 1305 [(97,2), (181,1), (1303,1), (1307,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1306 : Check 1306 [(2,8), (3,1), (5,1), (109,1), (163,1), (42641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1307 : Check 1307 [(3,2), (5,1), (7,1), (11,1), (17,1), (29,1), (37,1), (137,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1308 : Check 1308 [(2,4), (5,1), (131,1), (653,1), (427717,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1309 : Check 1309 [(3,1), (5,1), (19,1), (23,1), (1307,1), (342697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1310 : Check 1310 [(2,10), (3,1), (13,1), (29,1), (41,1), (109,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1311 : Check 1311 [(5,2), (7,1), (11,1), (13,1), (17,1), (101,1), (68749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1312 : Check 1312 [(2,4), (3,2), (5,1), (73,1), (131,1), (157,1), (2741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1313 : Check 1313 [(3,1), (5,1), (19,1), (23,1), (263,1), (1723973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1314 : Check 1314 [(2,10), (5,2), (7,1), (41,1), (47,1), (89,1), (97,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1315 : Check 1315 [(3,1), (13,1), (101,1), (439,1), (1729229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1316 : Check 1316 [(2,4), (3,2), (5,1), (13,1), (73,1), (659,1), (6661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1317 : Check 1317 [(5,1), (17,1), (257,1), (263,1), (397,1), (1319,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1318 : Check 1318 [(2,8), (3,1), (5,1), (7,1), (11,1), (17,1), (47,1), (53,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1319 : Check 1319 [(3,1), (5,1), (349,1), (439,1), (997,1), (1321,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1320 : Check 1320 [(2,4), (37,1), (61,1), (193,1), (659,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1321 : Check 1321 [(3,3), (5,1), (7,2), (421,1), (829,1), (1319,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1322 : Check 1322 [(2,8), (3,1), (5,1), (11,1), (331,1), (218461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1323 : Check 1323 [(5,2), (13,2), (53,1), (1321,1), (10357,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1324 : Check 1324 [(2,4), (3,1), (5,1), (13,1), (17,1), (661,1), (87649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1325 : Check 1325 [(3,3), (7,2), (1327,1), (1755629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1326 : Check 1326 [(2,9), (5,1), (83,1), (113,1), (331,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1327 : Check 1327 [(3,1), (5,2), (53,1), (373,1), (443,1), (4721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1328 : Check 1328 [(2,4), (3,1), (5,1), (7,1), (13,1), (17,1), (19,1), (353,1), (1249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1329 : Check 1329 [(5,1), (11,3), (13,1), (29,1), (937,1), (1327,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1330 : Check 1330 [(2,9), (3,2), (37,1), (41,1), (83,1), (5393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1331 : Check 1331 [(3,1), (5,1), (31,1), (43,1), (443,1), (354313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1332 : Check 1332 [(2,4), (5,1), (7,1), (19,1), (23,1), (29,1), (53,1), (8369,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1333 : Check 1333 [(3,1), (5,1), (11,3), (73,1), (89,1), (101,1), (241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1334 : Check 1334 [(2,8), (3,2), (5,1), (17,1), (37,1), (167,1), (2617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1335 : Check 1335 [(7,1), (17,1), (31,1), (41,1), (43,1), (191,1), (2557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1336 : Check 1336 [(2,4), (3,1), (5,2), (13,1), (23,1), (29,1), (223,1), (1373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1337 : Check 1337 [(3,1), (5,1), (13,1), (89,1), (103,1), (1787573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1338 : Check 1338 [(2,8), (5,1), (67,1), (167,1), (223781,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1339 : Check 1339 [(3,2), (5,2), (7,1), (29,1), (149,1), (191,1), (2473,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1340 : Check 1340 [(2,4), (3,1), (11,1), (61,1), (223,1), (593,1), (757,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1341 : Check 1341 [(5,1), (13,1), (17,1), (79,1), (103,1), (359657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1342 : Check 1342 [(2,11), (3,1), (5,1), (7,1), (13,1), (67,1), (17317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1343 : Check 1343 [(3,2), (5,1), (149,1), (233,1), (269,1), (7741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1344 : Check 1344 [(2,4), (5,1), (11,1), (37,1), (61,1), (673,1), (2441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1345 : Check 1345 [(3,1), (17,1), (79,1), (449,1), (1809029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1346 : Check 1346 [(2,11), (3,1), (5,1), (7,1), (337,1), (45293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1347 : Check 1347 [(5,1), (19,1), (71,1), (269,1), (1814413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1348 : Check 1348 [(2,4), (3,3), (5,2), (673,1), (454277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1349 : Check 1349 [(3,1), (5,1), (7,1), (13,1), (193,1), (449,1), (27997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1350 : Check 1350 [(2,8), (13,2), (337,1), (409,1), (557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1351 : Check 1351 [(3,1), (5,1), (11,1), (17,1), (19,1), (41,1), (71,1), (109,1), (197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1352 : Check 1352 [(2,4), (3,3), (5,2), (17,1), (677,1), (26881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1353 : Check 1353 [(5,1), (7,1), (193,1), (271,1), (1830613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1354 : Check 1354 [(2,8), (3,1), (5,1), (13,2), (113,1), (45833,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1355 : Check 1355 [(3,1), (11,1), (13,1), (23,1), (41,1), (59,1), (141233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1356 : Check 1356 [(2,4), (5,1), (7,1), (89,1), (97,1), (677,1), (1033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1357 : Check 1357 [(3,2), (5,1), (37,1), (151,1), (157,1), (271,1), (317,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1358 : Check 1358 [(2,9), (3,1), (5,1), (17,1), (29,1), (113,1), (7949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1359 : Check 1359 [(5,1), (23,1), (59,1), (229,1), (1361,1), (1613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1360 : Check 1360 [(2,4), (3,1), (7,1), (97,1), (227,1), (462401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1361 : Check 1361 [(3,2), (5,2), (29,1), (47,1), (151,1), (74093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1362 : Check 1362 [(2,9), (5,1), (11,1), (13,1), (17,1), (31,1), (17837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1363 : Check 1363 [(3,1), (5,1), (7,1), (13,1), (1361,1), (1857773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1364 : Check 1364 [(2,4), (3,1), (5,3), (61,2), (227,1), (683,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1365 : Check 1365 [(29,1), (47,1), (1367,1), (1863229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1366 : Check 1366 [(2,8), (3,2), (5,1), (11,1), (19,1), (31,1), (46649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1367 : Check 1367 [(3,1), (5,1), (7,1), (13,1), (37,2), (1868693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1368 : Check 1368 [(2,4), (5,1), (13,1), (17,1), (29,1), (73,1), (137,1), (683,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1369 : Check 1369 [(3,1), (5,1), (17,2), (457,1), (1297,1), (1367,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1370 : Check 1370 [(2,8), (3,2), (7,3), (19,1), (234613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1371 : Check 1371 [(5,1), (37,2), (41,1), (53,1), (173,1), (1373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1372 : Check 1372 [(2,4), (3,1), (5,1), (137,1), (229,1), (470597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1373 : Check 1373 [(3,1), (5,3), (11,1), (457,1), (1217,1), (1549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1374 : Check 1374 [(2,10), (5,1), (7,3), (43,1), (109,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1375 : Check 1375 [(3,4), (13,1), (17,1), (1373,1), (145433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1376 : Check 1376 [(2,4), (3,1), (5,1), (13,1), (41,1), (53,1), (229,1), (2309,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1377 : Check 1377 [(5,3), (7,1), (11,1), (197,1), (1896133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1378 : Check 1378 [(2,10), (3,1), (5,1), (23,1), (43,1), (237361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1379 : Check 1379 [(3,4), (5,1), (17,1), (1381,1), (380329,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1380 : Check 1380 [(2,4), (13,1), (53,1), (691,1), (476101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1381 : Check 1381 [(3,1), (5,1), (7,1), (13,2), (37,1), (61,1), (197,1), (461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1382 : Check 1382 [(2,8), (3,1), (5,1), (23,1), (173,1), (193,1), (1237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1383 : Check 1383 [(5,1), (277,1), (1381,1), (1912693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1384 : Check 1384 [(2,4), (3,2), (5,1), (7,1), (11,1), (691,1), (95773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1385 : Check 1385 [(3,1), (17,1), (19,1), (53,1), (73,1), (461,1), (2129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1386 : Check 1386 [(2,8), (5,3), (17,1), (113,1), (173,1), (347,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1387 : Check 1387 [(3,1), (5,1), (29,1), (277,1), (463,1), (66337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1388 : Check 1388 [(2,4), (3,2), (5,1), (7,1), (11,1), (13,1), (139,1), (37049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1389 : Check 1389 [(5,2), (13,1), (19,1), (73,1), (107,1), (229,1), (337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1390 : Check 1390 [(2,9), (3,1), (29,1), (347,1), (241513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1391 : Check 1391 [(3,1), (5,1), (7,1), (199,1), (463,1), (386977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1392 : Check 1392 [(2,4), (5,1), (17,1), (41,1), (139,1), (484417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1393 : Check 1393 [(3,2), (5,1), (13,1), (31,1), (107,1), (1940453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1394 : Check 1394 [(2,9), (3,1), (5,1), (13,1), (29,1), (37,1), (101,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1395 : Check 1395 [(7,1), (11,1), (127,1), (199,1), (1946029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1396 : Check 1396 [(2,4), (3,1), (5,1), (17,1), (41,1), (233,1), (97441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1397 : Check 1397 [(3,2), (5,1), (29,1), (31,1), (173,1), (389,1), (1399,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1398 : Check 1398 [(2,8), (5,2), (7,1), (349,1), (244301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1399 : Check 1399 [(3,1), (5,1), (11,1), (127,1), (467,1), (391441,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1400 : Check 1400 [(2,4), (3,1), (233,1), (701,1), (490001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1401 : Check 1401 [(5,1), (13,1), (23,1), (61,1), (1399,1), (30197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1402 : Check 1402 [(2,8), (3,3), (5,2), (7,1), (13,1), (17,1), (97,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1403 : Check 1403 [(3,1), (5,1), (17,1), (89,1), (281,1), (467,1), (1301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1404 : Check 1404 [(2,4), (5,1), (19,1), (37,1), (701,1), (98561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1405 : Check 1405 [(3,1), (7,1), (23,1), (61,1), (67,1), (1974029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1406 : Check 1406 [(2,12), (3,3), (5,1), (11,1), (13,1), (73,1), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1407 : Check 1407 [(5,1), (13,1), (197,1), (281,1), (773,1), (1409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1408 : Check 1408 [(2,4), (3,1), (5,1), (19,1), (37,1), (47,1), (495617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1409 : Check 1409 [(3,1), (5,1), (7,1), (17,1), (67,1), (83,1), (397057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1410 : Check 1410 [(2,12), (11,1), (181,1), (353,1), (1373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1411 : Check 1411 [(3,2), (5,2), (97,1), (157,1), (821,1), (1409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1412 : Check 1412 [(2,4), (3,1), (5,1), (7,1), (41,1), (47,1), (101,1), (12157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1413 : Check 1413 [(5,1), (17,1), (83,1), (283,1), (1996573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1414 : Check 1414 [(2,8), (3,1), (5,2), (13,1), (59,1), (353,1), (769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1415 : Check 1415 [(3,2), (13,1), (109,1), (157,1), (2002229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1416 : Check 1416 [(2,4), (5,1), (7,1), (29,1), (101,1), (709,1), (3457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1417 : Check 1417 [(3,1), (5,1), (11,1), (41,1), (43,1), (283,1), (48973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1418 : Check 1418 [(2,8), (3,1), (5,1), (37,1), (59,1), (71,1), (6793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1419 : Check 1419 [(5,1), (7,2), (13,1), (17,1), (29,1), (109,1), (23689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1420 : Check 1420 [(2,4), (3,2), (13,1), (17,1), (79,1), (709,1), (2281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1421 : Check 1421 [(3,1), (5,1), (11,1), (43,1), (1423,1), (403849,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1422 : Check 1422 [(2,9), (5,1), (71,1), (89,1), (252761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1423 : Check 1423 [(3,1), (5,2), (7,2), (19,1), (29,1), (2024933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1424 : Check 1424 [(2,4), (3,2), (5,1), (23,1), (31,1), (53,1), (79,1), (1913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1425 : Check 1425 [(61,1), (1423,1), (1427,1), (33289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1426 : Check 1426 [(2,9), (3,1), (5,1), (7,1), (17,1), (29,1), (89,1), (1753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1427 : Check 1427 [(3,1), (5,2), (13,1), (19,1), (1429,1), (156641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1428 : Check 1428 [(2,4), (5,1), (11,1), (13,1), (23,1), (31,1), (509797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1429 : Check 1429 [(3,3), (5,1), (53,1), (149,1), (1427,1), (2741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1430 : Check 1430 [(2,8), (3,1), (7,1), (17,1), (179,1), (255613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1431 : Check 1431 [(5,1), (37,1), (1429,1), (1433,1), (11069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1432 : Check 1432 [(2,4), (3,1), (5,1), (11,1), (13,1), (239,1), (512657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1433 : Check 1433 [(3,3), (5,1), (7,1), (13,1), (41,1), (53,1), (137,1), (1153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1434 : Check 1434 [(2,8), (5,1), (101,1), (179,1), (359,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1435 : Check 1435 [(3,1), (479,1), (557,1), (1433,1), (3697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1436 : Check 1436 [(2,4), (3,1), (5,2), (17,1), (239,1), (719,1), (1213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1437 : Check 1437 [(5,1), (7,1), (17,1), (41,1), (1439,1), (121469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1438 : Check 1438 [(2,10), (3,2), (5,1), (53,1), (359,1), (4877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1439 : Check 1439 [(3,1), (5,2), (11,1), (113,1), (131,1), (479,1), (733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1440 : Check 1440 [(2,4), (7,1), (13,1), (103,1), (719,1), (39877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1441 : Check 1441 [(3,1), (5,1), (13,1), (37,1), (73,1), (1439,1), (5689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1442 : Check 1442 [(2,10), (3,2), (5,1), (19,2), (61,1), (4261,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1443 : Check 1443 [(5,1), (11,1), (17,2), (131,1), (2082253,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1444 : Check 1444 [(2,4), (3,1), (5,1), (7,1), (103,1), (137,1), (241,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1445 : Check 1445 [(3,1), (13,1), (29,1), (37,1), (89,1), (809,1), (1447,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1446 : Check 1446 [(2,8), (5,1), (13,1), (19,2), (181,1), (4021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1447 : Check 1447 [(3,2), (5,1), (7,1), (17,2), (23,1), (2093813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1448 : Check 1448 [(2,4), (3,1), (5,2), (29,1), (241,1), (293,1), (1789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1449 : Check 1449 [(5,1), (1447,1), (1451,1), (419921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1450 : Check 1450 [(2,8), (3,1), (11,2), (181,1), (269,1), (977,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1451 : Check 1451 [(3,2), (5,1), (7,1), (23,1), (1453,1), (421081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1452 : Check 1452 [(2,4), (5,2), (29,1), (601,1), (727,1), (877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1453 : Check 1453 [(3,1), (5,1), (13,1), (17,1), (41,1), (97,1), (233,1), (1451,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1454 : Check 1454 [(2,9), (3,1), (5,1), (7,1), (11,2), (13,1), (17,1), (3109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1455 : Check 1455 [(29,1), (31,1), (37,1), (47,1), (1453,1), (1973,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1456 : Check 1456 [(2,4), (3,6), (5,1), (727,1), (105997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1457 : Check 1457 [(3,1), (5,1), (97,1), (1459,1), (2122853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1458 : Check 1458 [(2,9), (5,1), (7,1), (13,1), (41,1), (73,1), (6481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1459 : Check 1459 [(3,1), (5,1), (13,1), (31,1), (47,1), (487,1), (32749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1460 : Check 1460 [(2,4), (3,6), (17,1), (43,1), (109,1), (4889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1461 : Check 1461 [(5,2), (7,1), (11,1), (19,1), (1459,1), (85381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1462 : Check 1462 [(2,8), (3,1), (5,1), (61,1), (73,1), (397,1), (673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1463 : Check 1463 [(3,1), (5,1), (293,1), (487,1), (617,1), (3469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1464 : Check 1464 [(2,4), (5,2), (17,1), (43,1), (733,1), (21433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1465 : Check 1465 [(3,2), (7,1), (11,1), (19,1), (163,1), (1129,1), (1901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1466 : Check 1466 [(2,8), (3,1), (5,1), (13,1), (61,1), (367,1), (4133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1467 : Check 1467 [(5,1), (13,1), (113,1), (293,1), (2152093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1468 : Check 1468 [(2,4), (3,1), (5,1), (7,2), (37,1), (733,1), (14561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1469 : Check 1469 [(3,2), (5,1), (157,1), (163,1), (1471,1), (2749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1470 : Check 1470 [(2,11), (17,1), (23,1), (367,1), (15889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1471 : Check 1471 [(3,1), (5,1), (13,1), (17,1), (113,1), (491,1), (25457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1472 : Check 1472 [(2,4), (3,1), (5,1), (7,2), (11,1), (13,1), (67,1), (41669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1473 : Check 1473 [(5,2), (59,1), (349,1), (1471,1), (6217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1474 : Check 1474 [(2,11), (3,2), (5,1), (23,1), (29,1), (41,1), (1873,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1475 : Check 1475 [(3,1), (7,1), (211,1), (491,1), (2175629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1476 : Check 1476 [(2,4), (5,1), (11,1), (67,1), (739,1), (108929,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1477 : Check 1477 [(3,1), (5,2), (17,1), (29,1), (53,1), (59,1), (41161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1478 : Check 1478 [(2,8), (3,2), (5,1), (37,1), (41,1), (273061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1479 : Check 1479 [(5,1), (7,1), (13,1), (73,1), (211,1), (461,1), (1481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1480 : Check 1480 [(2,4), (3,1), (13,1), (19,1), (739,1), (547601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1481 : Check 1481 [(3,1), (5,1), (17,1), (29,1), (449,1), (977,1), (1483,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1482 : Check 1482 [(2,8), (5,1), (7,1), (37,1), (53,1), (293,1), (937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1483 : Check 1483 [(3,3), (5,1), (11,1), (109,1), (1481,1), (20177,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1484 : Check 1484 [(2,4), (3,1), (5,1), (13,1), (19,1), (29,1), (743,1), (3797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1485 : Check 1485 [(13,1), (1483,1), (1487,1), (169633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1486 : Check 1486 [(2,9), (3,1), (5,2), (7,1), (31,1), (53,1), (61,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1487 : Check 1487 [(3,3), (5,1), (11,1), (17,1), (1489,1), (130069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1488 : Check 1488 [(2,4), (5,1), (17,1), (149,1), (743,1), (32561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1489 : Check 1489 [(3,1), (5,3), (7,1), (71,1), (1487,1), (17737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1490 : Check 1490 [(2,9), (3,1), (31,1), (373,1), (277513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1491 : Check 1491 [(5,1), (53,1), (1489,1), (1493,1), (8389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1492 : Check 1492 [(2,4), (3,2), (5,1), (13,2), (37,1), (83,1), (89,1), (149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1493 : Check 1493 [(3,1), (5,1), (7,1), (13,1), (23,1), (71,1), (733,1), (3041,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1494 : Check 1494 [(2,8), (5,1), (11,1), (17,1), (41,1), (373,1), (1361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1495 : Check 1495 [(3,1), (101,1), (499,1), (1493,1), (22129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1496 : Check 1496 [(2,4), (3,2), (5,1), (7,1), (83,1), (107,1), (317,1), (353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1497 : Check 1497 [(5,1), (13,1), (23,1), (1499,1), (2241013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1498 : Check 1498 [(2,8), (3,1), (5,3), (11,1), (13,1), (17,1), (21577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1499 : Check 1499 [(3,1), (5,1), (19,1), (41,1), (79,1), (97,1), (113,1), (499,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1500 : Check 1500 [(2,4), (7,1), (107,1), (751,1), (562501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1501 : Check 1501 [(3,2), (5,1), (167,1), (1499,1), (450601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1502 : Check 1502 [(2,10), (3,1), (5,3), (47,1), (282001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1503 : Check 1503 [(5,1), (7,1), (19,1), (29,1), (43,1), (61,1), (79,1), (1277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1504 : Check 1504 [(2,4), (3,1), (5,1), (17,1), (251,1), (751,1), (6653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1505 : Check 1505 [(3,2), (11,1), (13,1), (17,1), (37,1), (137,1), (167,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1506 : Check 1506 [(2,10), (5,1), (13,1), (29,1), (47,1), (56701,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1507 : Check 1507 [(3,1), (5,1), (7,1), (43,1), (503,1), (2271053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1508 : Check 1508 [(2,4), (3,1), (5,1), (97,1), (151,1), (251,1), (5861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1509 : Check 1509 [(5,1), (11,1), (137,1), (269,1), (1511,1), (1693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1510 : Check 1510 [(2,8), (3,3), (7,1), (13,1), (29,1), (257,1), (1109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1511 : Check 1511 [(3,1), (5,4), (13,1), (17,1), (89,1), (281,1), (503,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1512 : Check 1512 [(2,4), (5,1), (151,1), (521,1), (757,1), (1097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1513 : Check 1513 [(3,1), (5,1), (29,1), (101,1), (193,1), (409,1), (1511,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1514 : Check 1514 [(2,8), (3,3), (5,2), (7,1), (73,1), (157,1), (379,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1515 : Check 1515 [(17,1), (37,1), (41,1), (89,1), (313,1), (7333,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1516 : Check 1516 [(2,4), (3,1), (5,1), (11,1), (23,1), (757,1), (114913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1517 : Check 1517 [(3,1), (5,1), (7,2), (31,1), (101,1), (2301293,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1518 : Check 1518 [(2,9), (5,1), (13,1), (19,1), (379,1), (22157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1519 : Check 1519 [(3,2), (5,1), (13,2), (37,1), (41,1), (541,1), (853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1520 : Check 1520 [(2,4), (3,1), (11,1), (23,1), (761,1), (577601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1521 : Check 1521 [(5,1), (7,2), (17,2), (31,1), (1523,1), (1601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1522 : Check 1522 [(2,9), (3,1), (5,1), (17,1), (19,1), (127,1), (17033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1523 : Check 1523 [(3,2), (5,2), (13,2), (61,1), (2319533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1524 : Check 1524 [(2,4), (5,1), (7,1), (13,1), (109,1), (761,1), (8933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1525 : Check 1525 [(3,1), (509,1), (1523,1), (2325629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1526 : Check 1526 [(2,8), (3,1), (5,1), (127,1), (191,1), (58217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1527 : Check 1527 [(5,2), (11,1), (61,1), (139,1), (2331733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1528 : Check 1528 [(2,4), (3,2), (5,1), (7,1), (17,1), (109,1), (583697,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1529 : Check 1529 [(3,1), (5,1), (37,1), (509,1), (1531,1), (12637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1530 : Check 1530 [(2,8), (53,1), (191,1), (383,1), (5521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1531 : Check 1531 [(3,1), (5,1), (7,1), (11,1), (13,1), (73,1), (139,1), (36061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1532 : Check 1532 [(2,4), (3,2), (5,1), (13,1), (17,1), (29,1), (59,1), (20233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1533 : Check 1533 [(5,1), (307,1), (1531,1), (2350093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1534 : Check 1534 [(2,14), (3,1), (5,1), (89,1), (383,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1535 : Check 1535 [(3,1), (7,1), (29,1), (41,1), (53,1), (73,1), (101,1), (569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1536 : Check 1536 [(2,4), (5,2), (13,1), (59,1), (769,1), (23593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1537 : Check 1537 [(3,4), (5,1), (13,1), (19,1), (307,1), (181721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1538 : Check 1538 [(2,14), (3,1), (5,1), (7,1), (11,1), (17,1), (17393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1539 : Check 1539 [(5,2), (17,1), (23,1), (29,1), (53,1), (67,1), (5573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1540 : Check 1540 [(2,4), (3,1), (41,1), (257,1), (769,1), (14461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1541 : Check 1541 [(3,4), (5,1), (19,1), (1543,1), (474937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1542 : Check 1542 [(2,8), (5,1), (7,1), (11,1), (29,1), (37,1), (193,1), (277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1543 : Check 1543 [(3,1), (5,1), (23,1), (67,1), (103,1), (2380853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1544 : Check 1544 [(2,4), (3,1), (5,1), (13,1), (53,1), (173,1), (257,1), (773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1545 : Check 1545 [(7,1), (13,1), (17,1), (1117,1), (1543,1), (2137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1546 : Check 1546 [(2,8), (3,2), (5,1), (43,1), (193,1), (59753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1547 : Check 1547 [(3,1), (5,1), (61,1), (103,1), (1549,1), (39233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1548 : Check 1548 [(2,4), (5,2), (31,1), (197,1), (773,1), (3041,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1549 : Check 1549 [(3,1), (5,1), (7,1), (11,1), (13,1), (17,1), (47,1), (479881,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1550 : Check 1550 [(2,9), (3,2), (13,2), (43,1), (97,1), (1777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1551 : Check 1551 [(5,1), (149,1), (1549,1), (1553,1), (3229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1552 : Check 1552 [(2,4), (3,1), (5,2), (7,1), (31,1), (37,1), (73,2), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1553 : Check 1553 [(3,1), (5,1), (11,1), (47,1), (311,1), (601,1), (4013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1554 : Check 1554 [(2,9), (5,1), (97,1), (389,1), (60373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1555 : Check 1555 [(3,2), (17,1), (173,1), (1553,1), (142237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1556 : Check 1556 [(2,4), (3,1), (5,1), (7,1), (17,1), (19,1), (37,1), (41,1), (7121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1557 : Check 1557 [(5,1), (13,1), (311,1), (1559,1), (186481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1558 : Check 1558 [(2,8), (3,1), (5,1), (13,1), (389,1), (303421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1559 : Check 1559 [(3,2), (5,1), (7,1), (173,1), (223,1), (241,1), (2017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1560 : Check 1560 [(2,4), (11,1), (19,1), (41,1), (71,1), (608401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1561 : Check 1561 [(3,1), (5,2), (29,1), (521,1), (1559,1), (3361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1562 : Check 1562 [(2,8), (3,1), (5,1), (13,1), (17,1), (23,1), (304981,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1563 : Check 1563 [(5,1), (7,1), (13,1), (223,1), (313,1), (187921,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1564 : Check 1564 [(2,4), (3,3), (5,2), (11,1), (29,1), (61,1), (71,1), (401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1565 : Check 1565 [(3,1), (521,1), (1193,1), (1567,1), (2053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1566 : Check 1566 [(2,10), (5,1), (7,2), (17,1), (23,1), (37,1), (1657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1567 : Check 1567 [(3,1), (5,1), (313,1), (523,1), (1069,1), (2297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1568 : Check 1568 [(2,4), (3,3), (5,1), (29,1), (157,1), (614657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1569 : Check 1569 [(5,1), (109,1), (1567,1), (1571,1), (4517,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1570 : Check 1570 [(2,10), (3,1), (7,2), (13,1), (131,1), (137,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1571 : Check 1571 [(3,1), (5,1), (11,2), (13,1), (29,1), (523,1), (17021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1572 : Check 1572 [(2,4), (5,1), (17,1), (157,1), (787,1), (36341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1573 : Check 1573 [(3,2), (5,2), (7,1), (17,1), (1571,1), (145549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1574 : Check 1574 [(2,8), (3,1), (5,1), (131,1), (197,1), (241,1), (257,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1575 : Check 1575 [(11,2), (13,1), (19,1), (83,1), (193,1), (12853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1576 : Check 1576 [(2,4), (3,1), (5,1), (13,1), (41,1), (233,1), (263,1), (787,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1577 : Check 1577 [(3,2), (5,2), (7,1), (929,1), (1579,1), (2677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1578 : Check 1578 [(2,8), (5,1), (79,1), (149,1), (197,1), (2089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1579 : Check 1579 [(3,1), (5,1), (17,1), (19,1), (31,1), (37,1), (83,1), (13477,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1580 : Check 1580 [(2,4), (3,1), (7,1), (113,1), (263,1), (281,1), (2221,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1581 : Check 1581 [(5,1), (41,1), (89,1), (137,1), (1579,1), (1583,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1582 : Check 1582 [(2,9), (3,2), (5,1), (11,1), (79,1), (312841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1583 : Check 1583 [(3,1), (5,1), (13,1), (17,1), (31,1), (53,1), (317,1), (3637,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1584 : Check 1584 [(2,4), (5,1), (7,1), (13,1), (61,1), (113,1), (125453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1585 : Check 1585 [(3,1), (23,2), (1583,1), (2512229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1586 : Check 1586 [(2,9), (3,2), (5,2), (11,1), (397,1), (12577,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1587 : Check 1587 [(5,1), (7,1), (73,1), (227,1), (317,1), (34501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1588 : Check 1588 [(2,4), (3,1), (5,1), (13,1), (53,1), (61,1), (229,1), (2753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1589 : Check 1589 [(3,1), (5,2), (13,1), (17,1), (23,2), (37,1), (43,1), (457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1590 : Check 1590 [(2,8), (17,1), (29,1), (199,1), (397,1), (641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1591 : Check 1591 [(3,3), (5,1), (7,1), (59,1), (181,1), (227,1), (2797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1592 : Check 1592 [(2,4), (3,1), (5,1), (53,1), (109,1), (797,1), (5813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1593 : Check 1593 [(5,1), (11,1), (29,1), (37,1), (43,1), (2537653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1594 : Check 1594 [(2,8), (3,1), (5,1), (7,1), (19,1), (199,1), (63521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1595 : Check 1595 [(3,3), (59,1), (1597,1), (2544029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1596 : Check 1596 [(2,4), (5,1), (13,1), (17,1), (47,1), (97,1), (101,1), (797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1597 : Check 1597 [(3,1), (5,1), (11,1), (13,1), (29,1), (41,1), (53,1), (48121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1598 : Check 1598 [(2,11), (3,1), (5,2), (7,1), (19,1), (319201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1599 : Check 1599 [(5,1), (1597,1), (1601,1), (511361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1600 : Check 1600 [(2,4), (3,2), (17,1), (29,2), (47,1), (89,1), (761,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1601 : Check 1601 [(3,1), (5,1), (7,1), (13,1), (41,1), (229,1), (512641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1602 : Check 1602 [(2,11), (5,2), (13,1), (401,1), (24677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1603 : Check 1603 [(3,1), (5,1), (37,2), (107,1), (1601,1), (1877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1604 : Check 1604 [(2,4), (3,2), (5,1), (11,1), (73,1), (89,1), (197,1), (653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1605 : Check 1605 [(7,1), (97,1), (229,1), (1607,1), (26557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1606 : Check 1606 [(2,8), (3,1), (5,1), (17,1), (67,1), (401,1), (3793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1607 : Check 1607 [(3,1), (5,1), (17,1), (107,1), (1609,1), (151909,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1608 : Check 1608 [(2,4), (5,1), (7,1), (11,1), (23,1), (61,1), (73,1), (10597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1609 : Check 1609 [(3,2), (5,1), (13,1), (179,1), (1607,1), (39829,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1610 : Check 1610 [(2,8), (3,1), (13,1), (31,1), (67,1), (457,1), (709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1611 : Check 1611 [(5,2), (1609,1), (1613,1), (103813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1612 : Check 1612 [(2,4), (3,1), (5,1), (7,1), (23,1), (113,1), (269,1), (5749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1613 : Check 1613 [(3,2), (5,1), (17,1), (19,1), (179,1), (2601773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1614 : Check 1614 [(2,9), (5,4), (13,1), (31,1), (101,1), (521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1615 : Check 1615 [(3,1), (7,2), (11,1), (13,1), (313,1), (641,1), (1613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1616 : Check 1616 [(2,4), (3,1), (5,1), (37,1), (269,1), (809,1), (3529,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1617 : Check 1617 [(5,1), (17,1), (19,1), (41,1), (1619,1), (63773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1618 : Check 1618 [(2,9), (3,4), (5,1), (101,1), (229,1), (1429,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1619 : Check 1619 [(3,1), (5,1), (7,2), (11,1), (29,1), (1621,1), (18077,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1620 : Check 1620 [(2,4), (509,1), (809,1), (811,1), (1289,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1621 : Check 1621 [(3,1), (5,1), (541,1), (1619,1), (525529,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1622 : Check 1622 [(2,8), (3,4), (5,1), (7,1), (13,1), (29,1), (41,1), (617,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1623 : Check 1623 [(5,3), (13,1), (17,1), (89,1), (1621,1), (1741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1624 : Check 1624 [(2,4), (3,1), (5,1), (17,1), (271,1), (811,1), (7757,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1625 : Check 1625 [(3,1), (61,1), (73,1), (541,1), (593,1), (1627,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1626 : Check 1626 [(2,8), (5,1), (7,1), (11,1), (29,1), (37,1), (157,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1627 : Check 1627 [(3,2), (5,3), (13,1), (181,1), (2647133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1628 : Check 1628 [(2,4), (3,1), (5,1), (13,1), (163,1), (271,1), (50969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1629 : Check 1629 [(5,1), (7,1), (29,1), (233,1), (1627,1), (18301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1630 : Check 1630 [(2,10), (3,1), (11,1), (17,1), (37,1), (332113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1631 : Check 1631 [(3,2), (5,1), (23,1), (71,1), (181,1), (532033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1632 : Check 1632 [(2,4), (5,1), (19,1), (43,1), (163,1), (665857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1633 : Check 1633 [(3,1), (5,1), (7,1), (109,1), (233,1), (2666693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1634 : Check 1634 [(2,10), (3,1), (5,1), (17,1), (409,1), (66749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1635 : Check 1635 [(13,1), (23,1), (71,1), (1637,1), (205633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1636 : Check 1636 [(2,4), (3,2), (5,3), (7,1), (13,1), (19,1), (43,1), (53,1), (101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1637 : Check 1637 [(3,1), (5,1), (11,1), (109,1), (149,1), (2679773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1638 : Check 1638 [(2,8), (5,1), (41,1), (409,1), (335381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1639 : Check 1639 [(3,1), (5,2), (547,1), (1637,1), (107453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1640 : Check 1640 [(2,4), (3,2), (7,1), (13,1), (17,1), (37,1), (821,1), (1069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1641 : Check 1641 [(5,1), (11,1), (13,1), (17,1), (31,1), (53,1), (149,1), (2437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1642 : Check 1642 [(2,8), (3,1), (5,1), (41,1), (137,1), (337021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1643 : Check 1643 [(3,1), (5,1), (7,1), (47,1), (547,1), (2699453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1644 : Check 1644 [(2,4), (5,1), (337,1), (401,1), (821,1), (823,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1645 : Check 1645 [(3,3), (31,1), (53,1), (61,1), (2706029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1646 : Check 1646 [(2,9), (3,1), (5,1), (103,1), (137,1), (67733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1647 : Check 1647 [(5,1), (7,1), (17,1), (47,1), (97,1), (2712613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1648 : Check 1648 [(2,4), (3,1), (5,2), (11,1), (13,1), (29,1), (823,1), (1801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1649 : Check 1649 [(3,3), (5,1), (13,1), (61,1), (127,1), (543841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1650 : Check 1650 [(2,9), (7,1), (53,1), (59,1), (103,1), (6421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1651 : Check 1651 [(3,1), (5,1), (17,1), (19,1), (29,1), (97,1), (545161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1652 : Check 1652 [(2,4), (3,1), (5,2), (11,1), (827,1), (682277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1653 : Check 1653 [(5,1), (13,1), (37,1), (127,1), (331,1), (73849,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1654 : Check 1654 [(2,8), (3,2), (5,1), (7,1), (13,1), (23,1), (59,1), (5261,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1655 : Check 1655 [(3,1), (19,1), (29,1), (881,1), (1657,1), (3109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1656 : Check 1656 [(2,4), (5,1), (827,1), (829,1), (137117,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1657 : Check 1657 [(3,1), (5,1), (7,1), (17,1), (79,1), (331,1), (373,1), (433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1658 : Check 1658 [(2,8), (3,2), (5,1), (17,2), (23,1), (29,1), (41,1), (83,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1659 : Check 1659 [(5,1), (11,1), (151,1), (1657,1), (550457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1660 : Check 1660 [(2,4), (3,1), (73,1), (277,1), (829,1), (9437,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1661 : Check 1661 [(3,1), (5,2), (7,1), (13,2), (79,1), (653,1), (1663,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1662 : Check 1662 [(2,12), (5,1), (13,1), (83,1), (449,1), (769,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1663 : Check 1663 [(3,2), (5,1), (11,1), (37,1), (41,1), (151,1), (67453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1664 : Check 1664 [(2,4), (3,1), (5,2), (7,2), (17,1), (277,1), (27689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1665 : Check 1665 [(113,1), (1663,1), (1667,1), (24533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1666 : Check 1666 [(2,12), (3,1), (5,1), (13,1), (139,1), (69389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1667 : Check 1667 [(3,2), (5,1), (13,1), (37,1), (181,1), (1181,1), (1669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1668 : Check 1668 [(2,4), (5,1), (7,2), (17,1), (167,1), (349,1), (1993,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1669 : Check 1669 [(3,1), (5,1), (61,1), (557,1), (1667,1), (9133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1670 : Check 1670 [(2,8), (3,1), (11,1), (19,1), (89,1), (139,1), (3917,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1671 : Check 1671 [(5,1), (7,1), (157,1), (239,1), (1669,1), (3557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1672 : Check 1672 [(2,4), (3,3), (5,1), (31,1), (167,1), (701,1), (997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1673 : Check 1673 [(3,1), (5,2), (67,1), (557,1), (2798933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1674 : Check 1674 [(2,8), (5,1), (11,1), (13,1), (17,1), (19,1), (317,1), (419,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1675 : Check 1675 [(3,1), (7,1), (13,1), (17,1), (43,1), (239,1), (165037,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1676 : Check 1676 [(2,4), (3,3), (5,1), (31,1), (839,1), (140449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1677 : Check 1677 [(5,2), (23,1), (29,1), (37,1), (67,1), (73,1), (2621,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1678 : Check 1678 [(2,9), (3,1), (5,1), (7,1), (109,1), (419,1), (3229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1679 : Check 1679 [(3,1), (5,1), (13,1), (41,2), (43,1), (563809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1680 : Check 1680 [(2,4), (13,1), (29,2), (839,1), (54277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1681 : Check 1681 [(3,2), (5,1), (11,1), (17,1), (23,1), (73,1), (353,1), (1601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1682 : Check 1682 [(2,9), (3,1), (5,1), (7,1), (421,1), (353641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1683 : Check 1683 [(5,1), (41,2), (337,1), (577,1), (4909,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1684 : Check 1684 [(2,4), (3,1), (5,1), (29,2), (281,1), (141793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1685 : Check 1685 [(3,2), (7,1), (11,1), (17,1), (241,1), (773,1), (3673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1686 : Check 1686 [(2,8), (5,2), (61,1), (211,1), (233,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1687 : Check 1687 [(3,1), (5,1), (13,1), (29,1), (337,1), (563,1), (7549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1688 : Check 1688 [(2,4), (3,1), (5,1), (13,2), (281,1), (757,1), (941,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1689 : Check 1689 [(5,2), (7,1), (19,1), (53,1), (89,1), (241,1), (2153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1690 : Check 1690 [(2,8), (3,2), (37,1), (47,1), (211,1), (9649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1691 : Check 1691 [(3,1), (5,1), (17,1), (563,1), (1693,1), (33641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1692 : Check 1692 [(2,4), (5,1), (7,1), (11,2), (13,2), (17,1), (42101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1693 : Check 1693 [(3,1), (5,1), (13,1), (19,1), (89,1), (97,1), (113,1), (2273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1694 : Check 1694 [(2,10), (3,2), (5,1), (47,1), (53,1), (71741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1695 : Check 1695 [(1693,1), (1697,1), (2873029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1696 : Check 1696 [(2,4), (3,1), (5,1), (7,1), (11,2), (283,1), (143821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1697 : Check 1697 [(3,1), (5,1), (101,1), (113,1), (1699,1), (28513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1698 : Check 1698 [(2,10), (5,2), (17,1), (53,1), (73,1), (4937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1699 : Check 1699 [(3,5), (5,1), (7,1), (41,1), (1697,1), (14081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1700 : Check 1700 [(2,4), (3,1), (13,1), (23,1), (37,1), (149,1), (283,1), (373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1701 : Check 1701 [(5,1), (13,1), (109,1), (131,1), (1699,1), (5309,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1702 : Check 1702 [(2,8), (3,1), (5,2), (17,1), (71,1), (97,1), (3733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1703 : Check 1703 [(3,5), (5,1), (7,1), (11,1), (31,1), (53,1), (54721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1704 : Check 1704 [(2,4), (5,1), (23,1), (37,1), (41,1), (853,1), (3541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1705 : Check 1705 [(3,1), (13,1), (131,1), (569,1), (2907029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1706 : Check 1706 [(2,8), (3,1), (5,1), (7,1), (13,1), (29,1), (61,1), (71,1), (193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1707 : Check 1707 [(5,1), (11,1), (31,1), (137,1), (1709,1), (21269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1708 : Check 1708 [(2,4), (3,2), (5,1), (17,1), (19,1), (853,1), (42901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1709 : Check 1709 [(3,1), (5,1), (17,1), (29,1), (59,1), (569,1), (34361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1710 : Check 1710 [(2,9), (7,1), (61,1), (107,1), (365513,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1711 : Check 1711 [(3,1), (5,2), (571,1), (1709,1), (117101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1712 : Check 1712 [(2,4), (3,2), (5,1), (19,1), (89,1), (857,1), (8233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1713 : Check 1713 [(5,1), (7,3), (13,1), (29,1), (59,1), (225721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1714 : Check 1714 [(2,9), (3,1), (5,2), (11,1), (13,1), (37,1), (107,1), (397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1715 : Check 1715 [(3,1), (17,1), (101,1), (389,1), (571,1), (7561,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1716 : Check 1716 [(2,4), (5,1), (29,1), (857,1), (859,1), (5077,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1717 : Check 1717 [(3,2), (5,1), (7,3), (173,1), (191,1), (17041,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1718 : Check 1718 [(2,8), (3,1), (5,1), (11,1), (13,1), (43,1), (137,1), (2693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1719 : Check 1719 [(5,1), (13,3), (17,1), (101,1), (269,1), (1721,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1720 : Check 1720 [(2,4), (3,1), (7,1), (41,1), (859,1), (739601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1721 : Check 1721 [(3,2), (5,1), (191,1), (1723,1), (592369,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1722 : Check 1722 [(2,8), (5,1), (43,1), (431,1), (370661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1723 : Check 1723 [(3,1), (5,2), (23,1), (1721,1), (2968733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1724 : Check 1724 [(2,4), (3,1), (5,1), (7,1), (41,1), (863,1), (148609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1725 : Check 1725 [(11,1), (17,1), (113,1), (157,1), (1549,1), (1723,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1726 : Check 1726 [(2,11), (3,3), (5,1), (13,1), (17,1), (337,1), (431,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1727 : Check 1727 [(3,1), (5,2), (7,1), (13,1), (19,1), (23,1), (37,1), (149,1), (541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1728 : Check 1728 [(2,4), (5,1), (173,1), (863,1), (746497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1729 : Check 1729 [(3,1), (5,1), (11,1), (157,1), (577,1), (597889,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1730 : Check 1730 [(2,11), (3,3), (61,1), (433,1), (6133,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1731 : Check 1731 [(5,1), (7,1), (13,1), (19,1), (1733,1), (599273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1732 : Check 1732 [(2,4), (3,1), (5,1), (13,1), (17,2), (173,1), (57689,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1733 : Check 1733 [(3,1), (5,1), (73,1), (347,1), (577,1), (41141,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1734 : Check 1734 [(2,8), (5,1), (7,1), (31,1), (433,1), (75169,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1735 : Check 1735 [(3,2), (29,1), (193,1), (1733,1), (103801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1736 : Check 1736 [(2,4), (3,1), (5,2), (11,1), (17,2), (79,1), (30137,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1737 : Check 1737 [(5,1), (37,1), (47,1), (101,1), (347,1), (29873,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1738 : Check 1738 [(2,8), (3,1), (5,1), (7,1), (29,1), (31,1), (377581,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1739 : Check 1739 [(3,2), (5,3), (13,1), (193,1), (1741,1), (1861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1740 : Check 1740 [(2,4), (11,1), (13,1), (41,1), (67,1), (79,1), (18461,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1741 : Check 1741 [(3,1), (5,1), (7,1), (37,1), (47,1), (83,1), (293,1), (2069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1742 : Check 1742 [(2,9), (3,1), (5,1), (17,1), (29,1), (53,1), (109,1), (421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1743 : Check 1743 [(5,1), (17,1), (173,1), (349,1), (1033,1), (1741,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1744 : Check 1744 [(2,4), (3,2), (5,1), (13,1), (67,1), (97,1), (152077,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1745 : Check 1745 [(3,1), (7,1), (13,1), (29,1), (41,1), (83,1), (197,1), (1747,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1746 : Check 1746 [(2,9), (5,1), (19,1), (23,1), (109,1), (76213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1747 : Check 1747 [(3,1), (5,1), (11,1), (53,1), (61,1), (349,1), (50033,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1748 : Check 1748 [(2,4), (3,2), (5,3), (7,1), (97,1), (461,1), (1657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1749 : Check 1749 [(5,1), (17,1), (103,1), (1747,1), (611801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1750 : Check 1750 [(2,8), (3,1), (19,1), (23,1), (73,1), (382813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1751 : Check 1751 [(3,1), (5,1), (11,1), (37,1), (53,1), (1753,1), (16573,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1752 : Check 1752 [(2,4), (5,3), (7,1), (13,1), (877,1), (59029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1753 : Check 1753 [(3,3), (5,1), (13,1), (17,1), (103,1), (3073013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1754 : Check 1754 [(2,8), (3,1), (5,1), (73,1), (439,1), (76913,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1755 : Check 1755 [(7,1), (251,1), (1753,1), (3080029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1756 : Check 1756 [(2,4), (3,1), (5,1), (53,1), (293,1), (877,1), (2909,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1757 : Check 1757 [(3,3), (5,1), (13,1), (1759,1), (3087053,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1758 : Check 1758 [(2,10), (5,1), (11,1), (13,1), (439,1), (29717,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1759 : Check 1759 [(3,1), (5,1), (7,1), (17,1), (89,1), (251,1), (409,1), (587,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1760 : Check 1760 [(2,4), (3,1), (17,1), (293,1), (881,1), (45553,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1761 : Check 1761 [(5,3), (41,1), (43,1), (1759,1), (24809,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1762 : Check 1762 [(2,10), (3,2), (5,1), (7,2), (11,1), (388081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1763 : Check 1763 [(3,1), (5,1), (353,1), (587,1), (3108173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1764 : Check 1764 [(2,4), (5,2), (29,2), (37,1), (881,1), (883,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1765 : Check 1765 [(3,1), (13,1), (19,1), (31,1), (41,1), (43,1), (239633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1766 : Check 1766 [(2,8), (3,2), (5,1), (7,2), (13,1), (17,1), (77969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1767 : Check 1767 [(5,1), (29,1), (61,1), (257,1), (353,1), (12149,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1768 : Check 1768 [(2,4), (3,1), (5,1), (59,1), (193,1), (883,1), (4049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1769 : Check 1769 [(3,1), (5,1), (7,1), (11,1), (19,1), (23,1), (31,1), (613,1), (1021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1770 : Check 1770 [(2,8), (13,1), (17,1), (443,1), (391613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1771 : Check 1771 [(3,2), (5,1), (13,1), (29,1), (61,1), (73,1), (197,1), (661,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1772 : Check 1772 [(2,4), (3,1), (5,1), (59,1), (181,1), (887,1), (4337,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1773 : Check 1773 [(5,2), (7,1), (11,1), (23,1), (71,1), (3143533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1774 : Check 1774 [(2,9), (3,1), (5,1), (29,1), (37,1), (443,1), (2713,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1775 : Check 1775 [(3,2), (197,1), (293,1), (1777,1), (10753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1776 : Check 1776 [(2,4), (5,1), (7,1), (17,1), (127,1), (887,1), (9277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1777 : Check 1777 [(3,1), (5,2), (17,1), (71,1), (593,1), (185749,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1778 : Check 1778 [(2,9), (3,1), (5,1), (13,1), (37,1), (89,1), (113,1), (269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1779 : Check 1779 [(5,1), (13,1), (137,1), (577,1), (1097,1), (1777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1780 : Check 1780 [(2,4), (3,4), (7,1), (11,1), (127,1), (792101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1781 : Check 1781 [(3,1), (5,1), (41,1), (593,1), (1783,1), (15473,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1782 : Check 1782 [(2,8), (5,1), (89,1), (223,1), (277,1), (1433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1783 : Check 1783 [(3,1), (5,1), (7,1), (13,1), (17,1), (137,1), (157,1), (20249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1784 : Check 1784 [(2,4), (3,4), (5,1), (11,1), (13,1), (19,1), (47,1), (12241,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1785 : Check 1785 [(1783,1), (1787,1), (3186229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1786 : Check 1786 [(2,8), (3,1), (5,2), (41,1), (149,1), (223,1), (389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1787 : Check 1787 [(3,1), (5,1), (7,1), (17,1), (109,1), (1789,1), (29297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1788 : Check 1788 [(2,4), (5,1), (19,1), (37,1), (47,1), (179,1), (21601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1789 : Check 1789 [(3,2), (5,2), (199,1), (1787,1), (128021,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1790 : Check 1790 [(2,13), (3,1), (7,1), (97,1), (149,1), (4129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1791 : Check 1791 [(5,1), (11,1), (13,1), (61,1), (163,1), (809,1), (1789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1792 : Check 1792 [(2,4), (3,1), (5,1), (13,1), (23,1), (179,1), (281,1), (2857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1793 : Check 1793 [(3,2), (5,1), (17,1), (29,1), (199,1), (359,1), (6521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1794 : Check 1794 [(2,13), (5,1), (7,1), (17,1), (449,1), (4733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1795 : Check 1795 [(3,1), (11,1), (53,1), (163,1), (599,1), (60793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1796 : Check 1796 [(2,4), (3,1), (5,1), (13,1), (23,1), (29,1), (31,1), (161281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1797 : Check 1797 [(5,1), (7,1), (13,1), (257,1), (359,1), (248401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1798 : Check 1798 [(2,8), (3,2), (5,2), (101,1), (449,1), (4001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1799 : Check 1799 [(3,1), (5,1), (97,1), (599,1), (1801,1), (6673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1800 : Check 1800 [(2,4), (17,1), (29,1), (31,1), (53,1), (241,1), (3361,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1801 : Check 1801 [(3,1), (5,1), (7,1), (37,1), (89,1), (197,1), (257,1), (601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1802 : Check 1802 [(2,8), (3,2), (5,2), (11,1), (41,1), (405901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1803 : Check 1803 [(5,1), (19,2), (29,1), (1801,1), (112097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1804 : Check 1804 [(2,4), (3,1), (5,1), (7,1), (13,1), (17,1), (43,1), (53,1), (12517,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1805 : Check 1805 [(3,1), (13,1), (139,1), (601,1), (3258029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1806 : Check 1806 [(2,9), (5,1), (11,1), (41,1), (73,1), (113,1), (1117,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1807 : Check 1807 [(3,3), (5,1), (19,2), (67,1), (433,1), (7541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1808 : Check 1808 [(2,4), (3,1), (5,1), (7,1), (43,1), (61,1), (181,1), (13397,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1809 : Check 1809 [(5,1), (13,1), (53,2), (139,1), (233,1), (1811,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1810 : Check 1810 [(2,9), (3,1), (13,1), (17,2), (109,1), (113,1), (151,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1811 : Check 1811 [(3,3), (5,2), (7,2), (17,1), (37,1), (67,1), (7717,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1812 : Check 1812 [(2,4), (5,1), (181,1), (907,1), (820837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1813 : Check 1813 [(3,1), (5,1), (11,2), (317,1), (1811,1), (10369,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1814 : Check 1814 [(2,8), (3,1), (5,2), (151,1), (227,1), (16453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1815 : Check 1815 [(7,2), (23,1), (37,1), (79,1), (241,1), (13669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1816 : Check 1816 [(2,4), (3,2), (5,1), (101,1), (907,1), (164893,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1817 : Check 1817 [(3,1), (5,1), (11,2), (13,1), (17,1), (107,1), (229,1), (1109,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1818 : Check 1818 [(2,8), (5,1), (7,1), (13,1), (227,1), (413141,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1819 : Check 1819 [(3,1), (5,1), (23,1), (79,1), (277,1), (607,1), (2389,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1820 : Check 1820 [(2,4), (3,2), (101,1), (911,1), (828101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1821 : Check 1821 [(5,1), (17,1), (107,1), (1823,1), (663209,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1822 : Check 1822 [(2,10), (3,1), (5,1), (7,1), (13,1), (19,1), (29,1), (41,1), (349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1823 : Check 1823 [(3,1), (5,2), (13,1), (73,1), (607,1), (255641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1824 : Check 1824 [(2,4), (5,1), (11,1), (83,1), (911,1), (166349,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1825 : Check 1825 [(3,2), (7,1), (29,1), (37,1), (1823,1), (90017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1826 : Check 1826 [(2,10), (3,1), (5,1), (19,1), (457,1), (83357,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1827 : Check 1827 [(5,2), (17,1), (31,1), (41,1), (59,1), (73,1), (4789,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1828 : Check 1828 [(2,4), (3,1), (5,1), (11,1), (17,1), (61,1), (83,1), (157,1), (313,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1829 : Check 1829 [(3,2), (5,1), (7,1), (29,1), (1831,1), (669049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1830 : Check 1830 [(2,8), (13,2), (229,1), (457,1), (2477,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1831 : Check 1831 [(3,1), (5,1), (13,1), (31,1), (47,1), (59,1), (257,1), (2609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1832 : Check 1832 [(2,4), (3,1), (5,1), (7,1), (29,1), (61,1), (131,1), (28933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1833 : Check 1833 [(5,1), (367,1), (701,1), (1831,1), (4793,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1834 : Check 1834 [(2,8), (3,3), (5,1), (17,1), (229,1), (84089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1835 : Check 1835 [(3,1), (11,1), (13,1), (47,1), (167,1), (1321,1), (2549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1836 : Check 1836 [(2,4), (5,2), (7,1), (13,1), (131,1), (919,1), (2593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1837 : Check 1837 [(3,1), (5,1), (367,1), (613,1), (953,1), (3541,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1838 : Check 1838 [(2,9), (3,3), (5,1), (17,1), (23,1), (37,1), (101,1), (113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1839 : Check 1839 [(5,2), (7,1), (11,1), (167,1), (263,1), (135277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1840 : Check 1840 [(2,4), (3,1), (307,1), (919,1), (846401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1841 : Check 1841 [(3,1), (5,1), (19,1), (97,1), (613,1), (677857,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1842 : Check 1842 [(2,9), (5,1), (23,1), (461,1), (424121,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1843 : Check 1843 [(3,2), (5,1), (7,1), (13,1), (41,1), (263,1), (261281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1844 : Check 1844 [(2,4), (3,1), (5,1), (13,1), (17,1), (71,1), (73,1), (137,1), (307,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1845 : Check 1845 [(17,1), (19,1), (97,1), (1847,1), (200237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1846 : Check 1846 [(2,8), (3,1), (5,1), (7,1), (11,1), (461,1), (85193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1847 : Check 1847 [(3,2), (5,1), (41,1), (43,2), (229,1), (14897,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1848 : Check 1848 [(2,4), (5,2), (13,1), (37,1), (53,1), (71,1), (89,1), (181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1849 : Check 1849 [(3,1), (5,1), (13,1), (149,1), (353,1), (617,1), (1847,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1850 : Check 1850 [(2,8), (3,1), (7,1), (11,1), (463,1), (427813,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1851 : Check 1851 [(5,1), (17,1), (29,1), (43,2), (109,1), (23629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1852 : Check 1852 [(2,4), (3,2), (5,2), (37,1), (61,1), (103,1), (14057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1853 : Check 1853 [(3,1), (5,1), (7,1), (53,1), (617,1), (3433613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1854 : Check 1854 [(2,11), (5,1), (29,1), (463,1), (85933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1855 : Check 1855 [(3,1), (17,1), (109,1), (137,1), (619,1), (25117,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1856 : Check 1856 [(2,4), (3,2), (5,1), (13,1), (103,1), (929,1), (13249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1857 : Check 1857 [(5,1), (7,1), (11,1), (13,2), (53,1), (3448453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1858 : Check 1858 [(2,11), (3,1), (5,1), (29,1), (31,1), (431521,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1859 : Check 1859 [(3,1), (5,1), (397,1), (619,1), (1741,1), (1861,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1860 : Check 1860 [(2,4), (7,2), (19,1), (929,1), (864901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1861 : Check 1861 [(3,4), (5,2), (11,1), (13,2), (17,1), (23,1), (29,1), (281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1862 : Check 1862 [(2,8), (3,1), (5,1), (13,1), (17,1), (31,1), (37,1), (53,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1863 : Check 1863 [(5,1), (41,1), (373,1), (1861,1), (84653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1864 : Check 1864 [(2,4), (3,1), (5,3), (7,2), (19,1), (311,1), (6949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1865 : Check 1865 [(3,4), (23,1), (1867,1), (3478229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1866 : Check 1866 [(2,8), (5,1), (233,1), (467,1), (87049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1867 : Check 1867 [(3,1), (5,1), (7,1), (89,1), (373,1), (1613,1), (2161,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1868 : Check 1868 [(2,4), (3,1), (5,1), (11,1), (17,1), (41,1), (311,1), (21277,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1869 : Check 1869 [(5,1), (13,1), (61,1), (881,1), (1867,1), (1871,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1870 : Check 1870 [(2,9), (3,2), (13,1), (467,1), (437113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1871 : Check 1871 [(3,1), (5,1), (7,1), (89,1), (1873,1), (700129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1872 : Check 1872 [(2,4), (5,1), (11,1), (17,1), (937,1), (876097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1873 : Check 1873 [(3,1), (5,4), (821,1), (1871,1), (4273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1874 : Check 1874 [(2,9), (3,2), (5,1), (7,1), (13,1), (67,1), (87797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1875 : Check 1875 [(13,1), (37,1), (1873,1), (1877,1), (7309,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1876 : Check 1876 [(2,4), (3,1), (5,1), (149,1), (313,1), (937,1), (1181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1877 : Check 1877 [(3,1), (5,4), (1693,1), (1879,1), (2081,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1878 : Check 1878 [(2,8), (5,1), (7,1), (17,1), (47,1), (67,1), (25933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1879 : Check 1879 [(3,2), (5,1), (11,1), (17,1), (19,1), (73,1), (569,1), (1877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1880 : Check 1880 [(2,4), (3,1), (29,1), (313,1), (941,1), (30469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1881 : Check 1881 [(5,1), (7,1), (269,1), (1879,1), (707633,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1882 : Check 1882 [(2,8), (3,1), (5,1), (13,1), (47,1), (157,1), (34057,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1883 : Check 1883 [(3,2), (5,1), (11,1), (13,1), (19,1), (29,1), (3545693,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1884 : Check 1884 [(2,4), (5,1), (23,1), (41,1), (941,1), (177473,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1885 : Check 1885 [(3,1), (7,1), (17,1), (37,1), (269,1), (3553229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1886 : Check 1886 [(2,10), (3,1), (5,3), (59,1), (157,1), (3557,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1887 : Check 1887 [(5,1), (13,1), (29,1), (97,1), (1889,1), (36709,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1888 : Check 1888 [(2,4), (3,3), (5,1), (7,1), (13,2), (23,1), (41,1), (5273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1889 : Check 1889 [(3,1), (5,2), (17,1), (31,1), (37,1), (61,1), (142733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1890 : Check 1890 [(2,10), (11,1), (29,1), (43,1), (59,1), (89,1), (173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1891 : Check 1891 [(3,1), (5,1), (113,1), (631,1), (1889,1), (6329,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1892 : Check 1892 [(2,4), (3,3), (5,1), (7,1), (947,1), (894917,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1893 : Check 1893 [(5,1), (31,1), (61,1), (379,1), (853,1), (4201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1894 : Check 1894 [(2,8), (3,1), (5,1), (11,1), (43,1), (79,1), (89681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1895 : Check 1895 [(3,1), (7,1), (13,1), (17,1), (271,1), (631,1), (16249,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1896 : Check 1896 [(2,4), (5,1), (13,1), (17,1), (73,1), (97,1), (109,1), (947,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1897 : Check 1897 [(3,2), (5,1), (211,1), (379,1), (3598613,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1898 : Check 1898 [(2,8), (3,1), (5,2), (19,1), (79,1), (450301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1899 : Check 1899 [(5,1), (7,1), (37,1), (101,1), (193,1), (271,1), (1901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1900 : Check 1900 [(2,4), (3,1), (13,1), (73,1), (317,1), (902501,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1901 : Check 1901 [(3,2), (5,1), (11,1), (13,1), (53,1), (173,1), (211,1), (1049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1902 : Check 1902 [(2,9), (5,2), (7,1), (17,1), (19,1), (452201,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1903 : Check 1903 [(3,1), (5,1), (127,1), (673,1), (1901,1), (5381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1904 : Check 1904 [(2,4), (3,1), (5,1), (41,1), (317,1), (953,1), (4421,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1905 : Check 1905 [(11,1), (173,1), (1907,1), (3629029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1906 : Check 1906 [(2,9), (3,2), (5,1), (7,1), (17,1), (53,1), (90821,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1907 : Check 1907 [(3,1), (5,1), (23,1), (83,1), (127,1), (557,1), (6529,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1908 : Check 1908 [(2,4), (5,1), (13,1), (191,1), (953,1), (70009,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1909 : Check 1909 [(3,1), (5,1), (7,2), (13,1), (29,1), (41,1), (613,1), (1907,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1910 : Check 1910 [(2,8), (3,2), (53,1), (239,1), (456013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1911 : Check 1911 [(5,2), (23,1), (83,1), (1913,1), (146077,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1912 : Check 1912 [(2,4), (3,1), (5,1), (11,1), (17,1), (29,1), (37,1), (191,1), (1453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1913 : Check 1913 [(3,1), (5,1), (7,2), (13,1), (17,1), (61,1), (383,1), (3529,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1914 : Check 1914 [(2,8), (5,2), (13,1), (239,1), (479,1), (1409,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1915 : Check 1915 [(3,3), (53,1), (71,1), (1913,1), (69193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1916 : Check 1916 [(2,4), (3,1), (5,1), (7,1), (11,1), (29,1), (137,1), (173,1), (1061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1917 : Check 1917 [(5,1), (19,1), (73,1), (101,1), (383,1), (50341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1918 : Check 1918 [(2,12), (3,1), (5,1), (479,1), (459841,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1919 : Check 1919 [(3,3), (5,1), (17,1), (29,1), (71,1), (109,1), (113,1), (233,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1920 : Check 1920 [(2,4), (7,1), (31,2), (137,1), (921601,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1921 : Check 1921 [(3,1), (5,1), (13,1), (19,1), (101,1), (641,1), (56773,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1922 : Check 1922 [(2,12), (3,1), (5,1), (13,1), (37,1), (409,1), (1129,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1923 : Check 1923 [(5,2), (7,1), (11,1), (17,1), (113,1), (3697933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1924 : Check 1924 [(2,4), (3,2), (5,1), (31,2), (107,1), (185089,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1925 : Check 1925 [(3,1), (41,1), (47,1), (641,1), (3705629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1926 : Check 1926 [(2,8), (5,1), (13,1), (37,1), (241,1), (92737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1927 : Check 1927 [(3,1), (5,2), (7,1), (11,1), (13,1), (643,1), (285641,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1928 : Check 1928 [(2,4), (3,2), (5,1), (107,1), (193,1), (313,1), (2969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1929 : Check 1929 [(5,1), (17,1), (41,1), (47,1), (1931,1), (43777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1930 : Check 1930 [(2,8), (3,1), (7,1), (17,1), (23,1), (61,1), (241,1), (449,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1931 : Check 1931 [(3,1), (5,1), (643,1), (1933,1), (745753,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1932 : Check 1932 [(2,4), (5,1), (193,1), (967,1), (933157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1933 : Check 1933 [(3,2), (5,1), (43,1), (593,1), (1931,1), (6301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1934 : Check 1934 [(2,9), (3,1), (5,1), (7,1), (11,2), (13,1), (23,1), (7193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1935 : Check 1935 [(13,1), (149,1), (709,1), (1933,1), (5281,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1936 : Check 1936 [(2,4), (3,1), (5,2), (17,1), (19,1), (37,1), (967,1), (1013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1937 : Check 1937 [(3,2), (5,1), (7,1), (43,1), (89,1), (277,1), (42157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1938 : Check 1938 [(2,9), (5,1), (11,2), (29,1), (97,1), (16189,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1939 : Check 1939 [(3,1), (5,2), (13,1), (101,1), (149,1), (647,1), (1489,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1940 : Check 1940 [(2,4), (3,1), (13,1), (17,1), (19,1), (157,1), (461,1), (971,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1941 : Check 1941 [(5,1), (7,1), (29,1), (67,1), (277,1), (753497,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1942 : Check 1942 [(2,8), (3,5), (5,1), (97,1), (197,1), (2393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1943 : Check 1943 [(3,1), (5,1), (389,1), (509,1), (647,1), (7417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1944 : Check 1944 [(2,4), (5,1), (7,1), (139,1), (971,1), (188957,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1945 : Check 1945 [(3,1), (11,1), (29,1), (41,1), (59,1), (67,1), (92269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1946 : Check 1946 [(2,8), (3,5), (5,1), (17,1), (487,1), (5569,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1947 : Check 1947 [(5,1), (13,1), (17,2), (389,1), (1009,1), (1949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1948 : Check 1948 [(2,4), (3,1), (5,2), (7,1), (13,1), (29,1), (139,1), (32713,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1949 : Check 1949 [(3,1), (5,1), (11,1), (37,1), (59,1), (1951,1), (20533,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1950 : Check 1950 [(2,10), (41,1), (61,1), (487,1), (11593,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1951 : Check 1951 [(3,2), (5,1), (7,1), (31,1), (113,1), (1949,1), (6737,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1952 : Check 1952 [(2,4), (3,1), (5,2), (13,1), (73,1), (977,1), (13049,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1953 : Check 1953 [(5,1), (13,1), (17,1), (23,1), (181,1), (1621,1), (1951,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1954 : Check 1954 [(2,10), (3,1), (5,1), (53,1), (61,1), (163,1), (1801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1955 : Check 1955 [(3,2), (7,1), (19,1), (31,1), (103,1), (3822029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1956 : Check 1956 [(2,4), (5,1), (11,1), (89,1), (977,1), (191297,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1957 : Check 1957 [(3,1), (5,1), (17,1), (23,1), (653,1), (3829853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1958 : Check 1958 [(2,8), (3,1), (5,1), (7,2), (163,1), (479221,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1959 : Check 1959 [(5,1), (19,1), (37,1), (53,1), (103,1), (767537,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1960 : Check 1960 [(2,4), (3,2), (11,1), (13,1), (89,1), (109,1), (73877,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1961 : Check 1961 [(3,1), (5,2), (13,1), (151,1), (193,1), (653,1), (797,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1962 : Check 1962 [(2,8), (5,1), (7,2), (491,1), (481181,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1963 : Check 1963 [(3,1), (5,1), (17,1), (37,1), (53,1), (131,1), (226669,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1964 : Check 1964 [(2,4), (3,2), (5,2), (17,1), (109,1), (983,1), (2269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1965 : Check 1965 [(7,1), (13,1), (151,1), (281,1), (401,1), (9629,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1966 : Check 1966 [(2,9), (3,1), (5,1), (13,1), (41,1), (491,1), (7433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1967 : Check 1967 [(3,1), (5,1), (11,1), (29,1), (131,1), (179,1), (133417,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1968 : Check 1968 [(2,4), (5,1), (53,1), (197,1), (983,1), (18269,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1969 : Check 1969 [(3,3), (5,1), (7,1), (73,1), (281,1), (775393,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1970 : Check 1970 [(2,9), (3,1), (17,1), (29,1), (41,1), (485113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1971 : Check 1971 [(5,1), (11,1), (179,1), (1973,1), (776969,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1972 : Check 1972 [(2,4), (3,1), (5,1), (7,1), (47,1), (197,1), (972197,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1973 : Check 1973 [(3,3), (5,2), (13,1), (37,1), (73,1), (79,1), (8093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1974 : Check 1974 [(2,8), (5,1), (13,1), (17,1), (19,1), (29,1), (61,1), (1597,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1975 : Check 1975 [(3,1), (659,1), (953,1), (1973,1), (4093,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1976 : Check 1976 [(2,4), (3,1), (5,1), (7,1), (23,1), (43,1), (47,1), (195229,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1977 : Check 1977 [(5,2), (29,1), (79,1), (1979,1), (134777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1978 : Check 1978 [(2,8), (3,2), (5,1), (11,1), (13,1), (19,1), (489061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1979 : Check 1979 [(3,1), (5,1), (7,1), (13,1), (89,1), (283,1), (659,1), (677,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1980 : Check 1980 [(2,4), (17,1), (23,1), (43,1), (991,1), (57653,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1981 : Check 1981 [(3,1), (5,1), (17,1), (137,1), (337,1), (661,1), (1979,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1982 : Check 1982 [(2,11), (3,2), (5,1), (11,1), (31,1), (491041,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1983 : Check 1983 [(5,1), (7,1), (283,1), (397,1), (1861,1), (2113,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1984 : Check 1984 [(2,4), (3,1), (5,1), (97,1), (331,1), (991,1), (2029,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1985 : Check 1985 [(3,1), (157,1), (661,1), (1987,1), (25097,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1986 : Check 1986 [(2,11), (5,2), (7,1), (13,1), (31,1), (37,1), (41,1), (71,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1987 : Check 1987 [(3,2), (5,1), (13,1), (17,1), (397,1), (3948173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1988 : Check 1988 [(2,4), (3,1), (5,1), (199,1), (269,1), (331,1), (3673,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1989 : Check 1989 [(5,3), (11,1), (181,1), (1987,1), (31649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1990 : Check 1990 [(2,8), (3,1), (7,1), (71,1), (73,1), (83,1), (6781,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1991 : Check 1991 [(3,2), (5,1), (13,1), (17,1), (41,1), (61,1), (317,1), (1993,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1992 : Check 1992 [(2,4), (5,1), (13,1), (137,1), (199,1), (557,1), (997,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1993 : Check 1993 [(3,1), (5,1), (7,1), (11,1), (19,1), (97,1), (181,1), (40949,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1994 : Check 1994 [(2,8), (3,1), (5,1), (83,1), (499,1), (99401,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1995 : Check 1995 [(829,1), (1993,1), (1997,1), (4801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1996 : Check 1996 [(2,4), (3,3), (5,1), (29,1), (37,1), (997,1), (6869,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1997 : Check 1997 [(3,1), (5,1), (7,1), (17,1), (19,1), (1999,1), (234589,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1998 : Check 1998 [(2,9), (5,3), (17,1), (149,1), (197,1), (499,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_1999 : Check 1999 [(3,1), (5,1), (13,2), (23,1), (29,1), (1997,1), (4729,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2000 : Check 2000 [(2,4), (3,3), (7,1), (11,1), (13,1), (37,1), (101,1), (9901,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2001 : Check 2001 [(5,1), (1999,1), (2003,1), (800801,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2002 : Check 2002 [(2,9), (3,1), (5,3), (167,1), (501001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2003 : Check 2003 [(3,1), (5,1), (23,1), (29,1), (401,1), (4012013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2004 : Check 2004 [(2,4), (5,1), (7,1), (11,1), (13,1), (17,1), (59,1), (113,1), (1777,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2005 : Check 2005 [(3,2), (13,1), (109,1), (223,1), (2003,1), (2837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2006 : Check 2006 [(2,8), (3,1), (5,1), (29,1), (167,1), (251,1), (3469,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2007 : Check 2007 [(5,1), (7,2), (41,1), (53,1), (401,1), (76001,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2008 : Check 2008 [(2,4), (3,1), (5,1), (17,1), (59,1), (67,1), (1008017,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2009 : Check 2009 [(3,2), (5,1), (223,1), (2011,1), (807217,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2010 : Check 2010 [(2,8), (37,1), (251,1), (503,1), (13649,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2011 : Check 2011 [(3,1), (5,3), (7,2), (11,1), (41,1), (61,1), (32353,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2012 : Check 2012 [(2,4), (3,1), (5,1), (13,1), (19,1), (53,1), (67,1), (77849,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2013 : Check 2013 [(5,1), (13,1), (31,1), (2011,1), (4052173,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2014 : Check 2014 [(2,10), (3,2), (5,2), (7,1), (17,1), (503,1), (1193,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2015 : Check 2015 [(3,1), (11,1), (17,1), (61,1), (2017,1), (238837,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2016 : Check 2016 [(2,4), (5,1), (19,1), (53,1), (1009,1), (203213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2017 : Check 2017 [(3,1), (5,1), (13,1), (31,1), (349,1), (673,1), (11657,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2018 : Check 2018 [(2,10), (3,2), (5,1), (7,1), (13,1), (101,1), (39157,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2019 : Check 2019 [(5,1), (43,1), (47,1), (2017,1), (815273,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2020 : Check 2020 [(2,4), (3,1), (337,1), (1009,1), (1020101,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2021 : Check 2021 [(3,1), (5,1), (7,1), (17,2), (53,1), (673,1), (15413,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2022 : Check 2022 [(2,8), (5,1), (11,1), (23,1), (101,1), (511061,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2023 : Check 2023 [(3,4), (5,2), (37,1), (43,1), (47,1), (110609,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2024 : Check 2024 [(2,4), (3,1), (5,1), (257,1), (337,1), (797,1), (1013,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2025 : Check 2025 [(7,1), (13,1), (17,2), (29,1), (73,1), (149,1), (2027,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2026 : Check 2026 [(2,8), (3,1), (5,1), (11,1), (13,2), (23,1), (89,1), (1153,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2027 : Check 2027 [(3,4), (5,2), (41,1), (2029,1), (100213,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2028 : Check 2028 [(2,4), (5,1), (7,1), (29,1), (109,1), (1013,1), (9433,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2029 : Check 2029 [(3,1), (5,1), (181,1), (677,1), (2027,1), (4549,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2030 : Check 2030 [(2,9), (3,1), (13,2), (127,1), (373,1), (1381,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2031 : Check 2031 [(5,1), (13,1), (17,1), (19,1), (107,1), (2029,1), (3733,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2032 : Check 2032 [(2,4), (3,2), (5,1), (7,1), (17,1), (29,1), (41,1), (113,1), (1481,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2033 : Check 2033 [(3,1), (5,1), (11,1), (37,1), (521,1), (677,1), (7933,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2034 : Check 2034 [(2,9), (5,1), (127,1), (293,1), (353,1), (509,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2035 : Check 2035 [(3,1), (7,1), (19,1), (29,1), (61,1), (97,1), (107,1), (2341,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2036 : Check 2036 [(2,4), (3,2), (5,2), (113,1), (1019,1), (41453,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2037 : Check 2037 [(5,1), (11,1), (37,1), (2039,1), (4149373,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2038 : Check 2038 [(2,8), (3,1), (5,1), (13,1), (17,1), (509,1), (39937,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2039 : Check 2039 [(3,1), (5,2), (7,1), (13,1), (97,1), (157,1), (166301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2040 : Check 2040 [(2,4), (101,1), (1019,1), (1021,1), (10301,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2041 : Check 2041 [(3,2), (5,1), (227,1), (241,1), (2039,1), (3457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2042 : Check 2042 [(2,8), (3,1), (5,1), (7,1), (17,1), (73,1), (233,1), (2237,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2043 : Check 2043 [(5,1), (13,1), (157,1), (409,1), (4173853,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2044 : Check 2044 [(2,4), (3,1), (5,1), (11,1), (13,1), (31,1), (1021,1), (16069,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2045 : Check 2045 [(3,2), (23,1), (89,1), (227,1), (401,1), (10429,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2046 : Check 2046 [(2,16), (5,1), (7,1), (73,1), (229,1), (457,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2047 : Check 2047 [(3,1), (5,1), (37,1), (269,1), (409,1), (421,1), (683,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide

theorem defect_check_2048 : Check 2048 [(2,4), (3,1), (5,2), (11,1), (17,1), (31,1), (41,1), (61681,1)] := by
  refine ⟨?_, ?_, ?_⟩
  · norm_num [value]
  · norm_num [valid]
  · decide
