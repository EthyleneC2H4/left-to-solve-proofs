import OrbitFilter
namespace A366724.Bay.Orbit

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem m5 : Tests 5 table5 (fun i ↦ i=0 ∨ i=1)
    (fun _ _ ↦ True) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem single5 : Tests 5 table5 (fun i ↦ i=1)
    (fun m _ ↦ power 5 1 2 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem pair5 : Tests 5 table5 (fun i ↦ i=0)
    (fun m _ ↦ power 5 2 2 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem single23 : Tests 23 table23 (fun i ↦ i≠1)
    (fun m _ ↦ power 23 1 2 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem eleven1 : Tests 23 table23 (fun _ ↦ False)
    (fun m _ ↦ power 23 1 11 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem eleven2 : Tests 23 table23 (fun i ↦ i≠1)
    (fun m _ ↦ power 23 2 11 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem fifth1 : Tests 11 table11 (fun _ ↦ False)
    (fun m _ ↦ power 11 1 5 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem fifth2 : Tests 11 table11 (fun i ↦ i%3≠1)
    (fun m _ ↦ power 11 2 5 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem third1 : Tests 13 table13 (fun _ ↦ False)
    (fun m _ ↦ power 13 1 3 m) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem gap11a : Tests 23 table23 (fun _ ↦ False)
    (fun _ J ↦ power 23 8 11 J) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem gap11b : Tests 23 table23 (fun _ ↦ False)
    (fun _ J ↦ power 23 2 11 J) := by decide +kernel

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem gap3a : Tests 7 table7 (fun _ ↦ False)
    (fun _ J ↦ power 7 8 3 J) := by decide +kernel

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.m5
#print axioms A366724.Bay.Orbit.single5
#print axioms A366724.Bay.Orbit.pair5
#print axioms A366724.Bay.Orbit.single23
#print axioms A366724.Bay.Orbit.eleven1
#print axioms A366724.Bay.Orbit.eleven2
#print axioms A366724.Bay.Orbit.fifth1
#print axioms A366724.Bay.Orbit.fifth2
#print axioms A366724.Bay.Orbit.third1
#print axioms A366724.Bay.Orbit.gap11a
#print axioms A366724.Bay.Orbit.gap11b
#print axioms A366724.Bay.Orbit.gap3a

