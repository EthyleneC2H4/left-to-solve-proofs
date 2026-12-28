import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass20000 : check 50000 list 20000 1000=true := by decide +kernel
theorem pass21000 : check 50000 list 21000 1000=true := by decide +kernel
theorem pass22000 : check 50000 list 22000 1000=true := by decide +kernel
theorem pass23000 : check 50000 list 23000 1000=true := by decide +kernel
theorem pass24000 : check 50000 list 24000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass20000
#print axioms A366724.Filters.pass21000
#print axioms A366724.Filters.pass22000
#print axioms A366724.Filters.pass23000
#print axioms A366724.Filters.pass24000
