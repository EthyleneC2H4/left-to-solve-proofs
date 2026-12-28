import DawnGrid64
import DawnRapidSound
namespace A366724.Dawn.Code
section
set_option maxRecDepth 30000
set_option maxHeartbeats 12000000

theorem seed64a0 : segment 461 (elem data64) 1 0 30=true := by decide +kernel
theorem seed64a30 : segment 461 (elem data64) 1 30 5=true := by decide +kernel
theorem seed64a35 : segment 461 (elem data64) 1 35 4=true := by decide +kernel
theorem seed64a39 : segment 461 (elem data64) 1 39 3=true := by decide +kernel
theorem seed64a42 : segment 461 (elem data64) 1 42 2=true := by decide +kernel
theorem seed64a44 : segment 461 (elem data64) 1 44 2=true := by decide +kernel

theorem doneSeed64a0 : Zone 461 (elem data64) 1 0 46 :=
  (zone_merge (zone_merge (interval_zone seed64a0) (zone_merge (interval_zone seed64a30) (interval_zone seed64a35))) (zone_merge (interval_zone seed64a39) (zone_merge (interval_zone seed64a42) (interval_zone seed64a44))))
end
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.doneSeed64a0
