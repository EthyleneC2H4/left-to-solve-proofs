import CycleCell
import CycleG487
namespace A366724.Bay.Cycle

local instance chk487 : Fact (Nat.Prime 487) := ⟨by norm_num⟩

def rW2p487 : Rule := ⟨g487.g,0x5a1359be06769bc4b02c73379ed49a0efca7161d62242a92acc8b043efefe1ddceb965cd1de17109a58fac5562a7d9ca6a98164463caea979cb81c5⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p487 : Fits Goal.date 2 rW2p487 :=
  passed ok487 (by decide) (f:=0x5a1359be06769bc4b02c73379ed49a0efca7161d62242a92acc8b043efefe1ddceb965cd1de17109a58fac5562a7d9ca6a98164463caea979cb81c5) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p487
