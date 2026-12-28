import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a16 : row 461 (elem data64) 64 16=true := by decide +kernel
theorem row64a17 : row 461 (elem data64) 64 17=true := by decide +kernel
theorem row64a18 : row 461 (elem data64) 64 18=true := by decide +kernel
theorem row64a19 : row 461 (elem data64) 64 19=true := by decide +kernel
theorem row64a20 : row 461 (elem data64) 64 20=true := by decide +kernel
theorem row64a21 : row 461 (elem data64) 64 21=true := by decide +kernel
theorem row64a22 : row 461 (elem data64) 64 22=true := by decide +kernel

theorem doneGroup64a16 : Band 461 (elem data64) 64 16 23 :=
  (band_merge (band_merge (from_row row64a16) (band_merge (from_row row64a17) (from_row row64a18))) (band_merge (band_merge (from_row row64a19) (from_row row64a20)) (band_merge (from_row row64a21) (from_row row64a22))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a16
