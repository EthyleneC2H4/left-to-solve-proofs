import CycleCell
import CycleG43
namespace A366724.Bay.Cycle

local instance chk173 : Fact (Nat.Prime 173) := ⟨by norm_num⟩

def rW2p173 : Rule := ⟨g173.g,0xdd5e03146ef2b571da8acf488d7aa1d66b51db3ba2⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p173 : Fits Goal.date 2 rW2p173 :=
  passed ok173 (by decide) (f:=0xdd5e03146ef2b571da8acf488d7aa1d66b51db3ba2) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p173
