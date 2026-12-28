import CycleCell
import CycleG283
namespace A366724.Bay.Cycle

local instance chk283 : Fact (Nat.Prime 283) := ⟨by norm_num⟩

def rB3p283 : Rule := ⟨g283.g,0x210d488c0641b8053256a14406400259004⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p283 : Fits (Goal.line 1 5 0) 3 rB3p283 :=
  passed ok283 (by decide) (f:=0x210d488c0641b8053256a14406400259004) (by decide +kernel)

def rC3p283 : Rule := ⟨g283.g,0x50060c02020148c107fc57446480852800⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p283 : Fits (Goal.line 1 7 0) 3 rC3p283 :=
  passed ok283 (by decide) (f:=0x50060c02020148c107fc57446480852800) (by decide +kernel)

def rm3p283 : Rule := ⟨g283.g,0xe81541c0082250c4a601c0483a889c02814⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p283 : Fits (Goal.line 0 1 0) 3 rm3p283 :=
  passed ok283 (by decide) (f:=0xe81541c0082250c4a601c0483a889c02814) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p283
#print axioms A366724.Bay.Cycle.vrC3p283
#print axioms A366724.Bay.Cycle.vrm3p283
