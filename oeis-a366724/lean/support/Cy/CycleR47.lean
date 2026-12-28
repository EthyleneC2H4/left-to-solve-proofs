import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk47 : Fact (Nat.Prime 47) := ⟨by norm_num⟩

def rA2p47 : Rule := ⟨g47.g,0x0⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrA2p47 : Fits (Goal.line 1 1 0) 2 rA2p47 :=
  passed ok47 (by decide) (f:=0x0) (by decide +kernel)

def rW2p47 : Rule := ⟨g47.g,0x1b⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p47 : Fits Goal.date 2 rW2p47 :=
  passed ok47 (by decide) (f:=0x1b) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrA2p47
#print axioms A366724.Bay.Cycle.vrW2p47
