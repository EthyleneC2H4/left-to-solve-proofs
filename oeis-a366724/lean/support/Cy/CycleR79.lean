import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk79 : Fact (Nat.Prime 79) := ⟨by norm_num⟩

def rB3p79 : Rule := ⟨g79.g,0x8603cd8862687012⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p79 : Fits (Goal.line 1 5 0) 3 rB3p79 :=
  passed ok79 (by decide) (f:=0x8603cd8862687012) (by decide +kernel)

def rC3p79 : Rule := ⟨g79.g,0x18f181198a5809bd02⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p79 : Fits (Goal.line 1 7 0) 3 rC3p79 :=
  passed ok79 (by decide) (f:=0x18f181198a5809bd02) (by decide +kernel)

def rW2p79 : Rule := ⟨g79.g,0x2e4e5f8c762bfbdc05⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p79 : Fits Goal.date 2 rW2p79 :=
  passed ok79 (by decide) (f:=0x2e4e5f8c762bfbdc05) (by decide +kernel)

def rW3p79 : Rule := ⟨g79.g,0x200847268000b0207⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p79 : Fits Goal.date 3 rW3p79 :=
  passed ok79 (by decide) (f:=0x200847268000b0207) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p79
#print axioms A366724.Bay.Cycle.vrC3p79
#print axioms A366724.Bay.Cycle.vrW2p79
#print axioms A366724.Bay.Cycle.vrW3p79
