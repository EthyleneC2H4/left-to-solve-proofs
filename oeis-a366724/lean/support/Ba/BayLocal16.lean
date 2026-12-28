import BayLocal
import BayData16
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok16 : hits16.all (filterRow 16)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok16

