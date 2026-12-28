import GateArchive
namespace A366724.Bay.Check
set_option maxRecDepth 20000 in
set_option maxHeartbeats 3000000 in
def dataz085 : List ℕ := [
  0x1468330051a0d174335c22f5818f621b048912245028d80016739028004ce0a3600059ce46c001339981400267,2,5,2,3,2,23,2]
set_option maxRecDepth 60000 in
set_option maxHeartbeats 75000000 in
theorem exactz085 : batch files0 bank 39623 dataz085=true := by decide +kernel
theorem bandz085 : Range 39623 8 := batch_sound ready0 exactz085 (by decide +kernel)
end A366724.Bay.Check
#print axioms A366724.Bay.Check.bandz085
