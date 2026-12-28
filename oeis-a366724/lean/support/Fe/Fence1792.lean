import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1664 : row 1664 5 = true := by decide +kernel
theorem r1669 : row 1669 5 = true := by decide +kernel
theorem r1674 : row 1674 5 = true := by decide +kernel
theorem r1679 : row 1679 5 = true := by decide +kernel
theorem r1684 : row 1684 5 = true := by decide +kernel
theorem r1689 : row 1689 5 = true := by decide +kernel
theorem r1694 : row 1694 5 = true := by decide +kernel
theorem r1699 : row 1699 5 = true := by decide +kernel
theorem r1704 : row 1704 5 = true := by decide +kernel
theorem r1709 : row 1709 5 = true := by decide +kernel
theorem r1714 : row 1714 5 = true := by decide +kernel
theorem r1719 : row 1719 5 = true := by decide +kernel
theorem r1724 : row 1724 5 = true := by decide +kernel
theorem r1729 : row 1729 5 = true := by decide +kernel
theorem r1734 : row 1734 5 = true := by decide +kernel
theorem r1739 : row 1739 5 = true := by decide +kernel
theorem r1744 : row 1744 5 = true := by decide +kernel
theorem r1749 : row 1749 5 = true := by decide +kernel
theorem r1754 : row 1754 5 = true := by decide +kernel
theorem r1759 : row 1759 5 = true := by decide +kernel
theorem r1764 : row 1764 5 = true := by decide +kernel
theorem r1769 : row 1769 5 = true := by decide +kernel
theorem r1774 : row 1774 5 = true := by decide +kernel
theorem r1779 : row 1779 5 = true := by decide +kernel
theorem r1784 : row 1784 5 = true := by decide +kernel
theorem r1789 : row 1789 3 = true := by decide +kernel
theorem through1792 : Safe 1664 1792 :=
  (chain (chain (chain (chain (bridge r1664) (chain (bridge r1669) (bridge r1674))) (chain (bridge r1679) (chain (bridge r1684) (bridge r1689)))) (chain (chain (bridge r1694) (chain (bridge r1699) (bridge r1704))) (chain (chain (bridge r1709) (bridge r1714)) (chain (bridge r1719) (bridge r1724))))) (chain (chain (chain (bridge r1729) (chain (bridge r1734) (bridge r1739))) (chain (bridge r1744) (chain (bridge r1749) (bridge r1754)))) (chain (chain (bridge r1759) (chain (bridge r1764) (bridge r1769))) (chain (chain (bridge r1774) (bridge r1779)) (chain (bridge r1784) (bridge r1789))))))
end A366724.Fence
#print axioms A366724.Fence.through1792
