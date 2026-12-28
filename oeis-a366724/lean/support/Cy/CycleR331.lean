import CycleCell
import CycleG331
namespace A366724.Bay.Cycle

local instance chk331 : Fact (Nat.Prime 331) := ⟨by norm_num⟩

def rW5p331 : Rule := ⟨g331.g,0xa50040214440408100802040c2c022080c0004e5008000208008000100008c00504000030828021811410⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrW5p331 : Fits Goal.date 5 rW5p331 :=
  passed ok331 (by decide) (f:=0xa50040214440408100802040c2c022080c0004e5008000208008000100008c00504000030828021811410) (by decide +kernel)

def rm5p331 : Rule := ⟨g331.g,0xe9e1102440407800088445009002005a280080410ab2004100000080c84d14c0000044899d905a008902⟩
set_option maxRecDepth 24000 in
set_option maxHeartbeats 30000000 in
theorem vrm5p331 : Fits (Goal.line 0 1 0) 5 rm5p331 :=
  passed ok331 (by decide) (f:=0xe9e1102440407800088445009002005a280080410ab2004100000080c84d14c0000044899d905a008902) (by decide +kernel)

end A366724.Bay.Cycle

#print axioms A366724.Bay.Cycle.vrW5p331
#print axioms A366724.Bay.Cycle.vrm5p331
