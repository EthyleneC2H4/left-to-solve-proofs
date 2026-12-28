import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page313 : ℕ := 0xcaf23ff1537389d7dab446dfbe4d6cedbe567fffbfbb17963b375b92cff7cdd7cf3cec68f2ea217befded999fdbff22c6fd973f93f975c189bdabeefab0bdbeece7bdd8c68bf6cb5ebfd9bf67edfb2bc8ffc54dce275f6ad11b7ef935b3b6f959fffefeec5e58ecdd6e4b3fdf375f3cf3b1a3cba885efbf7b6667f6ffc8b1bf65cfe4fe5d70626f6afbbeac2f6fbb39ef7631a2fdb2d7aff66fd9fb7ecaf23ff1537389d7dab446dfbe4d6cedbe567fffbfbb17963b375b92cff7cdd7cf3cec68f2ea217befded999fdbff22c6fd973f93f975c189bdabeefab0bdbeece7bdd8c68bf6cb5ebfd9bf67edfb2bc8ffc54dce275f6ad11b7ef935b3b6f959fffefeec5e58ecdd6e4b3fdf375f3cf3b1a3cba885efbf7b6667f6ffc8b1bf65cfe4fe5d70626f6afbbeac2f6fbb39ef7631a2fdb2d7aff66fd9fb7e
def roots313 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p0 : sweep 313 page313 roots313 0 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p1 : sweep 313 page313 roots313 44 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p2 : sweep 313 page313 roots313 89 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p3 : sweep 313 page313 roots313 134 44=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p4 : sweep 313 page313 roots313 178 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p5 : sweep 313 page313 roots313 223 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone313p6 : sweep 313 page313 roots313 268 45=true := by decide +kernel

theorem book313 : Book 313 page313 :=
  success (combine (k:=313) (combine (k:=134) (check_zone zone313p0) (combine (k:=90) (check_zone zone313p1) (check_zone zone313p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=179) (combine (k:=89) (check_zone zone313p3) (check_zone zone313p4) (by decide) (by decide)) (combine (k:=90) (check_zone zone313p5) (check_zone zone313p6) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 313)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book313
