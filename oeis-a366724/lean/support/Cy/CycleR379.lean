import CycleCell
import CycleG283
namespace A366724.Bay.Cycle

local instance chk379 : Fact (Nat.Prime 379) := ⟨by norm_num⟩

def rB3p379 : Rule := ⟨g379.g,0x3e281b480b651fa060843908008a0b12e300628300ca⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p379 : Fits (Goal.line 1 5 0) 3 rB3p379 :=
  passed ok379 (by decide) (f:=0x3e281b480b651fa060843908008a0b12e300628300ca) (by decide +kernel)

def rC3p379 : Rule := ⟨g379.g,0x13ad28640198d5696c0072e0de412065278043da00200⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrC3p379 : Fits (Goal.line 1 7 0) 3 rC3p379 :=
  passed ok379 (by decide) (f:=0x13ad28640198d5696c0072e0de412065278043da00200) (by decide +kernel)

def rW3p379 : Rule := ⟨g379.g,0x952302e9da52d28db082009429876a5019a5028413144⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW3p379 : Fits Goal.date 3 rW3p379 :=
  passed ok379 (by decide) (f:=0x952302e9da52d28db082009429876a5019a5028413144) (by decide +kernel)

def rm3p379 : Rule := ⟨g379.g,0xc40d54845387d40bca0a921c5e8d644540018cb889a28⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p379 : Fits (Goal.line 0 1 0) 3 rm3p379 :=
  passed ok379 (by decide) (f:=0xc40d54845387d40bca0a921c5e8d644540018cb889a28) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p379
#print axioms A366724.Bay.Cycle.vrC3p379
#print axioms A366724.Bay.Cycle.vrW3p379
#print axioms A366724.Bay.Cycle.vrm3p379
