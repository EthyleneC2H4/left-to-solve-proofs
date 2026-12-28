import MirrorClose
namespace A366724.Mirror
open A366724.Fiber
open OMA.R_oeis_a366724_R2
variable {b c : ℕ}

/- The final quartic comparison adapts the central_range calculation from
   our reduction oeis-a366724.R2, using the cone for the slope bound. -/
theorem forced_root (a : Cone b c) (z : 24+Fiber.poly c=2*Fiber.poly b) :
    Y b=2*c+1 := by
  let x := 2*(b:ℤ)+1
  let y := 2*(c:ℤ)+1
  have j := a.bh
  have k := a.cl
  have l := a.cr
  dsimp only [M,lft,rgt,denom] at j k l
  norm_num at j k l
  have hx : 21 ≤ x := by unfold x;omega
  have hxy : x ≤ y := by unfold x y;omega
  have ry : 5*y < 6*x := by unfold x y;omega
  have e : y^4-2*x^4+58*(2*x^2-y^2)+768*(y-2*x)+2247=0 := by
    unfold x y
    unfold Fiber.poly at z
    linear_combination 16*z
  have lo : y^4 < 2*x^4 := by
    have r := mul_nonneg (show 0 ≤ 6*x-5*y by omega) (show 0 ≤ 6*x+5*y by omega)
    linarith only [e,r,hxy,hx,sq_nonneg (x-21)]
  have hi : 2*x^4 < (y+1)^4 := by
    have s := mul_nonneg (show 0 ≤ y-x by omega) (show 0 ≤ y+x by omega)
    have t := mul_nonneg (show 0 ≤ y-21 by omega) (sq_nonneg y)
    have u := mul_nonneg (show 0 ≤ y-21 by omega) (show 0 ≤ y+21 by omega)
    linarith only [e,hx,ry,s,t,u,hxy]
  unfold Y
  unfold x y at lo hi
  apply le_antisymm
  · apply Nat.le_of_lt_succ
    rw [Nat.sqrt_lt',Nat.sqrt_lt',← pow_mul]
    exact_mod_cast hi
  rw [Nat.le_sqrt',Nat.le_sqrt',← pow_mul]
  exact_mod_cast lo.le

def window (b c : ℕ) := 10^40 ≤ b ∧ 1189207115*b ≤ 10^9*c ∧ 10^9*c ≤ 1189207116*b

theorem window_iff : window b c ↔ Cone b c := by
  unfold window
  rw [show Cone b c ↔ M ≤ b ∧ lft*b ≤ denom*c ∧ denom*c ≤ rgt*b from
    ⟨fun u ↦ ⟨u.bh,u.cl,u.cr⟩,fun t ↦ ⟨t.1,t.2.1,t.2.2⟩⟩]
  unfold M lft rgt denom
  norm_cast

theorem exact_h1 : H1 ↔ ∀ b c, window b c → ¬hits b c := by
  change (∀ b, 10 ≤ b → Y b%2=1 → 24+Fiber.poly (Y b/2) ≠ 2*Fiber.poly b) ↔ _
  constructor
  · intro h b c w z
    have a := window_iff.mp w
    have e := (exact_hit a).mp z
    have r := forced_root a e
    have p := h b ((by decide : (10:ℕ) ≤ 10^40).trans w.1)
    rw [r,show (2*c+1)/2=c by omega] at p
    exact p (by omega) e
  intro h b hb odd e
  have a := (candidate hb odd e).cone
  exact h b _ (window_iff.mpr a) ((exact_hit a).mpr e)

end A366724.Mirror
#check @A366724.Mirror.exact_h1
#print axioms A366724.Mirror.forced_root
#print axioms A366724.Mirror.exact_h1
