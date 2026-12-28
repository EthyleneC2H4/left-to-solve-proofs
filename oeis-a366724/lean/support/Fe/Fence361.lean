import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r100 : row 100 20 = true := by decide +kernel
theorem r120 : row 120 20 = true := by decide +kernel
theorem r140 : row 140 20 = true := by decide +kernel
theorem r160 : row 160 20 = true := by decide +kernel
theorem r180 : row 180 20 = true := by decide +kernel
theorem r200 : row 200 20 = true := by decide +kernel
theorem r220 : row 220 20 = true := by decide +kernel
theorem r240 : row 240 20 = true := by decide +kernel
theorem r260 : row 260 20 = true := by decide +kernel
theorem r280 : row 280 20 = true := by decide +kernel
theorem r300 : row 300 20 = true := by decide +kernel
theorem r320 : row 320 20 = true := by decide +kernel
theorem r340 : row 340 20 = true := by decide +kernel
theorem r360 : row 360 1 = true := by decide +kernel
theorem through361 : Safe 100 361 :=
  (chain (chain (chain (bridge r100) (chain (bridge r120) (bridge r140))) (chain (chain (bridge r160) (bridge r180)) (chain (bridge r200) (bridge r220)))) (chain (chain (bridge r240) (chain (bridge r260) (bridge r280))) (chain (chain (bridge r300) (bridge r320)) (chain (bridge r340) (bridge r360)))))
end A366724.Fence
#print axioms A366724.Fence.through361
