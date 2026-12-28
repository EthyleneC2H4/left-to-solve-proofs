import DawnGrid32
namespace A366724.Dawn.Code
set_option maxRecDepth 30000 in
set_option maxHeartbeats 8000000 in
theorem trial32from1 :
    batch grid32 32 1 1=true := by decide +kernel
end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.trial32from1
