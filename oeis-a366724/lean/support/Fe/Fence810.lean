import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r600 : row 600 9 = true := by decide +kernel
theorem r609 : row 609 9 = true := by decide +kernel
theorem r618 : row 618 9 = true := by decide +kernel
theorem r627 : row 627 9 = true := by decide +kernel
theorem r636 : row 636 9 = true := by decide +kernel
theorem r645 : row 645 9 = true := by decide +kernel
theorem r654 : row 654 9 = true := by decide +kernel
theorem r663 : row 663 9 = true := by decide +kernel
theorem r672 : row 672 9 = true := by decide +kernel
theorem r681 : row 681 9 = true := by decide +kernel
theorem r690 : row 690 9 = true := by decide +kernel
theorem r699 : row 699 9 = true := by decide +kernel
theorem r708 : row 708 9 = true := by decide +kernel
theorem r717 : row 717 9 = true := by decide +kernel
theorem r726 : row 726 9 = true := by decide +kernel
theorem r735 : row 735 9 = true := by decide +kernel
theorem r744 : row 744 9 = true := by decide +kernel
theorem r753 : row 753 9 = true := by decide +kernel
theorem r762 : row 762 9 = true := by decide +kernel
theorem r771 : row 771 9 = true := by decide +kernel
theorem r780 : row 780 9 = true := by decide +kernel
theorem r789 : row 789 9 = true := by decide +kernel
theorem r798 : row 798 9 = true := by decide +kernel
theorem r807 : row 807 3 = true := by decide +kernel
theorem through810 : Safe 600 810 :=
  (chain (chain (chain (chain (bridge r600) (chain (bridge r609) (bridge r618))) (chain (bridge r627) (chain (bridge r636) (bridge r645)))) (chain (chain (bridge r654) (chain (bridge r663) (bridge r672))) (chain (bridge r681) (chain (bridge r690) (bridge r699))))) (chain (chain (chain (bridge r708) (chain (bridge r717) (bridge r726))) (chain (bridge r735) (chain (bridge r744) (bridge r753)))) (chain (chain (bridge r762) (chain (bridge r771) (bridge r780))) (chain (bridge r789) (chain (bridge r798) (bridge r807))))))
end A366724.Fence
#print axioms A366724.Fence.through810
