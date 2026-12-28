import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a51 : row 461 (elem data64) 64 51=true := by decide +kernel
theorem row64a52 : row 461 (elem data64) 64 52=true := by decide +kernel
theorem row64a53 : row 461 (elem data64) 64 53=true := by decide +kernel
theorem row64a54 : row 461 (elem data64) 64 54=true := by decide +kernel
theorem row64a55 : row 461 (elem data64) 64 55=true := by decide +kernel
theorem row64a56 : row 461 (elem data64) 64 56=true := by decide +kernel
theorem row64a57 : row 461 (elem data64) 64 57=true := by decide +kernel

theorem doneGroup64a51 : Band 461 (elem data64) 64 51 58 :=
  (band_merge (band_merge (from_row row64a51) (band_merge (from_row row64a52) (from_row row64a53))) (band_merge (band_merge (from_row row64a54) (from_row row64a55)) (band_merge (from_row row64a56) (from_row row64a57))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a51
