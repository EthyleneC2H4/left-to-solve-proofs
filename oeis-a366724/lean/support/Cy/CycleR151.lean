import CycleCell
import CycleG151
namespace A366724.Bay.Cycle

local instance chk151 : Fact (Nat.Prime 151) := ⟨by norm_num⟩

def rB3p151 : Rule := ⟨g151.g,0x706e619d0015694991d141070e02001ab⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p151 : Fits (Goal.line 1 5 0) 3 rB3p151 :=
  passed ok151 (by decide) (f:=0x706e619d0015694991d141070e02001ab) (by decide +kernel)

def rW2p151 : Rule := ⟨g151.g,0x514fc34905129911f60978c5d949f4229⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW2p151 : Fits Goal.date 2 rW2p151 :=
  passed ok151 (by decide) (f:=0x514fc34905129911f60978c5d949f4229) (by decide +kernel)

def rW5p151 : Rule := ⟨g151.g,0x820804080280c00000101401004022⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p151 : Fits Goal.date 5 rW5p151 :=
  passed ok151 (by decide) (f:=0x820804080280c00000101401004022) (by decide +kernel)

def rm3p151 : Rule := ⟨g151.g,0x800442ca6204a410012984c5f86c60cf⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p151 : Fits (Goal.line 0 1 0) 3 rm3p151 :=
  passed ok151 (by decide) (f:=0x800442ca6204a410012984c5f86c60cf) (by decide +kernel)

def rm5p151 : Rule := ⟨g151.g,0x80140b402004480914300010492084000⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p151 : Fits (Goal.line 0 1 0) 5 rm5p151 :=
  passed ok151 (by decide) (f:=0x80140b402004480914300010492084000) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p151
#print axioms A366724.Bay.Cycle.vrW2p151
#print axioms A366724.Bay.Cycle.vrW5p151
#print axioms A366724.Bay.Cycle.vrm3p151
#print axioms A366724.Bay.Cycle.vrm5p151
