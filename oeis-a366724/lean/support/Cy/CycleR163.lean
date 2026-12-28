import CycleCell
import CycleG151
namespace A366724.Bay.Cycle

local instance chk163 : Fact (Nat.Prime 163) := ⟨by norm_num⟩

def rB3p163 : Rule := ⟨g163.g,0xaa520a⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p163 : Fits (Goal.line 1 5 0) 3 rB3p163 :=
  passed ok163 (by decide) (f:=0xaa520a) (by decide +kernel)

def rC3p163 : Rule := ⟨g163.g,0x1c080⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p163 : Fits (Goal.line 1 7 0) 3 rC3p163 :=
  passed ok163 (by decide) (f:=0x1c080) (by decide +kernel)

def rW3p163 : Rule := ⟨g163.g,0x76fa10⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p163 : Fits Goal.date 3 rW3p163 :=
  passed ok163 (by decide) (f:=0x76fa10) (by decide +kernel)

def rm3p163 : Rule := ⟨g163.g,0x298a8c⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p163 : Fits (Goal.line 0 1 0) 3 rm3p163 :=
  passed ok163 (by decide) (f:=0x298a8c) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p163
#print axioms A366724.Bay.Cycle.vrC3p163
#print axioms A366724.Bay.Cycle.vrW3p163
#print axioms A366724.Bay.Cycle.vrm3p163
