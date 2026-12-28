import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem seed64a53 : segment 461 (elem data64) 1 53 1=true := by decide +kernel
theorem seed64a54 : segment 461 (elem data64) 1 54 1=true := by decide +kernel
theorem seed64a55 : segment 461 (elem data64) 1 55 1=true := by decide +kernel
theorem seed64a56 : segment 461 (elem data64) 1 56 1=true := by decide +kernel
theorem seed64a57 : segment 461 (elem data64) 1 57 1=true := by decide +kernel
theorem seed64a58 : segment 461 (elem data64) 1 58 1=true := by decide +kernel

theorem doneSeed64a53 : Zone 461 (elem data64) 1 53 59 :=
  (zone_merge (zone_merge (interval_zone seed64a53) (zone_merge (interval_zone seed64a54) (interval_zone seed64a55))) (zone_merge (interval_zone seed64a56) (zone_merge (interval_zone seed64a57) (interval_zone seed64a58))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneSeed64a53
