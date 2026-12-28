import ArkLocal
import ArkData15
namespace A366724.Ark
set_option maxRecDepth 20000 in
set_option maxHeartbeats 8000000 in
theorem ruled15 : hits15.all (denied 15)=true := by decide +kernel
end A366724.Ark
#print axioms A366724.Ark.ruled15
