import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk29 : Fact (Nat.Prime 29) := ⟨by norm_num⟩

def rW2p29 : Rule := ⟨g29.g,0x308⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p29 : Fits Goal.date 2 rW2p29 :=
  passed ok29 (by decide) (f:=0x308) (by decide +kernel)

def rW3p29 : Rule := ⟨g29.g,0x3bf⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p29 : Fits Goal.date 3 rW3p29 :=
  passed ok29 (by decide) (f:=0x3bf) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p29
#print axioms A366724.Bay.Cycle.vrW3p29
