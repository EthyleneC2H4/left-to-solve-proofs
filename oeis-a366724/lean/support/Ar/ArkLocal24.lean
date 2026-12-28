import ArkLocal
import ArkData24
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled24 : hits24.all (denied 24)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled24
