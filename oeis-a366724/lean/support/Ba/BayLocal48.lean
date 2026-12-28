import BayLocal
import BayData48
namespace A366724.Bay
set_option maxRecDepth 30000 in
set_option maxHeartbeats 18000000 in
theorem ok48 : hits48.all (filterRow 48)=true := by decide +kernel
end A366724.Bay
#print axioms A366724.Bay.ok48

