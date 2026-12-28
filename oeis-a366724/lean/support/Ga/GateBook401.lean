import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page401 : ℕ := 0xd2f77f5eba26f8d311bfe3e6b2abef7f3ceeff7f1e364be64f93e6e3b7f12fdbc5ed5fe73c2d52fd77b73ce6ba9d778ff343f3ffdeba05dfdff3b6e4f9cc7457dffed6036d2f7f29e7b19cf87abb3d72afeff5fffe3e998ceacd7792b4fff3effecdeedb74bddfd7ae89be34c46ff8f9acaafbdfcf3bbfdfc78d92f993e4f9b8edfc4bf6f17b57f9cf0b54bf5dedcf39aea75de3fcd0fcfff7ae8177f7fcedb93e731d15f7ffb580db4bdfca79ec673e1eaecf5cabfbfd7fff8fa6633ab35de4ad3ffcfbffb37bb6dd2f77f5eba26f8d311bfe3e6b2abef7f3ceeff7f1e364be64f93e6e3b7f12fdbc5ed5fe73c2d52fd77b73ce6ba9d778ff343f3ffdeba05dfdff3b6e4f9cc7457dffed6036d2f7f29e7b19cf87abb3d72afeff5fffe3e998ceacd7792b4fff3effecdeedb74bddfd7ae89be34c46ff8f9acaafbdfcf3bbfdfc78d92f993e4f9b8edfc4bf6f17b57f9cf0b54bf5dedcf39aea75de3fcd0fcfff7ae8177f7fcedb93e731d15f7ffb580db4bdfca79ec673e1eaecf5cabfbfd7fff8fa6633ab35de4ad3ffcfbffb37bb6d
def roots401 : Roots := []

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p0 : sweep 401 page401 roots401 0 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p1 : sweep 401 page401 roots401 33 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p2 : sweep 401 page401 roots401 66 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p3 : sweep 401 page401 roots401 100 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p4 : sweep 401 page401 roots401 133 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p5 : sweep 401 page401 roots401 167 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p6 : sweep 401 page401 roots401 200 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p7 : sweep 401 page401 roots401 233 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p8 : sweep 401 page401 roots401 267 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p9 : sweep 401 page401 roots401 300 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p10 : sweep 401 page401 roots401 334 33=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone401p11 : sweep 401 page401 roots401 367 34=true := by decide +kernel

theorem book401 : Book 401 page401 :=
  success (combine (k:=401) (combine (k:=200) (combine (k:=100) (check_zone zone401p0) (combine (k:=67) (check_zone zone401p1) (check_zone zone401p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=100) (check_zone zone401p3) (combine (k:=67) (check_zone zone401p4) (check_zone zone401p5) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=201) (combine (k:=100) (check_zone zone401p6) (combine (k:=67) (check_zone zone401p7) (check_zone zone401p8) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=101) (check_zone zone401p9) (combine (k:=67) (check_zone zone401p10) (check_zone zone401p11) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (none 401)

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book401
