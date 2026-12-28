import VineAnalysis

/- VineSharp -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem at_eight (p : 0 ≤ t) : 5^9*t^8*(1-4*t) ≤ 2 := by
  have q : 2^8-9^9*t^8*(1-4*t)=(9*t-2)^2*
      (19131876*t^7+3720087*t^6+708588*t^5+131220*t^4+23328*t^3+3888*t^2+576*t+64) := by ring
  have y : 0 ≤ (9*t-2)^2*
      (19131876*t^7+3720087*t^6+708588*t^5+131220*t^4+23328*t^3+3888*t^2+576*t+64) := by positivity
  linarith only [q,y]

theorem short_guard (l : 0 ≤ x) (u : x ≤ 1) (w : j ≤ 3) :
    (5*arc x)^j ≤ 2 := by
  have a : 5*arc x ≤ 5/4 := by unfold arc;nlinarith [sq_nonneg (2*x-1)]
  have b := pow_le_pow_left₀ (mul_nonneg (by norm_num) (arc_nn l u)) a j
  exact b.trans ((pow_le_pow_right₀ (show (1:ℝ) ≤ 5/4 by norm_num) w).trans (by norm_num))

theorem cap (h : 1 ≤ n) (q : j ≤ 4) (l : 0 ≤ x) (u : x ≤ 1) :
    5^(5*n+j)*(tap n j).atX x ≤ 2 := by
  have a (m : ℕ) : (3125*weight x)^m ≤ 1 :=
    pow_le_one₀ (mul_nonneg (by norm_num) (nn _)) (maximum l u)
  rw [tap_eval,pow_add,pow_mul]
  rcases lt_or_eq_of_le q with z|rfl
  · calc
      _ = (5*arc x)^j*(3125*weight x)^n := by rw [mul_pow,mul_pow];norm_num;ring
      _ ≤ 2*1 := mul_le_mul (short_guard l u (by omega)) (a n)
        (pow_nonneg (mul_nonneg (by norm_num) (nn _)) _) (by norm_num)
      _ = _ := by norm_num
  obtain ⟨m,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n≠0 by omega)
  calc
    _ = (5^9*(arc x)^8*(1-4*arc x))*(3125*weight x)^m := by
      rw [pow_succ,pow_succ (weight x),mul_pow (3125:ℝ)]
      have v : weight x=arc x^4*(1-4*arc x) := by unfold weight arc;ring
      rw [v]
      norm_num
      ring
    _ ≤ 2*1 := mul_le_mul (at_eight (arc_nn l u)) (a m)
      (pow_nonneg (mul_nonneg (by norm_num) (nn _)) _) (by norm_num)
    _ = _ := by norm_num

end
end A366724.Vine
#print axioms A366724.Vine.at_eight
#print axioms A366724.Vine.short_guard
#print axioms A366724.Vine.cap
end

/- VinePrice -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem mass_cap (b : 1 ≤ n) (q : j ≤ 4) (a : 0 < s) (p : 0 ≤ h) :
    5^(5*n+j)*mass (tap n j) s h ≤ 2*mass .start s h := by
  obtain ⟨m,r⟩ := value (tap n j) a p
  obtain ⟨d,u⟩ := value .start a p
  apply le_of_mul_le_mul_right _ sc_pos
  rw [mul_assoc,mul_assoc (2:ℝ),← r,← u,← integral_const_mul,← integral_const_mul]
  apply integral_mono_ae (m.const_mul ((5:ℝ)^(5*n+j))) (d.const_mul (2:ℝ))
  refine (ae_restrict_mem measurableSet_Ioi).mono ?_
  intro t ht
  have t0 : 0 < t := ht
  obtain ⟨l,v⟩ := phase p t0.le
  dsimp only
  unfold kernel
  rw [Word.atX,mul_one,mul_left_comm,mul_comm (2:ℝ)]
  exact mul_le_mul_of_nonneg_left (cap b q l v) (by positivity)

theorem price (b : 1 ≤ n) (q : j ≤ 4) (a : 0 < s) (p : 0 ≤ h) :
    5^(5*n+j)*(tap n j).applyAt (jump s h) 0 ≤ 2*jump s h 0 := by
  have z := cmp
    (u:=fun y ↦ 5^(5*n+j)*probe (tap n j) h y) (v:=fun y ↦ 2*probe .start h y)
    (a:=fun y ↦ 5^(5*n+j)*(mass (tap n j) y h/4)) (b:=fun y ↦ 2*(mass .start y h/4))
    (fun y t ↦ (probe_deriv (tap n j) t p).const_mul _)
    (fun y t ↦ (probe_deriv .start t p).const_mul _)
    (fun y t ↦ by rw [← mul_div_assoc,← mul_div_assoc];exact div_le_div_of_nonneg_right (mass_cap b q t p) (by norm_num))
    a p
  change _ ≤ 2*Word.applyAt (jump s h) .start 0
  rw [jump_eq,jump_eq,mul_sub,mul_sub]
  exact z

end
end A366724.Vine
#print axioms A366724.Vine.mass_cap
#print axioms A366724.Vine.price
end

/- VineGain -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem strong (n j : ℕ) (pn : 1 ≤ n) (jm : j ≤ 4) (a : 0 < s) (p : 0 ≤ h) (l : 0 < K)
    (e : 0 ≤ B) (b : K*inverse s ≤ 2*c) (A : 192*(loss n j:ℝ)*c ≤ K)
    (D : 24*(loss n j:ℝ)*cost n j*B ≤ K^2)
    (g : ∀ i ≤ width n j, K^2*|f i-adjusted s h i| ≤ B)
    (ints : ∀ i, ∃ z : ℤ, f i=z) (lb : 1 ≤ (ref n j).applyAt f 0)
    (room : 125*jump s h 0 ≤ 12*K) : (5:ℝ)^(5*n+j+1) ≤ K := by
  have e₁ := round_cost (tap_calm n j) a p l e b A D
    (le_of_eq (tap_spec n j).2) (tap_spec n j).1 g
  have e₂ := round_cost (ref_calm n j) a p l e b A D (ref_spec n j).2 (ref_spec n j).1 g
  have d := half lb (loss_pos n j) e₂
  have r : 0 < (tap n j).applyAt f 0 := by
    have z := neg_le_abs ((tap n j).applyAt f 0-(tap n j).applyAt (jump s h) 0)
    apply pos_of_mul_pos_right _ (Nat.cast_nonneg (α:=ℝ) (loss n j))
    linarith only [d,lower n j a p,e₁,mul_le_mul_of_nonneg_left z
      (show 0 ≤ (loss n j:ℝ) by positivity)]
  obtain ⟨i,y⟩ := Word.integer (tap n j) ints 0
  have im : 1 ≤ (tap n j).applyAt f 0 := by rw [y] at r ⊢;exact_mod_cast (show 1 ≤ i by exact_mod_cast r)
  have t : (5:ℝ) ≤ loss n j := by
    have g : 5 ≤ loss n j := by
      unfold loss
      exact le_trans (show 5 ≤ 5^n from Nat.le_self_pow (by omega) _)
        (Nat.le_mul_of_pos_right _ (by positivity))
    exact_mod_cast g
  have il := abs_nonneg ((tap n j).applyAt f 0-(tap n j).applyAt (jump s h) 0)
  have est : 24/25 ≤ (tap n j).applyAt (jump s h) 0 := by
    linarith only [e₁,im,mul_le_mul_of_nonneg_right t il,
      le_abs_self ((tap n j).applyAt f 0-(tap n j).applyAt (jump s h) 0)]
  rw [pow_succ (5:ℝ) (5*n+j)]
  linarith only [price pn jm a p,room,mul_le_mul_of_nonneg_left est
    (show 0 ≤ (5:ℝ)^(5*n+j) by positivity)]

end
end A366724.Vine
#print axioms A366724.Vine.strong
end
