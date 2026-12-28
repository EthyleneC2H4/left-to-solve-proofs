import BayLocal
import BayData8
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok8 : hits8.all (filterRow 8)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok8

