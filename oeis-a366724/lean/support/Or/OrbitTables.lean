import OrbitStart
namespace A366724.Bay.Orbit

local instance fp5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩
def table5 : Table := [(1,0),(4,1),(2,1),(3,1),(2,1),(4,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab5 : Ready 5 table5 3 := by decide +kernel

local instance fp7 : Fact (Nat.Prime 7) := ⟨by norm_num⟩
def table7 : Table := [(1,0),(4,1),(5,1),(2,1),(0,1),(6,1),(6,1),(0,1),(2,1),(5,1),(4,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab7 : Ready 7 table7 0 := by decide +kernel

local instance fp11 : Fact (Nat.Prime 11) := ⟨by norm_num⟩
def table11 : Table := [(1,0),(2,1),(6,1),(3,1),(5,1),(0,1),(4,1),(1,1),(1,1),(4,1),(0,1),(5,1),(3,1),(6,1),(2,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab11 : Ready 11 table11 6 := by decide +kernel

local instance fp13 : Fact (Nat.Prime 13) := ⟨by norm_num⟩
def table13 : Table := [(1,0),(9,1),(2,1),(11,1),(4,1),(5,1),(3,1),(5,1),(4,1),(11,1),(2,1),(9,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab13 : Ready 13 table13 0 := by decide +kernel

local instance fp23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩
def table23 : Table := [(1,0),(13,1),(1,1),(6,1),(1,1),(13,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab23 : Ready 23 table23 3 := by decide +kernel

local instance fp47 : Fact (Nat.Prime 47) := ⟨by norm_num⟩
def table47 : Table := [(1,0),(13,1),(41,1),(39,1),(41,1),(13,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab47 : Ready 47 table47 2 := by decide +kernel

local instance fp137 : Fact (Nat.Prime 137) := ⟨by norm_num⟩
def table137 : Table := [(1,0),(122,1),(59,1),(38,1),(36,1),(10,1),(65,1),(119,1),(77,1),(14,1),(108,1),(89,1),(21,1),(89,1),(108,1),(14,1),(77,1),(119,1),(65,1),(10,1),(36,1),(38,1),(59,1),(122,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab137 : Ready 137 table137 4 := by decide +kernel

local instance fp163 : Fact (Nat.Prime 163) := ⟨by norm_num⟩
def table163 : Table := [(1,0),(5,1),(72,1),(97,1),(38,1),(107,1),(143,1),(48,1),(7,1),(74,1),(34,1),(27,1),(148,1),(27,1),(34,1),(74,1),(7,1),(48,1),(143,1),(107,1),(38,1),(97,1),(72,1),(5,1)]
set_option maxRecDepth 5000 in
set_option maxHeartbeats 2000000 in
theorem tab163 : Ready 163 table163 15 := by decide +kernel

end A366724.Bay.Orbit

#print axioms A366724.Bay.Orbit.tab5
#print axioms A366724.Bay.Orbit.tab7
#print axioms A366724.Bay.Orbit.tab11
#print axioms A366724.Bay.Orbit.tab13
#print axioms A366724.Bay.Orbit.tab23
#print axioms A366724.Bay.Orbit.tab47
#print axioms A366724.Bay.Orbit.tab137
#print axioms A366724.Bay.Orbit.tab163
