import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass25000 : check 50000 list 25000 1000=true := by decide +kernel
theorem pass26000 : check 50000 list 26000 1000=true := by decide +kernel
theorem pass27000 : check 50000 list 27000 1000=true := by decide +kernel
theorem pass28000 : check 50000 list 28000 1000=true := by decide +kernel
theorem pass29000 : check 50000 list 29000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass25000
#print axioms A366724.Filters.pass26000
#print axioms A366724.Filters.pass27000
#print axioms A366724.Filters.pass28000
#print axioms A366724.Filters.pass29000
