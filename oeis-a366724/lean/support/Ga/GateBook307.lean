import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page307 : ℕ := 0x4051152c24a9601153c896b3904b428de8a2d0b580080c36d22c153a2ae66043d8622c2594a0619085a5b00610150acc709e06b131f4f0f0eb0429fa32471328a144a0089e8f7c163b11547735014454b092a580454f225ace412d0a37a28b42d6002030db48b054e8ab99810f6188b096528186421696c01840542b31c2781ac4c7d3c3c3ac10a7e8c91c4ca2851280227a3df058ec4551dcd4325240a80901480d874803606b48887459bc0b53f978484245f9246aa3ccb0783023e8536114472185c4aca455086612868f82a34298c2c90cccb44c8626c99c0a0f174013187e0820ab524b10c94902a0240520361d200d81ad2221d166f02d4fe5e1210917e491aa8f32c1e0c08fa14d84511c861712b2915421984a1a3e0a8d0a630b243332d132189b2670283c5d004c61f82082ad492c
def roots307 : Roots := [(194, 65)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p0 : sweep 307 page307 roots307 0 43=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p1 : sweep 307 page307 roots307 43 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p2 : sweep 307 page307 roots307 87 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p3 : sweep 307 page307 roots307 131 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p4 : sweep 307 page307 roots307 175 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p5 : sweep 307 page307 roots307 219 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone307p6 : sweep 307 page307 roots307 263 44=true := by decide +kernel

theorem book307 : Book 307 page307 :=
  success (combine (k:=307) (combine (k:=131) (check_zone zone307p0) (combine (k:=88) (check_zone zone307p1) (check_zone zone307p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=176) (combine (k:=88) (check_zone zone307p3) (check_zone zone307p4) (by decide) (by decide)) (combine (k:=88) (check_zone zone307p5) (check_zone zone307p6) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=194) (t:=65) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 307))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book307
