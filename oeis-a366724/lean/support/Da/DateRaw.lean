import DateRank
import FirstOrigin

namespace A366724.Dates
open Local Depot Quartic
variable {k v x y j r t o : ℕ}

def tiny (v y : ℕ) : Bool :=
  decide ((v=1 ∧ y ∈ ([0,1,3,8,18,37] : List ℕ)) ∨
    (v=2 ∧ y ∈ ([1,3,4,5,8,10,12,18,21,24,37,41,45] : List ℕ)))

def mark (v y : ℕ) : Bool :=
  if y < 70 then tiny v y else
  decide (3*v ≤ phase y ∧ v^3 < 3*phase y ∧ (v ≤ 2 ∨ 2048 < phase y) ∧
          1 ≤ rank y ∧ rank y ≤ v)

theorem base_value (h : 2 ≤ k) : floor24 k=24*(start k+1) := by
  have z := cast_floor (by omega : 1 ≤ k)
  rw [start_agree h] at z
  exact_mod_cast z

theorem number (hj : 1 ≤ j) (jk : j < k) (r : ℕ) :
    1 + A366724.span k j + r*(k+1-j) + delay j r = k*col j r+j := by
  rcases eq_or_lt_of_le hj with e|e
  · subst j
    simp [A366724.span,delay,col,triangle,mul_comm,add_comm]
  have z := Cross.span_closed k j (by omega)
  have f := Int.ofNat_inj.mpr (twice j)
  have u := Int.ofNat_inj.mpr (thrice j r)
  unfold col
  apply Int.ofNat_inj.mp
  push_cast [Nat.cast_sub (by omega : j ≤ k+1),Nat.cast_sub hj,
    Nat.cast_sub (by omega : 2 ≤ j)] at f u ⊢
  linarith only [u,z,congrArg (fun n : ℤ ↦ n*(k:ℤ)) f]

theorem within (big : 6 ≤ k) (vk : 3*v ≤ k) (hv : 1 ≤ v)
    (site : Cross.located v x k) (e : y+v=x+1) (l : floor24 k ≤ 24*y) :
    phase y=k := by
  have t := Bend.outer (by omega : 3 ≤ k)
  have p := cast_floor (by omega : 1 ≤ k)
  have low : k^4 ≤ 24*y := by
    have w : k^4 ≤ floor24 k :=
      by exact_mod_cast (show (k:ℤ)^4 ≤ floor24 k by rw [p];exact t.1)
    exact w.trans l
  refine read_phase low ?_
  have h : 24*(y:ℤ) ≤ P k+12*k*v*(v+1:ℤ) := by
    rcases eq_or_lt_of_le hv with z|z
    · subst v
      obtain ⟨o,hk,pr,sl⟩ := site
      rcases sl with h|⟨j,r,w,hj,jk,rj,wk,oe,f⟩|h
      · omega
      · have jo : j=1 := by omega
        have o1 : o=1 := by rw [jo,show r=0 by omega,show w=0 by omega] at oe;simpa [A366724.span] using oe
        rw [o1] at pr
        push_cast at pr ⊢
        linarith only [pr,show (y:ℤ)+1=x+1 by omega,Int.natCast_nonneg k]
      omega
    have h0 := (Rigid.slot_cap z site).2.trans (add_le_add_right (Rigid.upper_W v k) _)
    exact le_trans (show 24*(y:ℤ) ≤ 24*((x:ℤ)+1) by omega) h0
  have a : (6:ℤ) ≤ k := by omega
  have b : 3*(v:ℤ) ≤ k := by omega
  have c := mul_le_mul b (show 2*((v:ℤ)+1) ≤ k by omega) (by positivity) (by positivity)
  unfold P at h
  exact_mod_cast (show 24*(y:ℤ) < ((k:ℤ)+1)^4 by
    linarith only [h,mul_le_mul_of_nonneg_left c (Int.natCast_nonneg k),
      mul_le_mul_of_nonneg_left a (Int.natCast_nonneg k),a])

end A366724.Dates
#print axioms A366724.Dates.number
#print axioms A366724.Dates.within
