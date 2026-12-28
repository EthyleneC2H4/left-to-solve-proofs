import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem row64a44 : row 461 (elem data64) 64 44=true := by decide +kernel
theorem row64a45 : row 461 (elem data64) 64 45=true := by decide +kernel
theorem row64a46 : row 461 (elem data64) 64 46=true := by decide +kernel
theorem row64a47 : row 461 (elem data64) 64 47=true := by decide +kernel
theorem row64a48 : row 461 (elem data64) 64 48=true := by decide +kernel
theorem row64a49 : row 461 (elem data64) 64 49=true := by decide +kernel
theorem row64a50 : row 461 (elem data64) 64 50=true := by decide +kernel

theorem doneGroup64a44 : Band 461 (elem data64) 64 44 51 :=
  (band_merge (band_merge (from_row row64a44) (band_merge (from_row row64a45) (from_row row64a46))) (band_merge (band_merge (from_row row64a47) (from_row row64a48)) (band_merge (from_row row64a49) (from_row row64a50))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneGroup64a44
