import CycleCell
import CycleG331
namespace A366724.Bay.Cycle

local instance chk521 : Fact (Nat.Prime 521) := ⟨by norm_num⟩

def rW5p521 : Rule := ⟨g521.g,0x100101480011404065⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p521 : Fits Goal.date 5 rW5p521 :=
  passed ok521 (by decide) (f:=0x100101480011404065) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p521
