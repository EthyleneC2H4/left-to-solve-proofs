import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page239 : ℕ := 0x39fc81d3f4ffbbbf6ffb4f228aed6fbd7deadd531b4f2a7455bffacb6d39f8c5bfe8eba3ffab6adfbf5de2f6aa3cb3c796afcf865fb8fbdb49ac5eb4e7f2074fd3feeefdbfed3c8a2bb5bef5f7ab754c6d3ca9d156ffeb2db4e7e316ffa3ae8ffeadab7efd778bdaa8f2cf1e5abf3e197ee3ef6d26b17ad39fc81d3f4ffbbbf6ffb4f228aed6fbd7deadd531b4f2a7455bffacb6d39f8c5bfe8eba3ffab6adfbf5de2f6aa3cb3c796afcf865fb8fbdb49ac5eb4e7f2074fd3feeefdbfed3c8a2bb5bef5f7ab754c6d3ca9d156ffeb2db4e7e316ffa3ae8ffeadab7efd778bdaa8f2cf1e5abf3e197ee3ef6d26b17ad
def roots239 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone239p0 : sweep 239 page239 roots239 0 47=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone239p1 : sweep 239 page239 roots239 47 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone239p2 : sweep 239 page239 roots239 95 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone239p3 : sweep 239 page239 roots239 143 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone239p4 : sweep 239 page239 roots239 191 48=true := by decide +kernel

theorem book239 : Book 239 page239 :=
  success (combine (k:=239) (combine (k:=95) (check_zone zone239p0) (check_zone zone239p1) (by decide) (by decide)) (combine (k:=144) (check_zone zone239p2) (combine (k:=96) (check_zone zone239p3) (check_zone zone239p4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 239)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book239
