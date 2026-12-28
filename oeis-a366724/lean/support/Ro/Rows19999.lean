import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass15000 : check 50000 list 15000 1000=true := by decide +kernel
theorem pass16000 : check 50000 list 16000 1000=true := by decide +kernel
theorem pass17000 : check 50000 list 17000 1000=true := by decide +kernel
theorem pass18000 : check 50000 list 18000 1000=true := by decide +kernel
theorem pass19000 : check 50000 list 19000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass15000
#print axioms A366724.Filters.pass16000
#print axioms A366724.Filters.pass17000
#print axioms A366724.Filters.pass18000
#print axioms A366724.Filters.pass19000
