import BayLocal
import BayData3
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok3 : hits3.all (filterRow 3)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok3

