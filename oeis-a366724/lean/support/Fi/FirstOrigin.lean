import Tall
import OpenAll
namespace A366724.Opening
variable {x v m i : ℕ} {u : ℕ → ℕ}

theorem first (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    2048 < u 0 ∨ (v=2 ∧ u 0 ≤ 2048 ∧ 2^99999 ≤ u 1) :=
  first_terms through hv hm p

theorem all_large (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (bound : i ≤ v+1) : 2048 < u i ∧ v^3 < 3*u i :=
  Tall.uniform through hv hm p bound

theorem three_must_start (hv : 3 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) :
    733721314812 < x ∧ 2048 < u 0 := by
  have hi := (all_large hv hm p (i:=0) (by omega)).1
  have w := Quartic.p_strict hi
  have r := (Cross.enclosure (p 0 (by omega))).1
  rw [zero_mul,add_zero] at r
  have f : Quartic.P 2048=17609311555512 := by decide +kernel
  omega

end A366724.Opening
#check @A366724.Opening.first
#check @A366724.Opening.all_large
#print axioms A366724.Opening.first
#print axioms A366724.Opening.all_large
#print axioms A366724.Opening.three_must_start
