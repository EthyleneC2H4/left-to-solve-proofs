import CycleCell
import CycleG11
namespace A366724.Bay.Cycle

local instance chk191 : Fact (Nat.Prime 191) := ⟨by norm_num⟩

def rW5p191 : Rule := ⟨g191.g,0x1018850550400c000104f0212⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p191 : Fits Goal.date 5 rW5p191 :=
  passed ok191 (by decide) (f:=0x1018850550400c000104f0212) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p191
