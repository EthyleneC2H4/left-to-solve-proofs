import CycleCell
import CycleG151
namespace A366724.Bay.Cycle

local instance chk277 : Fact (Nat.Prime 277) := ⟨by norm_num⟩

def rB3p277 : Rule := ⟨g277.g,0x864a800d08cd06060ab912⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p277 : Fits (Goal.line 1 5 0) 3 rB3p277 :=
  passed ok277 (by decide) (f:=0x864a800d08cd06060ab912) (by decide +kernel)

def rC3p277 : Rule := ⟨g277.g,0x100292c84639060860e03e0⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p277 : Fits (Goal.line 1 7 0) 3 rC3p277 :=
  passed ok277 (by decide) (f:=0x100292c84639060860e03e0) (by decide +kernel)

def rW3p277 : Rule := ⟨g277.g,0x3100715800d8513206895b6⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p277 : Fits Goal.date 3 rW3p277 :=
  passed ok277 (by decide) (f:=0x3100715800d8513206895b6) (by decide +kernel)

def rm3p277 : Rule := ⟨g277.g,0x2900442a46190e54a80d46a⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p277 : Fits (Goal.line 0 1 0) 3 rm3p277 :=
  passed ok277 (by decide) (f:=0x2900442a46190e54a80d46a) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p277
#print axioms A366724.Bay.Cycle.vrC3p277
#print axioms A366724.Bay.Cycle.vrW3p277
#print axioms A366724.Bay.Cycle.vrm3p277
