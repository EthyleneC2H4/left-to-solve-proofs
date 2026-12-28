import BayLocal
import BayData1
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok1 : hits1.all (filterRow 1)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok1

