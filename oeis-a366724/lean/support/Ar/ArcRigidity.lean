import RootGap
import Rates
namespace A366724.Steep
open Local A366724.Arc
variable {v K A m x a b H B L G n h : ℕ}

/-- A rounded tangent can be followed exactly while its per-stage error is
smaller than the missing part of the residue interval. -/
theorem tangent_step {r s w z F : ℕ} (_pos : 1 ≤ m)
    (rlo : G ≤ 8*r) (rhi : r ≤ m) (slo : G ≤ 8*s) (shi : s ≤ m)
    (eq : s+m*z = r+m*w+F)
    (l : 8*F < 8*(n*m)+G) (u : 8*(n*m) < 8*F+G) : z=w+n := by
  rcases lt_trichotomy z (w+n) with a|a|a
  · have e := Nat.mul_le_mul_left m a
    rw [Nat.mul_succ,Nat.mul_add,mul_comm m n] at e
    omega
  · exact a
  have e := Nat.mul_le_mul_left m a
  rw [Nat.mul_succ,Nat.mul_add,mul_comm m n] at e
  omega

theorem obstruct (lb : 2 ≤ B) (lo : x ≤ start B)
    (hole : Evades (fun i ↦ start (B+i)-x) (2*h) m G)
    (pos : 1 ≤ m) (bend : 4*m < h*B^2*h)
    (near : ∀ i < 2*h, 8*rate (B+i) < 8*(n*m)+G ∧ 8*(n*m) < 8*rate (B+i)+G) : False := by
  obtain ⟨r,w,t⟩ := hole
  have all (i : ℕ) (hi : i ≤ 2*h) : start (B+i)=x+r i+m*w i := by
    have := lo.trans (start_mono (show B ≤ B+i by omega))
    have e := (t i hi).2.2
    dsimp only at e
    omega
  have step (i : ℕ) (hi : i < 2*h) : w (i+1)=w i+n := by
    have p := all i hi.le
    have q := all (i+1) hi
    rw [← add_assoc,inc_start (by omega : 2 ≤ B+i)] at q
    exact tangent_step pos (t i hi.le).1 (t i hi.le).2.1
      (t (i+1) hi).1 (t (i+1) hi).2.1 (by omega) (near i hi).1 (near i hi).2
  have aff (i : ℕ) (hi : i ≤ 2*h) : w i=w 0+i*n := by
    induction i with
    | zero => simp
    | succ j ih =>
      rw [step _ hi,ih (by omega),Nat.succ_mul,add_assoc]
  have a := all 0 (by omega)
  have b := all h (by omega)
  have c := all (2*h) le_rfl
  rw [add_zero] at a
  rw [aff h (by omega),mul_add] at b
  rw [aff (2*h) le_rfl,Nat.mul_assoc,Nat.mul_add,Nat.mul_left_comm m 2] at c
  have q := (arcs lb (le_refl B) (Nat.le_add_right B h)
    (show B+h+h ≤ B+2*h by omega)).1
  rw [show B+h-B=h by omega,show B+h+h=B+2*h by omega] at q
  have y := (t 0 (by omega)).2.1
  have z := (t (2*h) le_rfl).2.1
  omega

theorem rise_bound (large : 3000 ≤ K) (la : 2 ≤ a) (ab : a ≤ b) (bk : b ≤ K) :
    100*rate b ≤ 100*rate a+51*(b-a)*K^2 := by
  induction b,ab using Nat.le_induction with
  | base => simp
  | succ k l ih =>
    specialize ih (by omega)
    have t := rate_inc (show 2 ≤ k by omega)
    have e := Nat.mul_le_mul (show k ≤ K by omega) (show k+3 ≤ K+3 by omega)
    have f := Nat.mul_le_mul_right K large
    rw [show k+1-a=k-a+1 by omega]
    linarith only [ih,t,e,f]

end A366724.Steep
#print axioms A366724.Steep.obstruct
