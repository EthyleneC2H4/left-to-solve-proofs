import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk103 : Fact (Nat.Prime 103) := ⟨by norm_num⟩

def rB3p103 : Rule := ⟨g103.g,0x905⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p103 : Fits (Goal.line 1 5 0) 3 rB3p103 :=
  passed ok103 (by decide) (f:=0x905) (by decide +kernel)

def rC3p103 : Rule := ⟨g103.g,0x3201⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p103 : Fits (Goal.line 1 7 0) 3 rC3p103 :=
  passed ok103 (by decide) (f:=0x3201) (by decide +kernel)

def rW2p103 : Rule := ⟨g103.g,0x313b⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p103 : Fits Goal.date 2 rW2p103 :=
  passed ok103 (by decide) (f:=0x313b) (by decide +kernel)

def rW3p103 : Rule := ⟨g103.g,0x32⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p103 : Fits Goal.date 3 rW3p103 :=
  passed ok103 (by decide) (f:=0x32) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p103
#print axioms A366724.Bay.Cycle.vrC3p103
#print axioms A366724.Bay.Cycle.vrW2p103
#print axioms A366724.Bay.Cycle.vrW3p103
