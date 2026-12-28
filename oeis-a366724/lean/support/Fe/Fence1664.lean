import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1536 : row 1536 5 = true := by decide +kernel
theorem r1541 : row 1541 5 = true := by decide +kernel
theorem r1546 : row 1546 5 = true := by decide +kernel
theorem r1551 : row 1551 5 = true := by decide +kernel
theorem r1556 : row 1556 5 = true := by decide +kernel
theorem r1561 : row 1561 5 = true := by decide +kernel
theorem r1566 : row 1566 5 = true := by decide +kernel
theorem r1571 : row 1571 5 = true := by decide +kernel
theorem r1576 : row 1576 5 = true := by decide +kernel
theorem r1581 : row 1581 5 = true := by decide +kernel
theorem r1586 : row 1586 5 = true := by decide +kernel
theorem r1591 : row 1591 5 = true := by decide +kernel
theorem r1596 : row 1596 5 = true := by decide +kernel
theorem r1601 : row 1601 5 = true := by decide +kernel
theorem r1606 : row 1606 5 = true := by decide +kernel
theorem r1611 : row 1611 5 = true := by decide +kernel
theorem r1616 : row 1616 5 = true := by decide +kernel
theorem r1621 : row 1621 5 = true := by decide +kernel
theorem r1626 : row 1626 5 = true := by decide +kernel
theorem r1631 : row 1631 5 = true := by decide +kernel
theorem r1636 : row 1636 5 = true := by decide +kernel
theorem r1641 : row 1641 5 = true := by decide +kernel
theorem r1646 : row 1646 5 = true := by decide +kernel
theorem r1651 : row 1651 5 = true := by decide +kernel
theorem r1656 : row 1656 5 = true := by decide +kernel
theorem r1661 : row 1661 3 = true := by decide +kernel
theorem through1664 : Safe 1536 1664 :=
  (chain (chain (chain (chain (bridge r1536) (chain (bridge r1541) (bridge r1546))) (chain (bridge r1551) (chain (bridge r1556) (bridge r1561)))) (chain (chain (bridge r1566) (chain (bridge r1571) (bridge r1576))) (chain (chain (bridge r1581) (bridge r1586)) (chain (bridge r1591) (bridge r1596))))) (chain (chain (chain (bridge r1601) (chain (bridge r1606) (bridge r1611))) (chain (bridge r1616) (chain (bridge r1621) (bridge r1626)))) (chain (chain (bridge r1631) (chain (bridge r1636) (bridge r1641))) (chain (chain (bridge r1646) (bridge r1651)) (chain (bridge r1656) (bridge r1661))))))
end A366724.Fence
#print axioms A366724.Fence.through1664
