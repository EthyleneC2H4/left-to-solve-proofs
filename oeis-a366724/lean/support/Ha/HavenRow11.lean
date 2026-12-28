import HavenRow7
namespace A366724.Haven

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a11k1 : certify 11 1=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a11k2 : certify 11 2=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a11k3 : certify 11 3=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a11k6 : certify 11 6=true := by decide +kernel

end A366724.Haven
#print axioms A366724.Haven.a11k6

