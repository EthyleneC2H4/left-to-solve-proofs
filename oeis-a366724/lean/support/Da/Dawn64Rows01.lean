import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a9 : row 461 (elem data64) 64 9=true := by decide +kernel
theorem row64a10 : row 461 (elem data64) 64 10=true := by decide +kernel
theorem row64a11 : row 461 (elem data64) 64 11=true := by decide +kernel
theorem row64a12 : row 461 (elem data64) 64 12=true := by decide +kernel
theorem row64a13 : row 461 (elem data64) 64 13=true := by decide +kernel
theorem row64a14 : row 461 (elem data64) 64 14=true := by decide +kernel
theorem row64a15 : row 461 (elem data64) 64 15=true := by decide +kernel

theorem doneGroup64a9 : Band 461 (elem data64) 64 9 16 :=
  (band_merge (band_merge (from_row row64a9) (band_merge (from_row row64a10) (from_row row64a11))) (band_merge (band_merge (from_row row64a12) (from_row row64a13)) (band_merge (from_row row64a14) (from_row row64a15))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a9
