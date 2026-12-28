import CycleCell
import CycleG349
namespace A366724.Bay.Cycle

local instance chk349 : Fact (Nat.Prime 349) := ⟨by norm_num⟩

def rB3p349 : Rule := ⟨g349.g,0x46811c87916588690094440574cea04442798b5216139940454a440183055cd46454aa004ac8206c0320⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p349 : Fits (Goal.line 1 5 0) 3 rB3p349 :=
  passed ok349 (by decide) (f:=0x46811c87916588690094440574cea04442798b5216139940454a440183055cd46454aa004ac8206c0320) (by decide +kernel)

def rW2p349 : Rule := ⟨g349.g,0xe88b20b7323632d4cadfd5368900d9d40e2a2cdaf2e7782699153d7eec0f601c1cfd23082dabed034a1e⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p349 : Fits Goal.date 2 rW2p349 :=
  passed ok349 (by decide) (f:=0xe88b20b7323632d4cadfd5368900d9d40e2a2cdaf2e7782699153d7eec0f601c1cfd23082dabed034a1e) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p349
#print axioms A366724.Bay.Cycle.vrW2p349
