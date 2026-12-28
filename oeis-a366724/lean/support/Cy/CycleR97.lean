import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk97 : Fact (Nat.Prime 97) := ⟨by norm_num⟩

def rB3p97 : Rule := ⟨g97.g,0x9051424904286301b4bd0⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p97 : Fits (Goal.line 1 5 0) 3 rB3p97 :=
  passed ok97 (by decide) (f:=0x9051424904286301b4bd0) (by decide +kernel)

def rC3p97 : Rule := ⟨g97.g,0x213c0704607d40bc1a582⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p97 : Fits (Goal.line 1 7 0) 3 rC3p97 :=
  passed ok97 (by decide) (f:=0x213c0704607d40bc1a582) (by decide +kernel)

def rW2p97 : Rule := ⟨g97.g,0x14ffb67de06c0688a1117⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p97 : Fits Goal.date 2 rW2p97 :=
  passed ok97 (by decide) (f:=0x14ffb67de06c0688a1117) (by decide +kernel)

def rW3p97 : Rule := ⟨g97.g,0x40a1d271208561fa03305⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p97 : Fits Goal.date 3 rW3p97 :=
  passed ok97 (by decide) (f:=0x40a1d271208561fa03305) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p97
#print axioms A366724.Bay.Cycle.vrC3p97
#print axioms A366724.Bay.Cycle.vrW2p97
#print axioms A366724.Bay.Cycle.vrW3p97
