import NormStrip
import NormBound
namespace A366724.Radical
variable {X Y Z W K : ℕ} {r q h a b c d t : ℝ}

theorem prevent (f : Powers r q) (kp : 2048 ≤ K)
    (acc : 180*(K:ℝ)*h^3 ≤ 1) (hp : 0 ≤ h)
    (A : t ≤ X ∧ (X:ℝ) ≤ t+h) (B : r*t ≤ Y ∧ (Y:ℝ) ≤ r*t+h)
    (C : q*t ≤ Z ∧ (Z:ℝ) ≤ q*t+h) (D : r*q*t ≤ W ∧ (W:ℝ) ≤ r*q*t+h)
    (ax : X ≤ 2*K+1) (by0 : Y ≤ 2*K+1) (cz : Z ≤ 2*K+1)
    (dw : W ≤ 2*K+1) (od : Odd W) : False := by
  have lim : (100:ℝ) ≤ K := by exact_mod_cast (show 100 ≤ K by omega)
  have a := whole f lim (Nat.cast_nonneg X) (Nat.cast_nonneg Y)
    (Nat.cast_nonneg Z) (Nat.cast_nonneg W)
    (by exact_mod_cast ax) (by exact_mod_cast by0) (by exact_mod_cast cz) (by exact_mod_cast dw)
  obtain ⟨b,c,d⟩ := shared f hp A B C D
  have o : Odd (W:ℤ) := by exact_mod_cast od
  have z : (2:ℝ) ≤ |(norm X Y Z W:ℝ)| := by exact_mod_cast indivisible X Y Z W o
  rw [factors X Y Z W f.eq f.next,abs_mul,abs_mul,abs_of_nonneg c] at z
  have m := mul_le_mul a b (by positivity) (by positivity)
  have p := mul_le_mul m d c (by positivity)
  linarith only [z,p,acc,show 0 ≤ (K:ℝ)*h^3 by positivity]

theorem middle {i v x m s k : ℕ} (l : 2048 ≤ K)
    (hv : 7 ≤ v) (r : 20*v*(v+1) ≤ K)
    (p : Cross.located v (x+i*s*m) k) (lo : K ≤ Trio.mid k) (hi : k ≤ K)
    (t0 : 0 ≤ t) (te : t^4=(i:ℝ)*(384*s*m:ℝ))
    (d : 256*(Trio.date x:ℝ)^3 ≤ (K:ℝ)^8)
    (he : h=(Trio.date x+58*(K:ℝ)^2)/(3*(K:ℝ)^3)) :
    t ≤ Trio.mid k ∧ (Trio.mid k:ℝ) ≤ t+h := by
  have b := Rigid.slot_cap (by omega : 2 ≤ v) p
  have g := Trio.scaled k
  have z := Rigid.upper_W v k
  have m0 := mul_le_mul_of_nonneg_right (show (k:ℤ) ≤ K by omega)
    (show (0:ℤ) ≤ (v:ℤ)*(v+1) by positivity)
  have r0 : 20*(v:ℤ)*(v+1) ≤ K := by exact_mod_cast r
  have w := mul_le_mul_of_nonneg_left r0 (Int.natCast_nonneg K)
  have kh : (Trio.mid k:ℤ) ≤ 2*(K:ℤ)+1 := by unfold Trio.mid;omega
  have lx : (K:ℤ)^2 ≤ (Trio.mid k:ℤ)^2 :=
    pow_le_pow_left₀ (Int.natCast_nonneg K) (by omega) 2
  have a := mul_le_mul_of_nonneg_left (show (2048:ℤ) ≤ K by omega) (Int.natCast_nonneg K)
  have xh : (5:ℤ) ≤ Trio.mid k := by omega
  push_cast at b
  have ra : (i:ℤ)*(384*s*m:ℤ) ≤ (Trio.mid k:ℤ)^4 := by
    linarith only [b.2,g,z,m0,w,kh,lx,a,Int.natCast_nonneg x,show (2048:ℤ) ≤ K by omega]
  have rb : (Trio.mid k:ℤ)^4 ≤ i*(384*s*m:ℤ)+Trio.date x+58*(Trio.mid k:ℤ)^2 := by
    unfold Trio.date
    push_cast
    linarith only [g,b.1,xh]
  have l0 : (2048:ℝ) ≤ K := by exact_mod_cast l
  refine range l0 (by positivity) (small_d l0 d) he (by exact_mod_cast lo) t0 ?_ ?_
  · rw [te]; exact_mod_cast ra
  rw [te];exact_mod_cast rb

end A366724.Radical
#print axioms A366724.Radical.prevent
#print axioms A366724.Radical.middle
