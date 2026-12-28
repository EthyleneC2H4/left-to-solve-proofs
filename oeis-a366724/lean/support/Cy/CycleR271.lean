import CycleCell
import CycleG197
namespace A366724.Bay.Cycle

local instance chk271 : Fact (Nat.Prime 271) := ⟨by norm_num⟩

def rC3p271 : Rule := ⟨g271.g,0xc622914c9818e10cd081f9085a4048074c3094c46845754005c83bc8c8040201006c407203b⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p271 : Fits (Goal.line 1 7 0) 3 rC3p271 :=
  passed ok271 (by decide) (f:=0xc622914c9818e10cd081f9085a4048074c3094c46845754005c83bc8c8040201006c407203b) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrC3p271
