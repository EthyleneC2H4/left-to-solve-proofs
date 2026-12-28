import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk61 : Fact (Nat.Prime 61) := ⟨by norm_num⟩

def rB3p61 : Rule := ⟨g61.g,0x20111aa0404580d07⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p61 : Fits (Goal.line 1 5 0) 3 rB3p61 :=
  passed ok61 (by decide) (f:=0x20111aa0404580d07) (by decide +kernel)

def rW5p61 : Rule := ⟨g61.g,0x250005280c0c040⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p61 : Fits Goal.date 5 rW5p61 :=
  passed ok61 (by decide) (f:=0x250005280c0c040) (by decide +kernel)

def rm3p61 : Rule := ⟨g61.g,0x41c2890dc212e86d⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p61 : Fits (Goal.line 0 1 0) 3 rm3p61 :=
  passed ok61 (by decide) (f:=0x41c2890dc212e86d) (by decide +kernel)

def rm5p61 : Rule := ⟨g61.g,0x12200082412044400⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p61 : Fits (Goal.line 0 1 0) 5 rm5p61 :=
  passed ok61 (by decide) (f:=0x12200082412044400) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p61
#print axioms A366724.Bay.Cycle.vrW5p61
#print axioms A366724.Bay.Cycle.vrm3p61
#print axioms A366724.Bay.Cycle.vrm5p61
