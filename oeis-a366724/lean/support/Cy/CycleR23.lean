import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk23 : Fact (Nat.Prime 23) := ⟨by norm_num⟩

def rB2p23 : Rule := ⟨g23.g,0x1⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB2p23 : Fits (Goal.line 1 5 0) 2 rB2p23 :=
  passed ok23 (by decide) (f:=0x1) (by decide +kernel)

def rW2p23 : Rule := ⟨g23.g,0x1f⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p23 : Fits Goal.date 2 rW2p23 :=
  passed ok23 (by decide) (f:=0x1f) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB2p23
#print axioms A366724.Bay.Cycle.vrW2p23
