import CycleCell
import CycleG43
namespace A366724.Bay.Cycle

local instance chk43 : Fact (Nat.Prime 43) := ⟨by norm_num⟩

def rC3p43 : Rule := ⟨g43.g,0x602f04⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p43 : Fits (Goal.line 1 7 0) 3 rC3p43 :=
  passed ok43 (by decide) (f:=0x602f04) (by decide +kernel)

def rW2p43 : Rule := ⟨g43.g,0x19c95dc⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p43 : Fits Goal.date 2 rW2p43 :=
  passed ok43 (by decide) (f:=0x19c95dc) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrC3p43
#print axioms A366724.Bay.Cycle.vrW2p43
