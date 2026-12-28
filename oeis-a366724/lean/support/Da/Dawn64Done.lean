import Dawn64Seed00
import Dawn64Seed01
import Dawn64Seed02
import Dawn64Seed03
import Dawn64Rows00
import Dawn64Rows01
import Dawn64Rows02
import Dawn64Rows03
import Dawn64Rows04
import Dawn64Rows05
import Dawn64Rows06
import Dawn64Rows07
import Dawn64Rows08
namespace A366724.Dawn.Code
set_option maxRecDepth 30000 in
theorem row64a0 : row 461 (elem data64) 64 0=true := by decide +kernel

theorem seedRange64 : Zone 461 (elem data64) 1 0 65 :=
  (zone_merge (zone_merge doneSeed64a0 doneSeed64a46) (zone_merge doneSeed64a53 doneSeed64a59))

theorem allRows64 : Band 461 (elem data64) 64 0 65 :=
  band_merge (from_row row64a0)
    (band_merge (from_zone (N:=64) seedRange64) (band_merge (band_merge (band_merge doneGroup64a2 doneGroup64a9) (band_merge doneGroup64a16 doneGroup64a23)) (band_merge (band_merge doneGroup64a30 doneGroup64a37) (band_merge doneGroup64a44 (band_merge doneGroup64a51 doneGroup64a58)))))

theorem verified64 : witness 64 ≠ 0 := by
  apply finish allRows64
  intro q
  have t := last64
  change grid64 64 1 0=0 at q
  rw [q,ZMod.val_zero] at t
  exact (by decide : (0:ℕ) ≠ 321) t

end A366724.Dawn.Code
#print axioms A366724.Dawn.Code.verified64
