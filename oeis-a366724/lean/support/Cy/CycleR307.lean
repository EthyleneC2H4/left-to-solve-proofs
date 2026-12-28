import CycleCell
import CycleG307
namespace A366724.Bay.Cycle

local instance chk307 : Fact (Nat.Prime 307) := ⟨by norm_num⟩

def rC3p307 : Rule := ⟨g307.g,0x820c03804e581cf74865848a2059a86c88281a408441995890901814002792020211880122b⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p307 : Fits (Goal.line 1 7 0) 3 rC3p307 :=
  passed ok307 (by decide) (f:=0x820c03804e581cf74865848a2059a86c88281a408441995890901814002792020211880122b) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrC3p307
