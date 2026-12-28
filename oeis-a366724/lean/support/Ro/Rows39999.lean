import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass35000 : check 50000 list 35000 1000=true := by decide +kernel
theorem pass36000 : check 50000 list 36000 1000=true := by decide +kernel
theorem pass37000 : check 50000 list 37000 1000=true := by decide +kernel
theorem pass38000 : check 50000 list 38000 1000=true := by decide +kernel
theorem pass39000 : check 50000 list 39000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass35000
#print axioms A366724.Filters.pass36000
#print axioms A366724.Filters.pass37000
#print axioms A366724.Filters.pass38000
#print axioms A366724.Filters.pass39000
