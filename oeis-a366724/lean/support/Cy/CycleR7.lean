import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk7 : Fact (Nat.Prime 7) := ⟨by norm_num⟩

def rW2p7 : Rule := ⟨g7.g,0x567⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p7 : Fits Goal.date 2 rW2p7 :=
  passed ok7 (by decide) (f:=0x567) (by decide +kernel)

def rm3p7 : Rule := ⟨g7.g,0x104⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p7 : Fits (Goal.line 0 1 0) 3 rm3p7 :=
  passed ok7 (by decide) (f:=0x104) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p7
#print axioms A366724.Bay.Cycle.vrm3p7
