import ScopeMasks
namespace A366724.Bay.Scope

set_option maxRecDepth 64000 in
set_option maxHeartbeats 15000000 in
theorem otherSide : (right 10 goal other).all (fits atlas false)=true := by decide +kernel

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.otherSide

