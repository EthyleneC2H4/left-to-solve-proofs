import HavenGate
namespace A366724.Haven

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a1k1 : certify 1 1=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a1k2 : certify 1 2=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a1k3 : certify 1 3=true := by decide +kernel

set_option maxRecDepth 38000 in
set_option maxHeartbeats 7700000 in
theorem a1k6 : certify 1 6=true := by decide +kernel

end A366724.Haven
#print axioms A366724.Haven.a1k6

