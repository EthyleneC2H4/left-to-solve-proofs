import VineMother
import LinnBridge
import RheaTest

namespace A366724.Rhea
open Finset 
noncomputable section

open Bend Dell Linn
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

theorem prevent (a : Done v) (b₁ : v ≤ 196) (h : 2 ≤ v) (p : Cross.located v x k)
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
  exact excludes a b₁ b c (by unfold center;omega) g sp t cop q₁ p₁ q₀ p₀ b₀ u₀ v₀

def Tested (v : ℕ) := Approved v ∨ Done v ∨ 197 ≤ v

theorem forced (test : Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*(x+i*m+1)=s^2*(x+j*m+1)) : u i < 2*r*err v := by
  obtain ⟨k₀,k₁,z⟩ := Vine.stages h hm p
  by_cases d : 197 ≤ v
  · exact Dell.forced (Dell.limited h p rfl k₀.le z) z d ij jv sp lt cop w
  have y : (r:ℤ)^2*(stamp (x+i*m):ℤ)=(s:ℤ)^2*stamp (x+j*m) := by
    have f := Int.ofNat_inj.mpr w
    unfold stamp
    push_cast at f ⊢
    linear_combination 24*f
  have g : (start v:ℤ) ≤ (v+1:ℤ)*center (u j) :=
    le_trans (show (start v:ℤ) ≤ (u (v+1):ℤ) by
      exact_mod_cast (max_le (show 1000001 ≤ u (v+1) by omega) k₁ : start v ≤ u (v+1)))
      (Elmwood.capacity h p rfl k₀.le z (by omega) jv)
  by_contra! o
  have f : 2*(r:ℤ)*(err v:ℤ) ≤ u i := by exact_mod_cast o
  have l := Cross.path_mono p ij.le jv
  rcases test with a|a|a
  · exact Linn.prevent a h (p i (ij.le.trans jv)) (p j jv) l sp lt cop y f g
  · exact Rhea.prevent a (by omega) h (p i (ij.le.trans jv)) (p j jv) l sp lt cop y f g
  exact d a

theorem uncommon (test : Tested v) (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (ip : 0 < i) (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*(x+i*m+1)=s^2*(x+j*m+1)) :
    let K := u (v+1)
    K < 4*(v+1)*err v*r ∧ Nat.gcd (x+i*m+1) (x+j*m+1) <
      (4*(v+1)*err v)^2*K^2 := by
  intro K
  obtain ⟨k₀,_,z⟩ := Vine.stages h hm p
  have b := forced test h hm p ij jv sp lt cop w
  have f := Elmwood.numerator h p rfl k₀.le z ip (ij.le.trans jv) b
  refine ⟨f,?_⟩
  let D := Nat.gcd (x+i*m+1) (x+j*m+1)
  let T := 4*(v+1)*err v
  have v' : 0 < D := Nat.gcd_pos_of_pos_left _ (by omega)
  have s₁ : D*r^2 < K^4 := (Elmwood.common (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    v' (by omega) cop w).trans_lt (Elmwood.date_bound p rfl k₀.le jv)
  have t := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left f (by decide : 2 ≠ 0)) v'
  refine Nat.lt_of_mul_lt_mul_right (show D*K^2 < T^2*K^2*K^2 from ?_)
  calc
    _ < D*(T*r)^2 := t
    _ = T^2*(D*r^2) := by ring
    _ ≤ T^2*K^4 := Nat.mul_le_mul_left _ s₁.le
    _ = T^2*K^2*K^2 := by ring

end
end A366724.Rhea
#print axioms A366724.Rhea.prevent
#print axioms A366724.Rhea.forced
#print axioms A366724.Rhea.uncommon
