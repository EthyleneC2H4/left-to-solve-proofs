import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass45000 : check 50000 list 45000 1000=true := by decide +kernel
theorem pass46000 : check 50000 list 46000 1000=true := by decide +kernel
theorem pass47000 : check 50000 list 47000 1000=true := by decide +kernel
theorem pass48000 : check 50000 list 48000 1000=true := by decide +kernel
theorem pass49000 : check 50000 list 49000 1000=true := by decide +kernel
theorem pass50000 : check 50000 list 50000 1=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass45000
#print axioms A366724.Filters.pass46000
#print axioms A366724.Filters.pass47000
#print axioms A366724.Filters.pass48000
#print axioms A366724.Filters.pass49000
#print axioms A366724.Filters.pass50000
