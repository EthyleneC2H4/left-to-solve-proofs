import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk19 : Fact (Nat.Prime 19) := ⟨by norm_num⟩

def rA3p19 : Rule := ⟨g19.g,0x0⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrA3p19 : Fits (Goal.line 1 1 0) 3 rA3p19 :=
  passed ok19 (by decide) (f:=0x0) (by decide +kernel)

def rB3p19 : Rule := ⟨g19.g,0x6⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p19 : Fits (Goal.line 1 5 0) 3 rB3p19 :=
  passed ok19 (by decide) (f:=0x6) (by decide +kernel)

def rC3p19 : Rule := ⟨g19.g,0x6⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p19 : Fits (Goal.line 1 7 0) 3 rC3p19 :=
  passed ok19 (by decide) (f:=0x6) (by decide +kernel)

def rW2p19 : Rule := ⟨g19.g,0x6⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p19 : Fits Goal.date 2 rW2p19 :=
  passed ok19 (by decide) (f:=0x6) (by decide +kernel)

def rW3p19 : Rule := ⟨g19.g,0x9⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p19 : Fits Goal.date 3 rW3p19 :=
  passed ok19 (by decide) (f:=0x9) (by decide +kernel)

def rm3p19 : Rule := ⟨g19.g,0xa⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p19 : Fits (Goal.line 0 1 0) 3 rm3p19 :=
  passed ok19 (by decide) (f:=0xa) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrA3p19
#print axioms A366724.Bay.Cycle.vrB3p19
#print axioms A366724.Bay.Cycle.vrC3p19
#print axioms A366724.Bay.Cycle.vrW2p19
#print axioms A366724.Bay.Cycle.vrW3p19
#print axioms A366724.Bay.Cycle.vrm3p19
