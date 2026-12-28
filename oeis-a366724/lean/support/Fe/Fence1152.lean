import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1024 : row 1024 5 = true := by decide +kernel
theorem r1029 : row 1029 5 = true := by decide +kernel
theorem r1034 : row 1034 5 = true := by decide +kernel
theorem r1039 : row 1039 5 = true := by decide +kernel
theorem r1044 : row 1044 5 = true := by decide +kernel
theorem r1049 : row 1049 5 = true := by decide +kernel
theorem r1054 : row 1054 5 = true := by decide +kernel
theorem r1059 : row 1059 5 = true := by decide +kernel
theorem r1064 : row 1064 5 = true := by decide +kernel
theorem r1069 : row 1069 5 = true := by decide +kernel
theorem r1074 : row 1074 5 = true := by decide +kernel
theorem r1079 : row 1079 5 = true := by decide +kernel
theorem r1084 : row 1084 5 = true := by decide +kernel
theorem r1089 : row 1089 5 = true := by decide +kernel
theorem r1094 : row 1094 5 = true := by decide +kernel
theorem r1099 : row 1099 5 = true := by decide +kernel
theorem r1104 : row 1104 5 = true := by decide +kernel
theorem r1109 : row 1109 5 = true := by decide +kernel
theorem r1114 : row 1114 5 = true := by decide +kernel
theorem r1119 : row 1119 5 = true := by decide +kernel
theorem r1124 : row 1124 5 = true := by decide +kernel
theorem r1129 : row 1129 5 = true := by decide +kernel
theorem r1134 : row 1134 5 = true := by decide +kernel
theorem r1139 : row 1139 5 = true := by decide +kernel
theorem r1144 : row 1144 5 = true := by decide +kernel
theorem r1149 : row 1149 3 = true := by decide +kernel
theorem through1152 : Safe 1024 1152 :=
  (chain (chain (chain (chain (bridge r1024) (chain (bridge r1029) (bridge r1034))) (chain (bridge r1039) (chain (bridge r1044) (bridge r1049)))) (chain (chain (bridge r1054) (chain (bridge r1059) (bridge r1064))) (chain (chain (bridge r1069) (bridge r1074)) (chain (bridge r1079) (bridge r1084))))) (chain (chain (chain (bridge r1089) (chain (bridge r1094) (bridge r1099))) (chain (bridge r1104) (chain (bridge r1109) (bridge r1114)))) (chain (chain (bridge r1119) (chain (bridge r1124) (bridge r1129))) (chain (chain (bridge r1134) (bridge r1139)) (chain (bridge r1144) (bridge r1149))))))
end A366724.Fence
#print axioms A366724.Fence.through1152
