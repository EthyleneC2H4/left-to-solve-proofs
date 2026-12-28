import CycleCell
import CycleG11
namespace A366724.Bay.Cycle

local instance chk131 : Fact (Nat.Prime 131) := ⟨by norm_num⟩

def rW5p131 : Rule := ⟨g131.g,0x280a00989⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p131 : Fits Goal.date 5 rW5p131 :=
  passed ok131 (by decide) (f:=0x280a00989) (by decide +kernel)

def rm5p131 : Rule := ⟨g131.g,0x22a004680⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p131 : Fits (Goal.line 0 1 0) 5 rm5p131 :=
  passed ok131 (by decide) (f:=0x22a004680) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p131
#print axioms A366724.Bay.Cycle.vrm5p131
