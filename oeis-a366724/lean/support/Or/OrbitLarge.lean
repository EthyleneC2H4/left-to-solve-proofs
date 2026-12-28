import OrbitFilter
namespace A366724.Bay.Orbit

set_option maxRecDepth 18000 in
set_option maxHeartbeats 20000000 in
theorem third2 : Tests 163 table163 (fun i ↦ i%6≠1)
    (fun m _ ↦ power 163 2 3 m) := by decide +kernel

end A366724.Bay.Orbit
#print axioms A366724.Bay.Orbit.third2

