import CycleCell
import CycleG151
namespace A366724.Bay.Cycle

local instance chk211 : Fact (Nat.Prime 211) := ⟨by norm_num⟩

def rB3p211 : Rule := ⟨g211.g,0x3094200e43221d1852e080945f515cc0db343710068c334296⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrB3p211 : Fits (Goal.line 1 5 0) 3 rB3p211 :=
  passed ok211 (by decide) (f:=0x3094200e43221d1852e080945f515cc0db343710068c334296) (by decide +kernel)

def rW5p211 : Rule := ⟨g211.g,0x26082826c300281910000180850401c8da20042280a9800110⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p211 : Fits Goal.date 5 rW5p211 :=
  passed ok211 (by decide) (f:=0x26082826c300281910000180850401c8da20042280a9800110) (by decide +kernel)

def rm3p211 : Rule := ⟨g211.g,0xab08f0aa306032828390904208000561ad3da236284441a0⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm3p211 : Fits (Goal.line 0 1 0) 3 rm3p211 :=
  passed ok211 (by decide) (f:=0xab08f0aa306032828390904208000561ad3da236284441a0) (by decide +kernel)

def rm5p211 : Rule := ⟨g211.g,0x820b6904000210640b11082001c90010042078094400b060⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p211 : Fits (Goal.line 0 1 0) 5 rm5p211 :=
  passed ok211 (by decide) (f:=0x820b6904000210640b11082001c90010042078094400b060) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrB3p211
#print axioms A366724.Bay.Cycle.vrW5p211
#print axioms A366724.Bay.Cycle.vrm3p211
#print axioms A366724.Bay.Cycle.vrm5p211
