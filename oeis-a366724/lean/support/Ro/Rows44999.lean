import SieveTable
namespace A366724.Filters
section
set_option maxHeartbeats 100000000
set_option maxRecDepth 36000
theorem pass40000 : check 50000 list 40000 1000=true := by decide +kernel
theorem pass41000 : check 50000 list 41000 1000=true := by decide +kernel
theorem pass42000 : check 50000 list 42000 1000=true := by decide +kernel
theorem pass43000 : check 50000 list 43000 1000=true := by decide +kernel
theorem pass44000 : check 50000 list 44000 1000=true := by decide +kernel
end
end A366724.Filters
#print axioms A366724.Filters.pass40000
#print axioms A366724.Filters.pass41000
#print axioms A366724.Filters.pass42000
#print axioms A366724.Filters.pass43000
#print axioms A366724.Filters.pass44000
