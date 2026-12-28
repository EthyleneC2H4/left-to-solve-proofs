import BayLocal
import BayData12
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok12 : hits12.all (filterRow 12)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok12

