import MoveStart

namespace A366724.Moving.Short

set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch0 : row 100 1026 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch1 : row 100 3074 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch2 : row 100 5122 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch3 : row 100 7170 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch4 : row 100 9218 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch5 : row 100 11266 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch6 : row 100 13314 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch7 : row 100 15362 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch8 : row 100 17410 2048 = true := by decide +kernel
set_option maxRecDepth 15000 in
set_option maxHeartbeats 12000000 in
theorem batch9 : row 100 19458 743 = true := by decide +kernel

theorem through {b : ℕ} (lo : 2 ≤ b) (hi : b ≤ 20200) : trial 100 b := by
  by_cases x : b < 1026
  · exact row_ok lo (by omega) first
  by_cases x0 : b < 3074
  · exact row_ok (by omega) (by omega) batch0
  by_cases x1 : b < 5122
  · exact row_ok (by omega) (by omega) batch1
  by_cases x2 : b < 7170
  · exact row_ok (by omega) (by omega) batch2
  by_cases x3 : b < 9218
  · exact row_ok (by omega) (by omega) batch3
  by_cases x4 : b < 11266
  · exact row_ok (by omega) (by omega) batch4
  by_cases x5 : b < 13314
  · exact row_ok (by omega) (by omega) batch5
  by_cases x6 : b < 15362
  · exact row_ok (by omega) (by omega) batch6
  by_cases x7 : b < 17410
  · exact row_ok (by omega) (by omega) batch7
  by_cases x8 : b < 19458
  · exact row_ok (by omega) (by omega) batch8
  exact row_ok (by omega) (by omega) batch9

theorem block100 {a b c : ℕ} (ha : 1 ≤ a) (cap : a ≤ 100) (ab : a < b)
    (bc : b < c) (hi : b ≤ 20200) : P a+P c ≠ 2*P b :=
  check ha bc cap (through (by omega) hi)

end A366724.Moving.Short
#print axioms A366724.Moving.Short.block100
