import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk139 : Fact (Nat.Prime 139) := ⟨by norm_num⟩

def rB3p139 : Rule := ⟨g139.g,0x2541c8918044c001c142050a5a4c71040⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p139 : Fits (Goal.line 1 5 0) 3 rB3p139 :=
  passed ok139 (by decide) (f:=0x2541c8918044c001c142050a5a4c71040) (by decide +kernel)

def rW2p139 : Rule := ⟨g139.g,0x6849337d6a776750eac74c6e6b19234c8⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p139 : Fits Goal.date 2 rW2p139 :=
  passed ok139 (by decide) (f:=0x6849337d6a776750eac74c6e6b19234c8) (by decide +kernel)

def rm3p139 : Rule := ⟨g139.g,0x149cc04982bd4112f22c89b1725902208⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p139 : Fits (Goal.line 0 1 0) 3 rm3p139 :=
  passed ok139 (by decide) (f:=0x149cc04982bd4112f22c89b1725902208) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p139
#print axioms A366724.Bay.Cycle.vrW2p139
#print axioms A366724.Bay.Cycle.vrm3p139
