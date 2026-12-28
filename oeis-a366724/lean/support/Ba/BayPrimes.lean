import BayGood
import Mathlib.Tactic.NormNum.Prime

namespace A366724.Bay

def primes : List ℕ := [
  3,13,23,29,41,43,47,53,59,61,67,73,79,83,
  97,101,103,131,137,139,151,163,191,197,199,233,269,283,
  317,373,379,457,479,563,571,701,751,797,829,967,1009,1307,
  1447,3067,7673,10909,17107,24611,34631,36497,63317,72931,73529,119813,363887,447119,
  633379,697687,952397,1321627,1399843,1534171,1632143,2448311,2626051,3041383,3534547,5773679,5776679,6594719,
  6780479,7307207,7408439,7601879,7925279,12918839,22972841,23654093,24642323,31562261,33943841]

set_option maxRecDepth 50000 in
set_option maxHeartbeats 20000000 in
theorem tested {p : ℕ} (h : p ∈ primes) : p.Prime ∧ ¬p ∣ 11643665405081860 := by
  simp only [primes,List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  all_goals norm_num

theorem goodAt {P : Base} {a : Elm ℤ} (h : Linked P a) :
    primes.all (passes P.g a)=true := by
  rw [List.all_eq_true]
  intro p hp
  have u := tested hp
  have : Fact p.Prime := ⟨u.1⟩
  apply linked_passes h
  unfold Disc
  exact fun z ↦ u.2 ((ZMod.natCast_eq_zero_iff 11643665405081860 p).mp (by push_cast;exact z))

end A366724.Bay
#print axioms A366724.Bay.goodAt
