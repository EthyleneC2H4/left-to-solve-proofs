import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem seed64a59 : segment 461 (elem data64) 1 59 1=true := by decide +kernel
theorem seed64a60 : segment 461 (elem data64) 1 60 1=true := by decide +kernel
theorem seed64a61 : segment 461 (elem data64) 1 61 1=true := by decide +kernel
theorem seed64a62 : segment 461 (elem data64) 1 62 1=true := by decide +kernel
theorem seed64a63 : segment 461 (elem data64) 1 63 1=true := by decide +kernel
theorem seed64a64 : segment 461 (elem data64) 1 64 1=true := by decide +kernel

theorem doneSeed64a59 : Zone 461 (elem data64) 1 59 65 :=
  (zone_merge (zone_merge (interval_zone seed64a59) (zone_merge (interval_zone seed64a60) (interval_zone seed64a61))) (zone_merge (interval_zone seed64a62) (zone_merge (interval_zone seed64a63) (interval_zone seed64a64))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneSeed64a59
