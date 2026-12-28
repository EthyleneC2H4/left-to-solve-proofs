import ScopeMasks
namespace A366724.Bay.Scope

set_option maxRecDepth 64000 in
set_option maxHeartbeats 15000000 in
theorem oneSide : (left 10 start).all (fits atlas true)=true := by decide +kernel

end A366724.Bay.Scope
#print axioms A366724.Bay.Scope.oneSide

