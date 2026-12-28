import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk13 : Fact (Nat.Prime 13) := ⟨by norm_num⟩

def rB3p13 : Rule := ⟨g13.g,0xc22⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p13 : Fits (Goal.line 1 5 0) 3 rB3p13 :=
  passed ok13 (by decide) (f:=0xc22) (by decide +kernel)

def rC3p13 : Rule := ⟨g13.g,0x138⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p13 : Fits (Goal.line 1 7 0) 3 rC3p13 :=
  passed ok13 (by decide) (f:=0x138) (by decide +kernel)

def rW2p13 : Rule := ⟨g13.g,0xf22⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p13 : Fits Goal.date 2 rW2p13 :=
  passed ok13 (by decide) (f:=0xf22) (by decide +kernel)

def rW3p13 : Rule := ⟨g13.g,0x6c1⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p13 : Fits Goal.date 3 rW3p13 :=
  passed ok13 (by decide) (f:=0x6c1) (by decide +kernel)

def rm3p13 : Rule := ⟨g13.g,0x600⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p13 : Fits (Goal.line 0 1 0) 3 rm3p13 :=
  passed ok13 (by decide) (f:=0x600) (by decide +kernel)

def rm5p13 : Rule := ⟨g13.g,0xffb⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p13 : Fits (Goal.line 0 1 0) 5 rm5p13 :=
  passed ok13 (by decide) (f:=0xffb) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p13
#print axioms A366724.Bay.Cycle.vrC3p13
#print axioms A366724.Bay.Cycle.vrW2p13
#print axioms A366724.Bay.Cycle.vrW3p13
#print axioms A366724.Bay.Cycle.vrm3p13
#print axioms A366724.Bay.Cycle.vrm5p13
