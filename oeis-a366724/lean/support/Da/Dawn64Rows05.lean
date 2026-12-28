import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a37 : row 461 (elem data64) 64 37=true := by decide +kernel
theorem row64a38 : row 461 (elem data64) 64 38=true := by decide +kernel
theorem row64a39 : row 461 (elem data64) 64 39=true := by decide +kernel
theorem row64a40 : row 461 (elem data64) 64 40=true := by decide +kernel
theorem row64a41 : row 461 (elem data64) 64 41=true := by decide +kernel
theorem row64a42 : row 461 (elem data64) 64 42=true := by decide +kernel
theorem row64a43 : row 461 (elem data64) 64 43=true := by decide +kernel

theorem doneGroup64a37 : Band 461 (elem data64) 64 37 44 :=
  (band_merge (band_merge (from_row row64a37) (band_merge (from_row row64a38) (from_row row64a39))) (band_merge (band_merge (from_row row64a40) (from_row row64a41)) (band_merge (from_row row64a42) (from_row row64a43))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a37
