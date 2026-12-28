import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1152 : row 1152 5 = true := by decide +kernel
theorem r1157 : row 1157 5 = true := by decide +kernel
theorem r1162 : row 1162 5 = true := by decide +kernel
theorem r1167 : row 1167 5 = true := by decide +kernel
theorem r1172 : row 1172 5 = true := by decide +kernel
theorem r1177 : row 1177 5 = true := by decide +kernel
theorem r1182 : row 1182 5 = true := by decide +kernel
theorem r1187 : row 1187 5 = true := by decide +kernel
theorem r1192 : row 1192 5 = true := by decide +kernel
theorem r1197 : row 1197 5 = true := by decide +kernel
theorem r1202 : row 1202 5 = true := by decide +kernel
theorem r1207 : row 1207 5 = true := by decide +kernel
theorem r1212 : row 1212 5 = true := by decide +kernel
theorem r1217 : row 1217 5 = true := by decide +kernel
theorem r1222 : row 1222 5 = true := by decide +kernel
theorem r1227 : row 1227 5 = true := by decide +kernel
theorem r1232 : row 1232 5 = true := by decide +kernel
theorem r1237 : row 1237 5 = true := by decide +kernel
theorem r1242 : row 1242 5 = true := by decide +kernel
theorem r1247 : row 1247 5 = true := by decide +kernel
theorem r1252 : row 1252 5 = true := by decide +kernel
theorem r1257 : row 1257 5 = true := by decide +kernel
theorem r1262 : row 1262 5 = true := by decide +kernel
theorem r1267 : row 1267 5 = true := by decide +kernel
theorem r1272 : row 1272 5 = true := by decide +kernel
theorem r1277 : row 1277 3 = true := by decide +kernel
theorem through1280 : Safe 1152 1280 :=
  (chain (chain (chain (chain (bridge r1152) (chain (bridge r1157) (bridge r1162))) (chain (bridge r1167) (chain (bridge r1172) (bridge r1177)))) (chain (chain (bridge r1182) (chain (bridge r1187) (bridge r1192))) (chain (chain (bridge r1197) (bridge r1202)) (chain (bridge r1207) (bridge r1212))))) (chain (chain (chain (bridge r1217) (chain (bridge r1222) (bridge r1227))) (chain (bridge r1232) (chain (bridge r1237) (bridge r1242)))) (chain (chain (bridge r1247) (chain (bridge r1252) (bridge r1257))) (chain (chain (bridge r1262) (bridge r1267)) (chain (bridge r1272) (bridge r1277))))))
end A366724.Fence
#print axioms A366724.Fence.through1280
