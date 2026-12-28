import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a58 : row 461 (elem data64) 64 58=true := by decide +kernel
theorem row64a59 : row 461 (elem data64) 64 59=true := by decide +kernel
theorem row64a60 : row 461 (elem data64) 64 60=true := by decide +kernel
theorem row64a61 : row 461 (elem data64) 64 61=true := by decide +kernel
theorem row64a62 : row 461 (elem data64) 64 62=true := by decide +kernel
theorem row64a63 : row 461 (elem data64) 64 63=true := by decide +kernel
theorem row64a64 : row 461 (elem data64) 64 64=true := by decide +kernel

theorem doneGroup64a58 : Band 461 (elem data64) 64 58 65 :=
  (band_merge (band_merge (from_row row64a58) (band_merge (from_row row64a59) (from_row row64a60))) (band_merge (band_merge (from_row row64a61) (from_row row64a62)) (band_merge (from_row row64a63) (from_row row64a64))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a58
