import OrbitStart
namespace A366724.Bay.Orbit

local instance fp19 : Fact (Nat.Prime 19) := ⟨by norm_num⟩
def table19 : Table := [(1,0),(10,1),(1,1),(1,1),(10,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab19 : Ready 19 table19 2 := by decide +kernel

local instance fp103 : Fact (Nat.Prime 103) := ⟨by norm_num⟩
def table103 : Table := [(1,0),(59,1),(83,1),(72,1),(8,1),(25,1),(37,1),(94,1),(37,1),(25,1),(8,1),(72,1),(83,1),(59,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab103 : Ready 103 table103 1 := by decide +kernel

end A366724.Bay.Orbit

#print axioms A366724.Bay.Orbit.tab19
#print axioms A366724.Bay.Orbit.tab103
