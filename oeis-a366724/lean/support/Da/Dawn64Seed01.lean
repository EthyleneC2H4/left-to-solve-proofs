import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem seed64a46 : segment 461 (elem data64) 1 46 2=true := by decide +kernel
theorem seed64a48 : segment 461 (elem data64) 1 48 1=true := by decide +kernel
theorem seed64a49 : segment 461 (elem data64) 1 49 1=true := by decide +kernel
theorem seed64a50 : segment 461 (elem data64) 1 50 1=true := by decide +kernel
theorem seed64a51 : segment 461 (elem data64) 1 51 1=true := by decide +kernel
theorem seed64a52 : segment 461 (elem data64) 1 52 1=true := by decide +kernel

theorem doneSeed64a46 : Zone 461 (elem data64) 1 46 53 :=
  (zone_merge (zone_merge (interval_zone seed64a46) (zone_merge (interval_zone seed64a48) (interval_zone seed64a49))) (zone_merge (interval_zone seed64a50) (zone_merge (interval_zone seed64a51) (interval_zone seed64a52))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneSeed64a46
