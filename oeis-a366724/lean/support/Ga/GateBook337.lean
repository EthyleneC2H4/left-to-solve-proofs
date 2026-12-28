import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page337 : ℕ := 0x9771fbaf2eecf5e2fbe3abd5727b85dccab7bd7eaee4c12f7d470f5dacce5859ccf7b23dabaeeeebffa587ff9fcff7100d4fbda3b6e4d5bc4fefc93fd37a1edc6dbdb38d5cf77eaf3f748b7aff1ba91eeb1af3ffa5dc7eebcbbb3d78bef8eaf55c9ee17732adef5fabb9304bdf51c3d76b339616733dec8f6aebbbbaffe961ffe7f3fdc40353ef68edb9356f13fbf24ff4de87b71b6f6ce3573ddfabcfdd22debfc6ea47bac6bcffe9771fbaf2eecf5e2fbe3abd5727b85dccab7bd7eaee4c12f7d470f5dacce5859ccf7b23dabaeeeebffa587ff9fcff7100d4fbda3b6e4d5bc4fefc93fd37a1edc6dbdb38d5cf77eaf3f748b7aff1ba91eeb1af3ffa5dc7eebcbbb3d78bef8eaf55c9ee17732adef5fabb9304bdf51c3d76b339616733dec8f6aebbbbaffe961ffe7f3fdc40353ef68edb9356f13fbf24ff4de87b71b6f6ce3573ddfabcfdd22debfc6ea47bac6bcffe
def roots337 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p0 : sweep 337 page337 roots337 0 37=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p1 : sweep 337 page337 roots337 37 37=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p2 : sweep 337 page337 roots337 74 38=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p3 : sweep 337 page337 roots337 112 37=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p4 : sweep 337 page337 roots337 149 38=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p5 : sweep 337 page337 roots337 187 37=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p6 : sweep 337 page337 roots337 224 38=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p7 : sweep 337 page337 roots337 262 37=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone337p8 : sweep 337 page337 roots337 299 38=true := by decide +kernel

theorem book337 : Book 337 page337 :=
  success (combine (k:=337) (combine (k:=149) (combine (k:=74) (check_zone zone337p0) (check_zone zone337p1) (by decide) (by decide)) (combine (k:=75) (check_zone zone337p2) (check_zone zone337p3) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=188) (combine (k:=75) (check_zone zone337p4) (check_zone zone337p5) (by decide) (by decide)) (combine (k:=113) (check_zone zone337p6) (combine (k:=75) (check_zone zone337p7) (check_zone zone337p8) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 337)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book337
