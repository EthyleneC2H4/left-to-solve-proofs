import CycleCell
import CycleG383
namespace A366724.Bay.Cycle

local instance chk383 : Fact (Nat.Prime 383) := ⟨by norm_num⟩

def rW2p383 : Rule := ⟨g383.g,0x1bef2ca4e542277cd925c44a76cbca816b58d3a3220471df467ff5ecfec2eefb02e9c53eb1c324edc73f1fe846a7ea415⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p383 : Fits Goal.date 2 rW2p383 :=
  passed ok383 (by decide) (f:=0x1bef2ca4e542277cd925c44a76cbca816b58d3a3220471df467ff5ecfec2eefb02e9c53eb1c324edc73f1fe846a7ea415) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p383
