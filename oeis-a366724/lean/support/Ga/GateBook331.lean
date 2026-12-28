import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page331 : ℕ := 0x4c2f373575a11ec3c2f19089122c02212046a0a42c8b924943d3197997880a3190a2967508a4872af5903002aabd4c844c55f3a01b4c664d098c9ca196153029bb69610421ec3427c2bc7c22600296532eeab8c9a020032e05428b1ba931205daea5705e8c3c881b99ce62349a40c621bb1c285083450a2120934c890c65a476aa0920e1ac219b62ea24410419190ad300994b23948a7b0946aaa0061a2592f46345935170532680800cb8150a2c6ea4c48176ba95c17a30f2206e673988d269031886ec70a1420d142884824d3224319691daa8248386b0866d8ba891041064642b4c02652c8e5229ec251aaa801868964bd18d164d45c1530bcdcd5d6847b0f0bc6422448b00884811a8290b22e49250f4c65e65e2028c6428a59d422921cabd640c00aaaf532113157ce806d319934263272865854c0a6eda5841087b0d09f0af1f089800a594cbbaae
def roots331 : Roots := [(214, 195)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p0 : sweep 331 page331 roots331 0 41=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p1 : sweep 331 page331 roots331 41 41=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p2 : sweep 331 page331 roots331 82 42=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p3 : sweep 331 page331 roots331 124 41=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p4 : sweep 331 page331 roots331 165 41=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p5 : sweep 331 page331 roots331 206 42=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p6 : sweep 331 page331 roots331 248 41=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone331p7 : sweep 331 page331 roots331 289 42=true := by decide +kernel

theorem book331 : Book 331 page331 :=
  success (combine (k:=331) (combine (k:=165) (combine (k:=82) (check_zone zone331p0) (check_zone zone331p1) (by decide) (by decide)) (combine (k:=83) (check_zone zone331p2) (check_zone zone331p3) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=166) (combine (k:=83) (check_zone zone331p4) (check_zone zone331p5) (by decide) (by decide)) (combine (k:=83) (check_zone zone331p6) (check_zone zone331p7) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=214) (t:=195) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 331))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book331
