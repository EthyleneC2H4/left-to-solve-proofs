import CycleCell
import CycleG11
namespace A366724.Bay.Cycle

local instance chk11 : Fact (Nat.Prime 11) := ⟨by norm_num⟩

def rW5p11 : Rule := ⟨g11.g,0x1738⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p11 : Fits Goal.date 5 rW5p11 :=
  passed ok11 (by decide) (f:=0x1738) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p11
