import CycleCell
import CycleG43
namespace A366724.Bay.Cycle

local instance chk113 : Fact (Nat.Prime 113) := ⟨by norm_num⟩

def rW2p113 : Rule := ⟨g113.g,0x1d82580e923e3941a5270259ca5⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p113 : Fits Goal.date 2 rW2p113 :=
  passed ok113 (by decide) (f:=0x1d82580e923e3941a5270259ca5) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p113
