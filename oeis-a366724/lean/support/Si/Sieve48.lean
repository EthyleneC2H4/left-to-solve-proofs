import SieveDefs
namespace A366724.Filters
set_option maxHeartbeats 10000000 in
set_option maxRecDepth 20000 in
theorem small : sweep 48 moduli 0 49=true := by decide +kernel
end A366724.Filters
#print axioms A366724.Filters.small
