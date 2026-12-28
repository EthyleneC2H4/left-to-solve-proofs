import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page281 : ℕ := 0x44848282a0022502301048046110160c191205000201000884304c5a26454e140021010d81c86148c00a404620000ac24421910810040410468100109304c29a80044209601909456a3214162882408ac10000020c8a80008111020006020000293b0365000a0101062091080025040240046a002064810c0a60b20400c6800852c21800000001ae3a142258838440408000a08052d1a10022812050002161847a4494000040218284400163000a15400a09022060005849500809a0540810a290903c0d311300810044020400082a28804632008078409003068a30981c2060218102080a1056483c03015000346010194008268a300001204090290444440406902020102040e300d0590082620400b80c508316c0884999
def roots281 : Roots := [(0, 6), (33, 197), (249, 77)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p0 : sweep 281 page281 roots281 0 46=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p1 : sweep 281 page281 roots281 46 47=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p2 : sweep 281 page281 roots281 93 47=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p3 : sweep 281 page281 roots281 140 47=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p4 : sweep 281 page281 roots281 187 47=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone281p5 : sweep 281 page281 roots281 234 47=true := by decide +kernel

theorem book281 : Book 281 page281 :=
  success (combine (k:=281) (combine (k:=140) (check_zone zone281p0) (combine (k:=94) (check_zone zone281p1) (check_zone zone281p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=141) (check_zone zone281p3) (combine (k:=94) (check_zone zone281p4) (check_zone zone281p5) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=0) (t:=6) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=33) (t:=197) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=249) (t:=77) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 281))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book281
