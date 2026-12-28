import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass0 : check 50000 list 0 1000=true := by decide +kernel
theorem pass1000 : check 50000 list 1000 1000=true := by decide +kernel
theorem pass2000 : check 50000 list 2000 1000=true := by decide +kernel
theorem pass3000 : check 50000 list 3000 1000=true := by decide +kernel
theorem pass4000 : check 50000 list 4000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass0
#print axioms A366724.Filters.pass1000
#print axioms A366724.Filters.pass2000
#print axioms A366724.Filters.pass3000
#print axioms A366724.Filters.pass4000
