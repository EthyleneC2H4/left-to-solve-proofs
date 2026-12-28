import CycleCell
import CycleG11
namespace A366724.Bay.Cycle

local instance chk101 : Fact (Nat.Prime 101) := ⟨by norm_num⟩

def rW5p101 : Rule := ⟨g101.g,0xa0000302010235c0000480104⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p101 : Fits Goal.date 5 rW5p101 :=
  passed ok101 (by decide) (f:=0xa0000302010235c0000480104) (by decide +kernel)

def rm5p101 : Rule := ⟨g101.g,0x7028349010102102841800a4⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p101 : Fits (Goal.line 0 1 0) 5 rm5p101 :=
  passed ok101 (by decide) (f:=0x7028349010102102841800a4) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p101
#print axioms A366724.Bay.Cycle.vrm5p101
