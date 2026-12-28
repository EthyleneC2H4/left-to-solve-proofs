import CycleCell
import CycleG5
namespace A366724.Bay.Cycle

local instance chk31 : Fact (Nat.Prime 31) := ⟨by norm_num⟩

def rB3p31 : Rule := ⟨g31.g,0x31110c0e2⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p31 : Fits (Goal.line 1 5 0) 3 rB3p31 :=
  passed ok31 (by decide) (f:=0x31110c0e2) (by decide +kernel)

def rC3p31 : Rule := ⟨g31.g,0x900c3510⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p31 : Fits (Goal.line 1 7 0) 3 rC3p31 :=
  passed ok31 (by decide) (f:=0x900c3510) (by decide +kernel)

def rW2p31 : Rule := ⟨g31.g,0x4ed5cab6f⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p31 : Fits Goal.date 2 rW2p31 :=
  passed ok31 (by decide) (f:=0x4ed5cab6f) (by decide +kernel)

def rW3p31 : Rule := ⟨g31.g,0x90005c020⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p31 : Fits Goal.date 3 rW3p31 :=
  passed ok31 (by decide) (f:=0x90005c020) (by decide +kernel)

def rW5p31 : Rule := ⟨g31.g,0x408030000⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p31 : Fits Goal.date 5 rW5p31 :=
  passed ok31 (by decide) (f:=0x408030000) (by decide +kernel)

def rm3p31 : Rule := ⟨g31.g,0x821806c02⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p31 : Fits (Goal.line 0 1 0) 3 rm3p31 :=
  passed ok31 (by decide) (f:=0x821806c02) (by decide +kernel)

def rm5p31 : Rule := ⟨g31.g,0x16040420⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p31 : Fits (Goal.line 0 1 0) 5 rm5p31 :=
  passed ok31 (by decide) (f:=0x16040420) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p31
#print axioms A366724.Bay.Cycle.vrC3p31
#print axioms A366724.Bay.Cycle.vrW2p31
#print axioms A366724.Bay.Cycle.vrW3p31
#print axioms A366724.Bay.Cycle.vrW5p31
#print axioms A366724.Bay.Cycle.vrm3p31
#print axioms A366724.Bay.Cycle.vrm5p31
