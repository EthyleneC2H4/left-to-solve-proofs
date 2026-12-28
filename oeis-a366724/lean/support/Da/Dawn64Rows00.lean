import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a2 : row 461 (elem data64) 64 2=true := by decide +kernel
theorem row64a3 : row 461 (elem data64) 64 3=true := by decide +kernel
theorem row64a4 : row 461 (elem data64) 64 4=true := by decide +kernel
theorem row64a5 : row 461 (elem data64) 64 5=true := by decide +kernel
theorem row64a6 : row 461 (elem data64) 64 6=true := by decide +kernel
theorem row64a7 : row 461 (elem data64) 64 7=true := by decide +kernel
theorem row64a8 : row 461 (elem data64) 64 8=true := by decide +kernel

theorem doneGroup64a2 : Band 461 (elem data64) 64 2 9 :=
  (band_merge (band_merge (from_row row64a2) (band_merge (from_row row64a3) (from_row row64a4))) (band_merge (band_merge (from_row row64a5) (from_row row64a6)) (band_merge (from_row row64a7) (from_row row64a8))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a2
