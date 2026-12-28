import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass5000 : check 50000 list 5000 1000=true := by decide +kernel
theorem pass6000 : check 50000 list 6000 1000=true := by decide +kernel
theorem pass7000 : check 50000 list 7000 1000=true := by decide +kernel
theorem pass8000 : check 50000 list 8000 1000=true := by decide +kernel
theorem pass9000 : check 50000 list 9000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass5000
#print axioms A366724.Filters.pass6000
#print axioms A366724.Filters.pass7000
#print axioms A366724.Filters.pass8000
#print axioms A366724.Filters.pass9000
