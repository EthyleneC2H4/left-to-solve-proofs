import FenceUse
namespace A366724.Fence
set_option maxRecDepth 20000
set_option maxHeartbeats 30000000
theorem r1920 : row 1920 5 = true := by decide +kernel
theorem r1925 : row 1925 5 = true := by decide +kernel
theorem r1930 : row 1930 5 = true := by decide +kernel
theorem r1935 : row 1935 5 = true := by decide +kernel
theorem r1940 : row 1940 5 = true := by decide +kernel
theorem r1945 : row 1945 5 = true := by decide +kernel
theorem r1950 : row 1950 5 = true := by decide +kernel
theorem r1955 : row 1955 5 = true := by decide +kernel
theorem r1960 : row 1960 5 = true := by decide +kernel
theorem r1965 : row 1965 5 = true := by decide +kernel
theorem r1970 : row 1970 5 = true := by decide +kernel
theorem r1975 : row 1975 5 = true := by decide +kernel
theorem r1980 : row 1980 5 = true := by decide +kernel
theorem r1985 : row 1985 5 = true := by decide +kernel
theorem r1990 : row 1990 5 = true := by decide +kernel
theorem r1995 : row 1995 5 = true := by decide +kernel
theorem r2000 : row 2000 5 = true := by decide +kernel
theorem r2005 : row 2005 5 = true := by decide +kernel
theorem r2010 : row 2010 5 = true := by decide +kernel
theorem r2015 : row 2015 5 = true := by decide +kernel
theorem r2020 : row 2020 5 = true := by decide +kernel
theorem r2025 : row 2025 5 = true := by decide +kernel
theorem r2030 : row 2030 5 = true := by decide +kernel
theorem r2035 : row 2035 5 = true := by decide +kernel
theorem r2040 : row 2040 5 = true := by decide +kernel
theorem r2045 : row 2045 3 = true := by decide +kernel
theorem through2048 : Safe 1920 2048 :=
  (chain (chain (chain (chain (bridge r1920) (chain (bridge r1925) (bridge r1930))) (chain (bridge r1935) (chain (bridge r1940) (bridge r1945)))) (chain (chain (bridge r1950) (chain (bridge r1955) (bridge r1960))) (chain (chain (bridge r1965) (bridge r1970)) (chain (bridge r1975) (bridge r1980))))) (chain (chain (chain (bridge r1985) (chain (bridge r1990) (bridge r1995))) (chain (bridge r2000) (chain (bridge r2005) (bridge r2010)))) (chain (chain (bridge r2015) (chain (bridge r2020) (bridge r2025))) (chain (chain (bridge r2030) (bridge r2035)) (chain (bridge r2040) (bridge r2045))))))
end A366724.Fence
#print axioms A366724.Fence.through2048
