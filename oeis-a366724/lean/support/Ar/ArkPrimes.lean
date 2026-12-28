import ArkGood
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Ark

def primes : List ℕ :=
  [3,5,7,13,17,19,23,29,47,53,67,89,107,109,131,163,439,449,509,613,983,
    1453,2099,12973,13751,16927,18119,34981,722639]

set_option maxRecDepth 50000 in
set_option maxHeartbeats 6000000 in
theorem tested {p : ℕ} (h : p ∈ primes) : p.Prime ∧ ¬p ∣ 1017450382560964 := by
  simp only [primes,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals norm_num

theorem goodAt {P : Base} {a : Elm ℤ} (h : Linked P a) :
    primes.all (passes P.g a)=true := by
  rw [List.all_eq_true]
  intro p hp
  have u := tested hp
  have : Fact p.Prime := ⟨u.1⟩
  apply linked_passes h
  unfold Disc
  exact fun z ↦ u.2 ((ZMod.natCast_eq_zero_iff 1017450382560964 p).mp (by push_cast;exact z))

end A366724.Ark
#print axioms A366724.Ark.goodAt
