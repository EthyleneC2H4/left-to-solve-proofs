import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a30 : row 461 (elem data64) 64 30=true := by decide +kernel
theorem row64a31 : row 461 (elem data64) 64 31=true := by decide +kernel
theorem row64a32 : row 461 (elem data64) 64 32=true := by decide +kernel
theorem row64a33 : row 461 (elem data64) 64 33=true := by decide +kernel
theorem row64a34 : row 461 (elem data64) 64 34=true := by decide +kernel
theorem row64a35 : row 461 (elem data64) 64 35=true := by decide +kernel
theorem row64a36 : row 461 (elem data64) 64 36=true := by decide +kernel

theorem doneGroup64a30 : Band 461 (elem data64) 64 30 37 :=
  (band_merge (band_merge (from_row row64a30) (band_merge (from_row row64a31) (from_row row64a32))) (band_merge (band_merge (from_row row64a33) (from_row row64a34)) (band_merge (from_row row64a35) (from_row row64a36))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a30
