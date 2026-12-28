import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk5 : Fact (Nat.Prime 5) := ⟨by norm_num⟩

def rB2p5 : Rule := ⟨g5.g,0x2c⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB2p5 : Fits (Goal.line 1 5 0) 2 rB2p5 :=
  passed ok5 (by decide) (f:=0x2c) (by decide +kernel)

def rW2p5 : Rule := ⟨g5.g,0x2c⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p5 : Fits Goal.date 2 rW2p5 :=
  passed ok5 (by decide) (f:=0x2c) (by decide +kernel)

def rW3p5 : Rule := ⟨g5.g,0x2f⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p5 : Fits Goal.date 3 rW3p5 :=
  passed ok5 (by decide) (f:=0x2f) (by decide +kernel)

def rm5p5 : Rule := ⟨g5.g,0x2f⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p5 : Fits (Goal.line 0 1 0) 5 rm5p5 :=
  passed ok5 (by decide) (f:=0x2f) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB2p5
#print axioms A366724.Bay.Cycle.vrW2p5
#print axioms A366724.Bay.Cycle.vrW3p5
#print axioms A366724.Bay.Cycle.vrm5p5
