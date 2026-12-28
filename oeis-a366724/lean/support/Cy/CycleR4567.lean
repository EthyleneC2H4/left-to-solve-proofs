import CycleCell
import CycleG4567
namespace A366724.Bay.Cycle

local instance chk4567 : Fact (Nat.Prime 4567) := ⟨by norm_num⟩

def rW2p4567 : Rule := ⟨g4567.g,0x18c0c783daff6658fb2efabbf26a981b82753cdb89185339⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p4567 : Fits Goal.date 2 rW2p4567 :=
  passed ok4567 (by decide) (f:=0x18c0c783daff6658fb2efabbf26a981b82753cdb89185339) (by decide +kernel)

def rW3p4567 : Rule := ⟨g4567.g,0x130c3380cc846104015650550085c0a411fc2a1ad73212a8⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p4567 : Fits Goal.date 3 rW3p4567 :=
  passed ok4567 (by decide) (f:=0x130c3380cc846104015650550085c0a411fc2a1ad73212a8) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW2p4567
#print axioms A366724.Bay.Cycle.vrW3p4567
