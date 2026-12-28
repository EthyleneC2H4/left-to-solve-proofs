import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1792 : row 1792 5 = true := by decide +kernel
theorem r1797 : row 1797 5 = true := by decide +kernel
theorem r1802 : row 1802 5 = true := by decide +kernel
theorem r1807 : row 1807 5 = true := by decide +kernel
theorem r1812 : row 1812 5 = true := by decide +kernel
theorem r1817 : row 1817 5 = true := by decide +kernel
theorem r1822 : row 1822 5 = true := by decide +kernel
theorem r1827 : row 1827 5 = true := by decide +kernel
theorem r1832 : row 1832 5 = true := by decide +kernel
theorem r1837 : row 1837 5 = true := by decide +kernel
theorem r1842 : row 1842 5 = true := by decide +kernel
theorem r1847 : row 1847 5 = true := by decide +kernel
theorem r1852 : row 1852 5 = true := by decide +kernel
theorem r1857 : row 1857 5 = true := by decide +kernel
theorem r1862 : row 1862 5 = true := by decide +kernel
theorem r1867 : row 1867 5 = true := by decide +kernel
theorem r1872 : row 1872 5 = true := by decide +kernel
theorem r1877 : row 1877 5 = true := by decide +kernel
theorem r1882 : row 1882 5 = true := by decide +kernel
theorem r1887 : row 1887 5 = true := by decide +kernel
theorem r1892 : row 1892 5 = true := by decide +kernel
theorem r1897 : row 1897 5 = true := by decide +kernel
theorem r1902 : row 1902 5 = true := by decide +kernel
theorem r1907 : row 1907 5 = true := by decide +kernel
theorem r1912 : row 1912 5 = true := by decide +kernel
theorem r1917 : row 1917 3 = true := by decide +kernel
theorem through1920 : Safe 1792 1920 :=
  (chain (chain (chain (chain (bridge r1792) (chain (bridge r1797) (bridge r1802))) (chain (bridge r1807) (chain (bridge r1812) (bridge r1817)))) (chain (chain (bridge r1822) (chain (bridge r1827) (bridge r1832))) (chain (chain (bridge r1837) (bridge r1842)) (chain (bridge r1847) (bridge r1852))))) (chain (chain (chain (bridge r1857) (chain (bridge r1862) (bridge r1867))) (chain (bridge r1872) (chain (bridge r1877) (bridge r1882)))) (chain (chain (bridge r1887) (chain (bridge r1892) (bridge r1897))) (chain (chain (bridge r1902) (bridge r1907)) (chain (bridge r1912) (bridge r1917))))))
end A366724.Fence
#print axioms A366724.Fence.through1920
