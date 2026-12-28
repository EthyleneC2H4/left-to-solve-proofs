import CycleCell
import CycleG43
namespace A366724.Bay.Cycle

local instance chk137 : Fact (Nat.Prime 137) := ⟨by norm_num⟩

def rW2p137 : Rule := ⟨g137.g,0xd5d8cb⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p137 : Fits Goal.date 2 rW2p137 :=
  passed ok137 (by decide) (f:=0xd5d8cb) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p137
