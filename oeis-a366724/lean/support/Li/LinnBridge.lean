import LinnApply
import DellLink

namespace A366724.Linn
open Finset 
noncomputable section

open Bend Dell
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

theorem original (h : 2 ≤ v) (p : Cross.located v x k) (g : v<k) :
    ∃ t : Piece, Bound v t (center k) ∧ Elmwood.offset x k=t.a*center k+t.b := by
  have f := (Elmwood.fee h p).2
  obtain ⟨o,_,e,b⟩ := p
  rcases b with n|⟨j,r,w,hj,jk,hr,_,c,d⟩|n
  · omega
  · let t := cell v j r
    have jv : j ≤ v := by omega
    have e₁ : (w:ℤ)=(v:ℤ)-j := by omega
    have t₀ : Elmwood.offset x k=t.a*center k+t.b := by
      have a := Cross.span_closed k j (by omega)
      have q := Int.ofNat_inj.mpr c
      push_cast [Nat.cast_sub (by omega : j ≤ k+1)] at q
      simp only [t,cell,Elmwood.offset,stamp,Dell.offset,gain,center,← e₁]
      push_cast at e ⊢
      linear_combination e+24*q+4*a+curve k
    refine ⟨t,⟨?_,here hj jv hr,?_,?_,?_,?_⟩,t₀⟩
    · simp only [t,cell,← e₁]
      exact slot h (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    · exact upper_gain (by omega : 1 ≤ (j:ℤ)) (by omega : (j:ℤ) ≤ v) (by omega : (r:ℤ)<j)
    · simp only [t,cell,← e₁]
      exact tight (by omega) (by omega) (by omega) (by omega) (by omega)
    · simp only [t,cell,center,← e₁]
      exact room (by omega) (by omega) (by omega) (by omega) (by omega)
    rw [← t₀]
    apply f.trans
    have h₀ : (err v:ℤ) ≤ 48*((v:ℤ)+1)^2 := by
      unfold err
      push_cast
      nlinarith only [show (2:ℤ) ≤ v by omega]
    unfold center
    linarith only [mul_le_mul_of_nonneg_right h₀ (Int.natCast_nonneg k),sq_nonneg ((v:ℤ)+1)]
  omega

theorem divisor {U : Piece} {R S : ℕ} {X Z P T : ℤ}
    (p : 0 < U.a) (q : X^2=4*Z+29) (c : IsCoprime (R:ℤ) (S:ℤ))
    (f : (R:ℤ)*P=S*Z) (e : (R:ℤ)^2*T=(S:ℤ)^2*(U.a*X+U.b)) :
    U.mass≠0 ∧ R ∣ U.mass := by
  have g : (R:ℤ) ∣ Z := c.dvd_of_dvd_mul_left ⟨_,f.symm⟩
  have u : (R:ℤ) ∣ U.a*X+U.b := c.pow_right.dvd_of_dvd_mul_left
    (show (R:ℤ) ∣ (S:ℤ)^2*(U.a*X+U.b) by
      rw [← e];exact dvd_mul_of_dvd_left (dvd_pow_self _ (by decide)) _)
  exact ⟨Int.natAbs_ne_zero.mpr (Elmwood.nonsquare p),
    Int.natCast_dvd.mp (Elmwood.mass_divisor q g u)⟩

theorem prevent (a : Approved v) (h : 2 ≤ v) (p : Cross.located v x k)
    (q : Cross.located v y l) (kl : k ≤ l) (sp : 0<s) (t : s<r) (cop : r.Coprime s)
    (e : (r:ℤ)^2*(stamp x:ℤ)=(s:ℤ)^2*stamp y) (f : 2*(r:ℤ)*(err v:ℤ) ≤ k)
    (g : (start v:ℤ) ≤ (v+1:ℤ)*center l) : False := by
  have w : 2*(s:ℤ)*(err v:ℤ) ≤ l :=
    (mul_le_mul_of_nonneg_right (by omega : 2*(s:ℤ) ≤ 2*r)
      (by positivity : (0:ℤ) ≤ err v)).trans (by omega)
  have j : v<k := by
    have y : (v:ℤ)<err v := by unfold err;push_cast;nlinarith
    have z : (err v:ℤ) ≤ 2*r*(err v:ℤ) :=
      le_mul_of_one_le_left (by positivity) (by omega)
    omega
  obtain ⟨U,b,i⟩ := original h p j
  obtain ⟨V,c,z⟩ := original h q (by omega)
  obtain ⟨j₁,j₂,j₃⟩ := Elmwood.envelope h p (by omega) f
  obtain ⟨k₁,k₂,k₃⟩ := Elmwood.envelope h q (by omega) w
  have u : (r:ℤ)*core k=s*core l := by
    apply Elmwood.separate j₁ k₁ j₂ j₃
      k₂ k₃
    unfold Elmwood.offset
    linear_combination e
  have v₀ : (r:ℤ)^2*(U.a*center k+U.b)=(s:ℤ)^2*(V.a*center l+V.b) := by
    rw [← i,← z]
    unfold Elmwood.offset
    linear_combination e-((r:ℤ)*core k+s*core l)*u
  have cc : IsCoprime (r:ℤ) (s:ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
    exact cop
  obtain ⟨p₀,p₁⟩ := divisor c.slot.positive (Elmwood.center_eq l) cc u v₀
  obtain ⟨q₀,q₁⟩ := divisor b.slot.positive (Elmwood.center_eq k) cc.symm u.symm v₀.symm
  have u₀ : (r:ℤ)*(center k^2-29)=s*(center l^2-29) := by
    rw [Elmwood.center_eq,Elmwood.center_eq,add_sub_cancel_right,add_sub_cancel_right]
    linear_combination 4*u
  have b₀ : (s:ℤ)*center l ≤ r*center k := by
    have t₁ : (s:ℤ)<r := by omega
    have t₂ : (0:ℤ)<r := by omega
    have a₀ : 0<center k := by unfold center;omega
    apply le_of_pow_le_pow_left₀ (by decide : 2≠0) (by positivity)
    linarith only [congrArg (fun y : ℤ ↦ (r:ℤ)*y) u₀,
      mul_le_mul_of_nonneg_right t₁.le (show 0 ≤ (s:ℤ)*center l^2 by positivity),
      mul_le_mul_of_nonneg_left t₁.le t₂.le]
  exact forbidden a b c (by unfold center;omega) g sp t cop q₁ p₁ q₀ p₀ b₀ u₀ v₀

end
end A366724.Linn
#print axioms A366724.Linn.original
#print axioms A366724.Linn.divisor
#print axioms A366724.Linn.prevent
