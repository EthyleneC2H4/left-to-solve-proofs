import BayLocal
import BayData4
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok4 : hits4.all (filterRow 4)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok4

