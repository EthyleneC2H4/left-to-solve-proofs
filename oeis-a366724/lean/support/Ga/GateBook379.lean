import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page379 : ℕ := 0x3b01b0273308001042a020410001001ac30a00004094000a020140204304221760a2100800801104826005c0880000940824110e4c92090201410410322181b00042484c400000001020a23c00c0c05002001d410d0240051004c000000d2a400850380180800000a5380381007001a0200140000c80109054834a38201040080c00c4070818a100216c818ac8900060040012011288008000520c8700000912a2f0a2144000d0060421225d00900281802008055004b03100a094022803b01b0273308001042a020410001001ac30a00004094000a020140204304221760a2100800801104826005c0880000940824110e4c92090201410410322181b00042484c400000001020a23c00c0c05002001d410d0240051004c000000d2a400850380180800000a5380381007001a0200140000c80109054834a38201040080c00c4070818a100216c818ac8900060040012011288008000520c8700000912a2f0a2144000d0060421225d00900281802008055004b03100a0940228
def roots379 : Roots := [(45, 337), (110, 161), (225, 259)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p0 : sweep 379 page379 roots379 0 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p1 : sweep 379 page379 roots379 34 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p2 : sweep 379 page379 roots379 68 35=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p3 : sweep 379 page379 roots379 103 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p4 : sweep 379 page379 roots379 137 35=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p5 : sweep 379 page379 roots379 172 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p6 : sweep 379 page379 roots379 206 35=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p7 : sweep 379 page379 roots379 241 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p8 : sweep 379 page379 roots379 275 35=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p9 : sweep 379 page379 roots379 310 34=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone379p10 : sweep 379 page379 roots379 344 35=true := by decide +kernel

theorem book379 : Book 379 page379 :=
  success (combine (k:=379) (combine (k:=172) (combine (k:=68) (check_zone zone379p0) (check_zone zone379p1) (by decide) (by decide)) (combine (k:=104) (check_zone zone379p2) (combine (k:=69) (check_zone zone379p3) (check_zone zone379p4) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=207) (combine (k:=103) (check_zone zone379p5) (combine (k:=69) (check_zone zone379p6) (check_zone zone379p7) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=104) (check_zone zone379p8) (combine (k:=69) (check_zone zone379p9) (check_zone zone379p10) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=45) (t:=337) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=110) (t:=161) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (more (r:=225) (t:=259) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 379))))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book379
