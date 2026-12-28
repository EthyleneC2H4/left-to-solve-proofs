import BayLocal
import BayData24
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok24 : hits24.all (filterRow 24)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok24

