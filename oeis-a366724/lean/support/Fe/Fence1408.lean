import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1280 : row 1280 5 = true := by decide +kernel
theorem r1285 : row 1285 5 = true := by decide +kernel
theorem r1290 : row 1290 5 = true := by decide +kernel
theorem r1295 : row 1295 5 = true := by decide +kernel
theorem r1300 : row 1300 5 = true := by decide +kernel
theorem r1305 : row 1305 5 = true := by decide +kernel
theorem r1310 : row 1310 5 = true := by decide +kernel
theorem r1315 : row 1315 5 = true := by decide +kernel
theorem r1320 : row 1320 5 = true := by decide +kernel
theorem r1325 : row 1325 5 = true := by decide +kernel
theorem r1330 : row 1330 5 = true := by decide +kernel
theorem r1335 : row 1335 5 = true := by decide +kernel
theorem r1340 : row 1340 5 = true := by decide +kernel
theorem r1345 : row 1345 5 = true := by decide +kernel
theorem r1350 : row 1350 5 = true := by decide +kernel
theorem r1355 : row 1355 5 = true := by decide +kernel
theorem r1360 : row 1360 5 = true := by decide +kernel
theorem r1365 : row 1365 5 = true := by decide +kernel
theorem r1370 : row 1370 5 = true := by decide +kernel
theorem r1375 : row 1375 5 = true := by decide +kernel
theorem r1380 : row 1380 5 = true := by decide +kernel
theorem r1385 : row 1385 5 = true := by decide +kernel
theorem r1390 : row 1390 5 = true := by decide +kernel
theorem r1395 : row 1395 5 = true := by decide +kernel
theorem r1400 : row 1400 5 = true := by decide +kernel
theorem r1405 : row 1405 3 = true := by decide +kernel
theorem through1408 : Safe 1280 1408 :=
  (chain (chain (chain (chain (bridge r1280) (chain (bridge r1285) (bridge r1290))) (chain (bridge r1295) (chain (bridge r1300) (bridge r1305)))) (chain (chain (bridge r1310) (chain (bridge r1315) (bridge r1320))) (chain (chain (bridge r1325) (bridge r1330)) (chain (bridge r1335) (bridge r1340))))) (chain (chain (chain (bridge r1345) (chain (bridge r1350) (bridge r1355))) (chain (bridge r1360) (chain (bridge r1365) (bridge r1370)))) (chain (chain (bridge r1375) (chain (bridge r1380) (bridge r1385))) (chain (chain (bridge r1390) (bridge r1395)) (chain (bridge r1400) (bridge r1405))))))
end A366724.Fence
#print axioms A366724.Fence.through1408
