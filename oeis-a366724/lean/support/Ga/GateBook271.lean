import GateSweep
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay.Check

def page271 : ℕ := 0x4628a4c21866e34b1352ce0e5d46832c4227a8b16200d029682b0254ccf83f0bd4a9e34ac2a6dd1201b237cebc7008f19ecd0924e53cb05a2532147e54b57968380f27a9c4a7ab08c099f8f4aae68c4fab88a91ccb9c6120089106f8a8a21560f157f3383640e8f4e410cb6f741e36890030a4f0842f3c70a89015d389c40e45c924899cbb030277129eac230267e3d2ab9a313eae22a4732e71848022441be2a2885583c55fcce0d903a3d390432dbdd078da2400c293c210bcf1c2a240574e2710391724922672ec0c09d18a29308619b8d2c4d4b3839751a0cb1089ea2c5880340a5a0ac095333e0fc2f52a78d2b0a9b744806c8df3af1c023c67b34249394f2c16894c851f952d5e5a0e03c9ea
def roots271 : Roots := [(180, 246)]

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p0 : sweep 271 page271 roots271 0 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p1 : sweep 271 page271 roots271 45 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p2 : sweep 271 page271 roots271 90 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p3 : sweep 271 page271 roots271 135 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p4 : sweep 271 page271 roots271 180 45=true := by decide +kernel

set_option maxHeartbeats 12000000 in
set_option maxRecDepth 6000 in
theorem zone271p5 : sweep 271 page271 roots271 225 46=true := by decide +kernel

theorem book271 : Book 271 page271 :=
  success (combine (k:=271) (combine (k:=135) (check_zone zone271p0) (combine (k:=90) (check_zone zone271p1) (check_zone zone271p2) (by decide) (by decide)) (by decide) (by decide)) (combine (k:=136) (check_zone zone271p3) (combine (k:=91) (check_zone zone271p4) (check_zone zone271p5) (by decide) (by decide)) (by decide) (by decide)) (by decide) (by decide)) (by norm_num)
    (more (r:=180) (t:=246) (by unfold Disc; decide) ⟨by decide,by decide,by decide⟩ (none 271))

end A366724.Bay.Check
#print axioms A366724.Bay.Check.book271
