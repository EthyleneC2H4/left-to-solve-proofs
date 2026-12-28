import CycleCell
import CycleG4519
namespace A366724.Bay.Cycle

local instance chk4519 : Fact (Nat.Prime 4519) := ⟨by norm_num⟩

def rB3p4519 : Rule := ⟨g4519.g,0x205340a2088051212ebc04d1265b021dc09d738c184c04524a230858fe000c2ad001c6881fa1d581111a0d50c2a5f024c00bc508b54a03906⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p4519 : Fits (Goal.line 1 5 0) 3 rB3p4519 :=
  passed ok4519 (by decide) (f:=0x205340a2088051212ebc04d1265b021dc09d738c184c04524a230858fe000c2ad001c6881fa1d581111a0d50c2a5f024c00bc508b54a03906) (by decide +kernel)

def rW2p4519 : Rule := ⟨g4519.g,0x34de8ba3352184fef09ec6937a7d20d82e0295f9a588046e72d3c83de13af0fca510a1bd66fcc86443c957afcbe88d03dd8f81ac430f9519f⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p4519 : Fits Goal.date 2 rW2p4519 :=
  passed ok4519 (by decide) (f:=0x34de8ba3352184fef09ec6937a7d20d82e0295f9a588046e72d3c83de13af0fca510a1bd66fcc86443c957afcbe88d03dd8f81ac430f9519f) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p4519
#print axioms A366724.Bay.Cycle.vrW2p4519
