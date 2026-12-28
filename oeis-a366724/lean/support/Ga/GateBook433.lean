import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page433 : ℕ := 0x9af27b8215b104d54dc73a21811d5305a885425a846b298bc46472a1f458740b5399345351a3300114800f51003927160022a0f0808a0d1fe2812a36503aae2223e9b7236118ef4538814684e4872491145703039583116250b2315503cc0b1602180aa2837c1d0b85c28ed204805884a5e61a6134c38865834a90c49841ec76856520b34d19a2c12fc4380824900811230cc49114058070808223192ea5fd8239a0a4e05a9b058aa820c118326785487a0b0a0b3134093e404639002c835a30a04441930a0f9122846aa42a8a129418cb4a2eb0072a548c51201621297986984d30e21960d2a43126107b1da159482cd34668b04bf10e020924020448c331244501601c202088c64ba97f608e68293816a6c162aa0830460c99e1521e82c282cc4d024f90118e400b20d68c28111064c283e448a11aa90aa284a50632d28bac01ca9523166bc9ee0856c41355371ce88604754c16a215096a11aca62f1191ca87d161d02d4e64d14d468cc00452003d4400e49c58008a83c20228347f8a04a8d940eab8888fa6dc8d8463bd14e2051a13921c9244515c0c0e560c458942c8c5540f302c5808602a8a0df0742e170a3b48
def roots433 : Roots := [(101, 37)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p0 : sweep 433 page433 roots433 0 30=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p1 : sweep 433 page433 roots433 30 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p2 : sweep 433 page433 roots433 61 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p3 : sweep 433 page433 roots433 92 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p4 : sweep 433 page433 roots433 123 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p5 : sweep 433 page433 roots433 154 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p6 : sweep 433 page433 roots433 185 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p7 : sweep 433 page433 roots433 216 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p8 : sweep 433 page433 roots433 247 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p9 : sweep 433 page433 roots433 278 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p10 : sweep 433 page433 roots433 309 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p11 : sweep 433 page433 roots433 340 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p12 : sweep 433 page433 roots433 371 31=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone433p13 : sweep 433 page433 roots433 402 31=true := by decide +kernel

theorem book433 : Book 433 page433 :=
  success (combine (k:=433) (combine (k:=216) (combine (k:=92) (check_zone zone433p0) (combine (k:=62) (check_zone zone433p1) (check_zone zone433p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=124) (combine (k:=62) (check_zone zone433p3) (check_zone zone433p4) (by decide) (by decide)) (combine (k:=62) (check_zone zone433p5) (check_zone zone433p6) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=217) (combine (k:=93) (check_zone zone433p7) (combine (k:=62) (check_zone zone433p8) (check_zone zone433p9) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=124) (combine (k:=62) (check_zone zone433p10) (check_zone zone433p11) (by decide) (by decide)) (combine (k:=62) (check_zone zone433p12) (check_zone zone433p13) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=101) (t:=37) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 433))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book433
