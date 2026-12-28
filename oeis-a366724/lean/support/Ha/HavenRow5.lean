import HavenRow1
namespace A366724.Haven

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a5k1 : certify 5 1=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a5k2 : certify 5 2=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a5k3 : certify 5 3=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a5k6 : certify 5 6=true := by decide +kernel

end A366724.Haven
#print axioms A366724.Haven.a5k6

