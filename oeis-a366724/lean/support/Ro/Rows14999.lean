import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass10000 : check 50000 list 10000 1000=true := by decide +kernel
theorem pass11000 : check 50000 list 11000 1000=true := by decide +kernel
theorem pass12000 : check 50000 list 12000 1000=true := by decide +kernel
theorem pass13000 : check 50000 list 13000 1000=true := by decide +kernel
theorem pass14000 : check 50000 list 14000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass10000
#print axioms A366724.Filters.pass11000
#print axioms A366724.Filters.pass12000
#print axioms A366724.Filters.pass13000
#print axioms A366724.Filters.pass14000
