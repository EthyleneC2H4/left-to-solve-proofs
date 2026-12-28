import DellCore
import ElmwoodFinal

namespace A366724.Dell
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ} {R S : ℤ}

theorem linear (h : 2 ≤ v) (p : Cross.located v x k) :
    ∃ a b : ℤ, Slot v a b ∧ Elmwood.offset x k=a*center k+b := by
  by_cases z : v=k
  · subst k
    obtain ⟨i,t⟩ := Elmwood.fee h p
    unfold err at t
    push_cast at t
    exact ⟨48,_,special h i t,by unfold center;ring⟩
  obtain ⟨o,_,e,g⟩ := p
  rcases g with n|⟨j,r,w,hj,jk,hr,_,c,d⟩|n
  · omega
  · refine ⟨_,_,slot (j:=j) (r:=r) (w:=w) h (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega),?_⟩
    have a := Cross.span_closed k j (by omega)
    have q := Int.ofNat_inj.mpr c
    push_cast [Nat.cast_sub (by omega : j ≤ k+1)] at q
    unfold Elmwood.offset stamp offset gain center
    push_cast at e ⊢
    linear_combination e+24*q+4*a+curve k
  omega

theorem fixed (h : 2 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (s : 0<S) (t : S<R) (c : IsCoprime R S)
    (e : R^2*(stamp x:ℤ)=S^2*stamp y)
    (f : R*core k=S*core l) : center l ≤ 37*cap v^8 := by
  obtain ⟨a,b,t₁,g⟩ := linear h p
  obtain ⟨u,w,t₂,z⟩ := linear h q
  have d : R*(center k^2-29)=S*(center l^2-29) := by
    rw [Elmwood.center_eq,Elmwood.center_eq,add_sub_cancel_right,add_sub_cancel_right]
    linear_combination 4*f
  have i : R^2*(a*center k+b)=S^2*(u*center l+w) := by
    rw [← g,← z]
    unfold Elmwood.offset
    linear_combination e-(R*core k+S*core l)*f
  have j : R ∣ core l := c.dvd_of_dvd_mul_left ⟨_,f.symm⟩
  have k₁ : R ∣ u*center l+w := c.pow_right.dvd_of_dvd_mul_left
    (show R ∣ S^2*(u*center l+w) by rw [← i];exact dvd_mul_of_dvd_left (dvd_pow_self _ (by decide)) _)
  have k₂ := Elmwood.mass_divisor (Elmwood.center_eq l) j k₁
  have k₃ : R ∣ |w^2-29*u^2| := by
    rcases le_total 0 (w^2-29*u^2) with b|b
    · rwa [abs_of_nonneg b]
    rw [abs_of_nonpos b];exact dvd_neg.mpr k₂
  have sz := (Int.le_of_dvd (abs_pos.mpr (Elmwood.nonsquare t₂.positive)) k₃).trans (norm h t₂)
  exact combined s t sz t₁.positive t₁.usual t₂.positive t₂.usual t₁.limited t₂.limited
    (by unfold center;omega) d i

theorem aligned (h : 2 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (kl : k ≤ l) (s : 0<S) (t : S<R) (c : IsCoprime R S)
    (e : R^2*(stamp x:ℤ)=S^2*stamp y) (f : 2*R*(err v:ℤ) ≤ k) :
    center l ≤ 37*cap v^8 := by
  have w : 2*S*(err v:ℤ) ≤ l :=
    (mul_le_mul_of_nonneg_right (by omega : 2*S ≤ 2*R)
      (by positivity : 0 ≤ (err v:ℤ))).trans (by omega)
  obtain ⟨a,b,d⟩ := Elmwood.envelope h p (by omega) f
  obtain ⟨i,j,m⟩ := Elmwood.envelope h q s w
  apply fixed h p q s t c e
  apply Elmwood.separate a i b d j m
  unfold Elmwood.offset
  linear_combination e


def Restrict (v x m K : ℕ) (u : ℕ → ℕ) :=
  ∀ i j r s : ℕ, i < j → j ≤ v+1 → 0<s → s<r → r.Coprime s →
  r^2*(x+i*m+1)=s^2*(x+j*m+1) →
    (K:ℤ) ≤ ceiling v ∨ u i < 2*r*err v

theorem limited (h : 2 ≤ v) (p : Cross.path v x m u)
    (e : K=u (v+1)) (a : 1000000 ≤ K) (z : 5^v ≤ K^2) :
    Restrict v x m K u := by
  intro i j r s ij jv sp lt cop w
  by_cases m₀ : u i < 2*r*err v
  · exact .inr m₀
  have c : IsCoprime (r:ℤ) (s:ℤ) := by
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Int.natAbs_natCast,Int.natAbs_natCast]
    exact cop
  have y : r^2*(stamp (x+i*m):ℤ)=s^2*(stamp (x+j*m):ℤ) := by
    have f := Int.ofNat_inj.mpr w
    unfold stamp
    push_cast at f ⊢
    linear_combination 24*f
  have t := aligned h (p i (ij.le.trans jv)) (p j jv) (Cross.path_mono p ij.le jv)
    (by exact_mod_cast sp : (0:ℤ)<s) (by exact_mod_cast lt : (s:ℤ)<r) c y
    (by exact_mod_cast le_of_not_gt m₀)
  exact .inl ((Elmwood.capacity h p e a z (by omega) jv).trans (mul_le_mul_of_nonneg_left t
    (by positivity : (0:ℤ) ≤ v+1)))

theorem forced (g : Restrict v x m K u) (z : 5^v ≤ K^2)
    (h : 197 ≤ v) (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*(x+i*m+1)=s^2*(x+j*m+1)) : u i < 2*r*err v := by
  refine (g i j r s ij jv sp lt cop w).resolve_left ?_
  intro a
  have l := (beats h).trans_le (show (5:ℤ)^v ≤ (K:ℤ)^2 by exact_mod_cast z)
  exact l.not_ge (pow_le_pow_left₀ (by positivity) a 2)


def rare (v x m K : ℕ) :=
  ∀ i j r s : ℕ, 0 < i → i<j → j ≤ v+1 → 0<s → s<r → r.Coprime s →
    r^2*(x+i*m+1)=s^2*(x+j*m+1) →
      (K:ℤ) ≤ ceiling v ∨
        (K < 4*(v+1)*err v*r ∧ Nat.gcd (x+i*m+1) (x+j*m+1) <
          (4*(v+1)*err v)^2*K^2)

theorem gaps (h : 2 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (a : 1000000 ≤ K) (z : 5^v ≤ K^2) : rare v x m K := by
  intro i j r s ip ij jv sp lt c w
  rcases limited h p e a z i j r s ij jv sp lt c w with b|b
  · exact .inl b
  right
  have f := Elmwood.numerator h p e a z ip (ij.le.trans jv) b
  refine ⟨f,?_⟩
  let D := Nat.gcd (x+i*m+1) (x+j*m+1)
  let T := 4*(v+1)*err v
  have v' : 0 < D := Nat.gcd_pos_of_pos_left _ (by omega)
  have s₁ : D*r^2 < K^4 := (Elmwood.common (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    v' (by omega) c w).trans_lt (Elmwood.date_bound p e a jv)
  have t := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left f (by decide : 2 ≠ 0)) v'
  refine Nat.lt_of_mul_lt_mul_right (show D*K^2 < T^2*K^2*K^2 from ?_)
  calc
    _ < D*(T*r)^2 := t
    _ = T^2*(D*r^2) := by ring
    _ ≤ T^2*K^4 := Nat.mul_le_mul_left _ s₁.le
    _ = T^2*K^2*K^2 := by ring


theorem uncommon (h : 197 ≤ v) (p : Cross.path v x m u)
    (e : K=u (v+1)) (a : 1000000 ≤ K) (z : 5^v ≤ K^2)
    (ip : 0 < i) (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*(x+i*m+1)=s^2*(x+j*m+1)) :
    K < 4*(v+1)*err v*r ∧ Nat.gcd (x+i*m+1) (x+j*m+1) <
      (4*(v+1)*err v)^2*K^2 := by
  have g := gaps (by omega) p e a z i j r s ip ij jv sp lt cop w
  refine g.resolve_left ?_
  intro b
  have l := (beats h).trans_le (show (5:ℤ)^v ≤ (K:ℤ)^2 by exact_mod_cast z)
  exact l.not_ge (pow_le_pow_left₀ (by positivity) b 2)

end
end A366724.Dell
#print axioms A366724.Dell.linear
#print axioms A366724.Dell.fixed
#print axioms A366724.Dell.aligned
#print axioms A366724.Dell.limited
#print axioms A366724.Dell.forced
#print axioms A366724.Dell.gaps
#print axioms A366724.Dell.uncommon
