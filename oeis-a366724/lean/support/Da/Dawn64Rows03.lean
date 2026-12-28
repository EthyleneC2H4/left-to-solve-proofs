import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a23 : row 461 (elem data64) 64 23=true := by decide +kernel
theorem row64a24 : row 461 (elem data64) 64 24=true := by decide +kernel
theorem row64a25 : row 461 (elem data64) 64 25=true := by decide +kernel
theorem row64a26 : row 461 (elem data64) 64 26=true := by decide +kernel
theorem row64a27 : row 461 (elem data64) 64 27=true := by decide +kernel
theorem row64a28 : row 461 (elem data64) 64 28=true := by decide +kernel
theorem row64a29 : row 461 (elem data64) 64 29=true := by decide +kernel

theorem doneGroup64a23 : Band 461 (elem data64) 64 23 30 :=
  (band_merge (band_merge (from_row row64a23) (band_merge (from_row row64a24) (from_row row64a25))) (band_merge (band_merge (from_row row64a26) (from_row row64a27)) (band_merge (from_row row64a28) (from_row row64a29))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a23
