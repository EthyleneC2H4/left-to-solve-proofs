import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r361 : row 361 12 = true := by decide +kernel
theorem r373 : row 373 12 = true := by decide +kernel
theorem r385 : row 385 12 = true := by decide +kernel
theorem r397 : row 397 12 = true := by decide +kernel
theorem r409 : row 409 12 = true := by decide +kernel
theorem r421 : row 421 12 = true := by decide +kernel
theorem r433 : row 433 12 = true := by decide +kernel
theorem r445 : row 445 12 = true := by decide +kernel
theorem r457 : row 457 12 = true := by decide +kernel
theorem r469 : row 469 12 = true := by decide +kernel
theorem r481 : row 481 12 = true := by decide +kernel
theorem r493 : row 493 12 = true := by decide +kernel
theorem r505 : row 505 12 = true := by decide +kernel
theorem r517 : row 517 12 = true := by decide +kernel
theorem r529 : row 529 12 = true := by decide +kernel
theorem r541 : row 541 12 = true := by decide +kernel
theorem r553 : row 553 12 = true := by decide +kernel
theorem r565 : row 565 12 = true := by decide +kernel
theorem r577 : row 577 12 = true := by decide +kernel
theorem r589 : row 589 11 = true := by decide +kernel
theorem through600 : Safe 361 600 :=
  (chain (chain (chain (chain (bridge r361) (bridge r373)) (chain (bridge r385) (chain (bridge r397) (bridge r409)))) (chain (chain (bridge r421) (bridge r433)) (chain (bridge r445) (chain (bridge r457) (bridge r469))))) (chain (chain (chain (bridge r481) (bridge r493)) (chain (bridge r505) (chain (bridge r517) (bridge r529)))) (chain (chain (bridge r541) (bridge r553)) (chain (bridge r565) (chain (bridge r577) (bridge r589))))))
end A366724.Fence
#print axioms A366724.Fence.through600
