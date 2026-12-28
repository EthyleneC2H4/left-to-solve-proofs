import CycleCell
import CycleG751
namespace A366724.Bay.Cycle

local instance chk751 : Fact (Nat.Prime 751) := ⟨by norm_num⟩

def rW2p751 : Rule := ⟨g751.g,0xbb431edff504c3baff560b94c475538259c55c9d4684ad3f189c54b9df7c48ac2359da1b6e18f116b1c966704b⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p751 : Fits Goal.date 2 rW2p751 :=
  passed ok751 (by decide) (f:=0xbb431edff504c3baff560b94c475538259c55c9d4684ad3f189c54b9df7c48ac2359da1b6e18f116b1c966704b) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p751
