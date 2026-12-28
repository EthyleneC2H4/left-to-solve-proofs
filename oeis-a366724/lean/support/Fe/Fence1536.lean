import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1408 : row 1408 5 = true := by decide +kernel
theorem r1413 : row 1413 5 = true := by decide +kernel
theorem r1418 : row 1418 5 = true := by decide +kernel
theorem r1423 : row 1423 5 = true := by decide +kernel
theorem r1428 : row 1428 5 = true := by decide +kernel
theorem r1433 : row 1433 5 = true := by decide +kernel
theorem r1438 : row 1438 5 = true := by decide +kernel
theorem r1443 : row 1443 5 = true := by decide +kernel
theorem r1448 : row 1448 5 = true := by decide +kernel
theorem r1453 : row 1453 5 = true := by decide +kernel
theorem r1458 : row 1458 5 = true := by decide +kernel
theorem r1463 : row 1463 5 = true := by decide +kernel
theorem r1468 : row 1468 5 = true := by decide +kernel
theorem r1473 : row 1473 5 = true := by decide +kernel
theorem r1478 : row 1478 5 = true := by decide +kernel
theorem r1483 : row 1483 5 = true := by decide +kernel
theorem r1488 : row 1488 5 = true := by decide +kernel
theorem r1493 : row 1493 5 = true := by decide +kernel
theorem r1498 : row 1498 5 = true := by decide +kernel
theorem r1503 : row 1503 5 = true := by decide +kernel
theorem r1508 : row 1508 5 = true := by decide +kernel
theorem r1513 : row 1513 5 = true := by decide +kernel
theorem r1518 : row 1518 5 = true := by decide +kernel
theorem r1523 : row 1523 5 = true := by decide +kernel
theorem r1528 : row 1528 5 = true := by decide +kernel
theorem r1533 : row 1533 3 = true := by decide +kernel
theorem through1536 : Safe 1408 1536 :=
  (chain (chain (chain (chain (bridge r1408) (chain (bridge r1413) (bridge r1418))) (chain (bridge r1423) (chain (bridge r1428) (bridge r1433)))) (chain (chain (bridge r1438) (chain (bridge r1443) (bridge r1448))) (chain (chain (bridge r1453) (bridge r1458)) (chain (bridge r1463) (bridge r1468))))) (chain (chain (chain (bridge r1473) (chain (bridge r1478) (bridge r1483))) (chain (bridge r1488) (chain (bridge r1493) (bridge r1498)))) (chain (chain (bridge r1503) (chain (bridge r1508) (bridge r1513))) (chain (chain (bridge r1518) (bridge r1523)) (chain (bridge r1528) (bridge r1533))))))
end A366724.Fence
#print axioms A366724.Fence.through1536
