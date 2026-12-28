import CycleCell
import CycleG43
namespace A366724.Bay.Cycle

local instance chk83 : Fact (Nat.Prime 83) := ⟨by norm_num⟩

def rW2p83 : Rule := ⟨g83.g,0xa3057f589f97bfbfea978c⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p83 : Fits Goal.date 2 rW2p83 :=
  passed ok83 (by decide) (f:=0xa3057f589f97bfbfea978c) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p83
