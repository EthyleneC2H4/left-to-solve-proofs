import CycleCell
import CycleG197
namespace A366724.Bay.Cycle

local instance chk197 : Fact (Nat.Prime 197) := ⟨by norm_num⟩

def rW2p197 : Rule := ⟨g197.g,0x368a4b0b0991f37a79ca6ae⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p197 : Fits Goal.date 2 rW2p197 :=
  passed ok197 (by decide) (f:=0x368a4b0b0991f37a79ca6ae) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p197
