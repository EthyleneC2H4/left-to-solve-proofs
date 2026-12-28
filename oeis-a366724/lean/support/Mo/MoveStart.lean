import MoveSmall
namespace A366724.Moving.Short
set_option maxRecDepth 8000 in
set_option maxHeartbeats 12000000 in
theorem first : row 100 2 1024 = true := by decide +kernel
end A366724.Moving.Short
#print axioms A366724.Moving.Short.first
