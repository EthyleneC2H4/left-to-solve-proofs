import OrbitBroad
import OrbitMore
namespace A366724.Bay.Orbit

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem sq5 : Broad 5 table5 (fun i ↦ i=1 ∨ i=3)
    (fun m _ ↦ power 5 1 2 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem sq23 : Broad 23 table23 (fun i ↦ i≠1 ∧ i≠3)
    (fun m _ ↦ power 23 1 2 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem no11 : Broad 23 table23 (fun _ ↦ False)
    (fun m _ ↦ power 23 1 11 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem no9 : Broad 19 table19 (fun _ ↦ False)
    (fun m _ ↦ power 19 1 9 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem no17 : Broad 103 table103 (fun _ ↦ False)
    (fun m _ ↦ power 103 1 17 m) := by decide +kernel

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.sq5
#print axioms A366724.Bay.Orbit.sq23
#print axioms A366724.Bay.Orbit.no11
#print axioms A366724.Bay.Orbit.no9
#print axioms A366724.Bay.Orbit.no17

