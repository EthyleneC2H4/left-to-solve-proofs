import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page241 : ℕ := 0x85c2010440c80628ca0260008c100009000845d0114a00300022004185004504404002000143092604c714250001080000046104102b0040a0868a50a17080411032018a3280980023040002400211740452800c0008801061401141101000800050c2498131c5094000420000011841040ac0102821a2942000a062425204287440000600480220452632009a012294d20d0201281040000a0a4424248288181204050215404c2810600220000010c02011c208300028189094810a1d1000018012008811498c80268048a5348340804a041000028291090920a206048101408550130a0418008800000430080470820c
def roots241 : Roots := [(39, 84), (96, 230), (107, 167)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone241p0 : sweep 241 page241 roots241 0 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone241p1 : sweep 241 page241 roots241 48 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone241p2 : sweep 241 page241 roots241 96 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone241p3 : sweep 241 page241 roots241 144 48=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone241p4 : sweep 241 page241 roots241 192 49=true := by decide +kernel

theorem book241 : Book 241 page241 :=
  success (combine (k:=241) (combine (k:=96) (check_zone zone241p0) (check_zone zone241p1) (by decide) (by decide)) (combine (k:=145) (check_zone zone241p2) (combine (k:=97) (check_zone zone241p3) (check_zone zone241p4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=39) (t:=84) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=96) (t:=230) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=107) (t:=167) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 241))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book241
