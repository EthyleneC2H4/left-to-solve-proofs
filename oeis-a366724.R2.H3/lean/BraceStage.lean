import BraceBound
import BracePath
import LyricMother
import LyricAt22Short

namespace A366724.Brace
variable {v x m K : ℕ} {u : ℕ → ℕ}

theorem width_bound (h : 2 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) (e : K=u (v+1)) :
    m ≤ K^3*(K+2-u 0) := by
  have a := (Vine.stages h q p).1
  have b := Cross.path_mono p (Nat.zero_le (v+1)) le_rfl
  have i := (Trio.any_box h (p 0 (by omega))).1
  have j := (Trio.any_box h (p _ le_rfl)).2
  rw [← e] at a b j
  rw [zero_mul,add_zero] at i
  unfold Bend.stamp at i j
  have w : m ≤ (v+1)*m := Nat.le_mul_of_pos_left m (by omega)
  exact width (by omega) b (by omega)

theorem ge_three (h : 3 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) :
    (u (v+1))^27 < (10^36*m)^7 := by
  by_cases t : v=3
  · subst v
    exact seventh (Lyric.five (by decide) q p)
  have y := Lyric.path_bound h q p (by omega : 5 ≤ v+1) Lyric.At6Short.exists_check
  exact drop (Vine.stages (by omega) q p).2.2 y

theorem big (h : 20 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) :
    (u (v+1))^279 < (10^131*(v+1)^3*m)^70 := by
  have t := Lyric.path_bound (by omega : 3 ≤ v) q p (by omega : 21 ≤ v+1)
    Lyric.At22Short.exists_check
  unfold Lyric.claim at t
  rw [show 4*70-1=279 by rfl,← pow_add,show 6+125=131 by rfl] at t
  exact t

def Control (v m A K : ℕ) :=
  K^27 < (rate*m)^7 ∧ K^6 < (rate*(K+2-A))^7 ∧
  (3 ≤ v → K^27 < (10^36*m)^7 ∧ K^6 < (10^36*(K+2-A))^7) ∧
  (20 ≤ v → K^279 < (10^131*(v+1)^3*m)^70)

theorem absolute (c : Full codeBase 6 7) (h : 2 ≤ v) (q : 1 ≤ m) (p : Cross.path v x m u) :
    Control v m (u 0) (u (v+1)) := by
  have w := width_bound h q p rfl
  have a : (u (v+1))^27 < (rate*m)^7 := by
    rcases eq_or_lt_of_le h with t|t
    · subst v
      exact asymptotic c (two_scale q p rfl) (regular q p rfl)
    exact raised_rate (ge_three t q p)
  exact ⟨a,spread a w,fun t ↦ ⟨ge_three t q p,spread (ge_three t q p) w⟩,fun t ↦ big t q p⟩

end A366724.Brace
#print axioms A366724.Brace.width_bound
#print axioms A366724.Brace.ge_three
#print axioms A366724.Brace.big
#print axioms A366724.Brace.absolute
