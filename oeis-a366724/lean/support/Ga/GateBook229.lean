import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page229 : ℕ := 0x97afafacecbef6d7deff676f2f27b7b1cff7b5fd50a5aff9cbd54fe1be8bf77c5a5d3d7bee33acffb7e7ebd92f1ff9f477df5737ba676f6e6fe5ebebeb3b2fbdb5f7bfd9dbcbc9edec73fded7f54296bfe72f553f86fa2fddf16974f5efb8ceb3fedf9faf64bc7fe7d1df7d5cdee99dbdb9bf97afafacecbef6d7deff676f2f27b7b1cff7b5fd50a5aff9cbd54fe1be8bf77c5a5d3d7bee33acffb7e7ebd92f1ff9f477df5737ba676f6e6fe5ebebeb3b2fbdb5f7bfd9dbcbc9edec73fded7f54296bfe72f553f86fa2fddf16974f5efb8ceb3fedf9faf64bc7fe7d1df7d5cdee99dbdb9bf
def roots229 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone229p0 : sweep 229 page229 roots229 0 57=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone229p1 : sweep 229 page229 roots229 57 57=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone229p2 : sweep 229 page229 roots229 114 57=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone229p3 : sweep 229 page229 roots229 171 58=true := by decide +kernel

theorem book229 : Book 229 page229 :=
  success (combine (k:=229) (combine (k:=114) (check_zone zone229p0) (check_zone zone229p1) (by decide) (by decide)) (combine (k:=115) (check_zone zone229p2) (check_zone zone229p3) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 229)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book229
