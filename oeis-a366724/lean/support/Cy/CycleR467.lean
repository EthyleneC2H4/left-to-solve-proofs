import CycleCell
import CycleG467
namespace A366724.Bay.Cycle

local instance chk467 : Fact (Nat.Prime 467) := ⟨by norm_num⟩

def rW2p467 : Rule := ⟨g467.g,0x478863962dae508f60b0aa08428d4597b804729fa59b5cb5a3ab6dd6fa5a06b205683f44a524fbe7e099c738426135331e28e1ee1c56⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p467 : Fits Goal.date 2 rW2p467 :=
  passed ok467 (by decide) (f:=0x478863962dae508f60b0aa08428d4597b804729fa59b5cb5a3ab6dd6fa5a06b205683f44a524fbe7e099c738426135331e28e1ee1c56) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p467
