import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass30000 : check 50000 list 30000 1000=true := by decide +kernel
theorem pass31000 : check 50000 list 31000 1000=true := by decide +kernel
theorem pass32000 : check 50000 list 32000 1000=true := by decide +kernel
theorem pass33000 : check 50000 list 33000 1000=true := by decide +kernel
theorem pass34000 : check 50000 list 34000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass30000
#print axioms A366724.Filters.pass31000
#print axioms A366724.Filters.pass32000
#print axioms A366724.Filters.pass33000
#print axioms A366724.Filters.pass34000
