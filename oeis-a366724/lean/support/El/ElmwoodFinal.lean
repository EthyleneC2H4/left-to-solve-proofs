import RillFinal
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/- ElmwoodSlot -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

def offset (x k : ℕ) := (stamp x:ℤ)-core k^2
def cap (v : ℕ) := 512*(v+1:ℤ)^3
def A (j r : ℤ) := 48+6*j*(j-1)+12*r
def B (j r w : ℤ) := 24+4*j*(j-1)*(4-2*j)+24*r*(1-j)+24*w-121-A j r

theorem positive (v : ℕ) : 0 < cap v := by unfold cap;positivity
theorem center_eq (k : ℕ) : center k^2=4*core k+29 := by unfold center core;ring

theorem fee (h : 2 ≤ v) (p : Cross.located v x k) :
    0 ≤ offset x k ∧ offset x k ≤ (err v:ℤ)*k := by
  obtain ⟨t,w⟩ := Rigid.slot_cap h p
  have r := w.trans (add_le_add_right (Rigid.upper_W v k) _)
  have l : (2:ℤ) ≤ k := by have := (Local.as_pos p).2.1;omega
  unfold offset stamp err
  push_cast
  constructor <;> linarith only [t,r,l,curve k]

theorem initial (h : 2 ≤ v) (p : Cross.located v x v) :
    0 < (48:ℤ) ∧ 48 ≤ cap v ∧ |offset x v-48*center v| ≤ cap v := by
  obtain ⟨u,w⟩ := fee h p
  unfold center cap
  unfold err at w
  push_cast at w
  rw [abs_le]
  exact ⟨by decide,by linarith only [Int.natCast_nonneg v,sq_nonneg (v:ℤ),
    show 0 ≤ (v:ℤ)^3 by positivity],by
      constructor <;> linarith only [Int.natCast_nonneg v,sq_nonneg (v:ℤ),
        show 0 ≤ (v:ℤ)^3 by positivity,w,u]⟩

theorem bounded {j r w : ℤ} (hj : 1 ≤ j) (jv : j ≤ v) (hr : 0 ≤ r)
    (rj : r < j) (hw : 0 ≤ w) (wv : w ≤ v) :
    0 < A j r ∧ A j r ≤ cap v ∧ |B j r w| ≤ cap v := by
  have t : 0 ≤ j := by omega
  have u := Int.natCast_nonneg v
  have m := pow_le_pow_left₀ t jv 2
  have n := pow_le_pow_left₀ t jv 3
  have z : r*j ≤ (v:ℤ)^2 := by rw [pow_two];gcongr;omega
  have j₀ := mul_nonneg t (show 0 ≤ j-1 by omega)
  have r₀ := mul_nonneg hr t
  have v₂ := sq_nonneg (v:ℤ)
  have v₃ := show 0 ≤ (v:ℤ)^3 by positivity
  have j₂ := sq_nonneg j
  have j₃ := show 0 ≤ j^3 by positivity
  unfold B A cap
  rw [abs_le]
  refine ⟨?_,?_,?_,?_⟩ <;> linarith

theorem linear (h : 2 ≤ v) (p : Cross.located v x k) :
    ∃ a b : ℤ, 0 < a ∧ a ≤ cap v ∧ |b| ≤ cap v ∧ offset x k=a*center k+b := by
  by_cases z : v=k
  · subst k
    obtain ⟨u,t,s⟩ := initial h p
    exact ⟨48,_,u,t,s,by ring⟩
  obtain ⟨o,_,e,g⟩ := p
  rcases g with n|⟨j,r,w,hj,jk,rj,_,c,d⟩|n
  · omega
  · obtain ⟨u,t,s⟩ := bounded (j:=j) (r:=r) (w:=w) (v:=v)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
    refine ⟨_,_,u,t,s,?_⟩
    have a := Cross.span_closed k j (by omega)
    have q := Int.ofNat_inj.mpr c
    push_cast [Nat.cast_sub (by omega : j ≤ k+1)] at q
    unfold offset stamp B A center
    push_cast at e ⊢
    linear_combination e+24*q+4*a+curve k
  omega

end
end A366724.Elmwood
#print axioms A366724.Elmwood.center_eq
#print axioms A366724.Elmwood.fee
#print axioms A366724.Elmwood.bounded
#print axioms A366724.Elmwood.linear
end

/- ElmwoodArithmetic -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

variable {P Q R S U V X Y C D M : ℤ}

theorem nonsquare (c : 0 < C) : D^2-29*C^2 ≠ 0 := by
  intro f
  have t : (D:ℝ)^2=29*(C:ℝ)^2 := by exact_mod_cast sub_eq_zero.mp f
  have k := Nat.Prime.irrational_sqrt (by decide : Nat.Prime 29)
  apply k.ne_rational |D| C
  have a : 0 < (C:ℝ) := by exact_mod_cast c
  rw [Int.cast_abs]
  have b : (|(D:ℝ)|/C)^2=29 := by
    rw [div_pow,sq_abs,t]
    field_simp
  rw [show (↑(29:ℕ):ℝ)=29 by norm_num]
  calc
    _ = Real.sqrt ((|(D:ℝ)|/C)^2) := by rw [b]
    _ = _ := Real.sqrt_sq (by positivity)

theorem mass_divisor (t : Y^2=4*V+29) (e : R ∣ V) (f : R ∣ C*Y+D) :
    R ∣ D^2-29*C^2 := by
  rw [show D^2-29*C^2=(C*Y+D)*(D-C*Y)+V*(4*C^2) by
    linear_combination C^2*t]
  exact dvd_add (dvd_mul_of_dvd_left f _) (dvd_mul_of_dvd_left e _)

theorem factor_bound (c : 0 < C) (m : C ≤ M) (z : |D| ≤ M)
    (f : R ∣ D^2-29*C^2) : R ≤ 30*M^2 := by
  have d : R ∣ |D^2-29*C^2| := by
    rcases le_total 0 (D^2-29*C^2) with t|t
    · rwa [abs_of_nonneg t]
    rw [abs_of_nonpos t];exact dvd_neg.mpr f
  have k := Int.le_of_dvd (abs_pos.mpr (nonsquare (D:=D) c)) d
  apply le_trans k
  have t := pow_le_pow_left₀ (abs_nonneg _) z 2
  rw [sq_abs] at t
  rw [abs_le]
  constructor <;> linarith only [t,pow_le_pow_left₀ c.le m 2,sq_nonneg C,sq_nonneg D,sq_nonneg M]

theorem slope_size (cop : IsCoprime R S) (a : R*U=S*V)
    (b : R^2*P=S^2*(C*Y+D)) (t : Y^2=4*V+29)
    (c : 0 < C) (m : C ≤ M) (z : |D| ≤ M) :
    R ≤ 30*M^2 := by
  have e : R ∣ V := cop.dvd_of_dvd_mul_left ⟨_,a.symm⟩
  have f : R ∣ C*Y+D := cop.pow_right.dvd_of_dvd_mul_left
    (show R ∣ S^2*(C*Y+D) by rw [← b];exact dvd_mul_of_dvd_left (dvd_pow_self _ (by decide)) _)
  exact factor_bound c m z (mass_divisor t e f)

theorem clear_X (a : R*(X^2-29)=S*(Y^2-29))
    (b : R^2*(U*X+V)=S^2*(C*Y+D)) :
    X ∣ (R^2*V-S^2*D)^2+29*(R-S)*S^3*C^2 := by
  let W := R^2*V-S^2*D
  refine ⟨(R*S^3*C^2-R^4*U^2)*X-2*R^2*U*W,?_⟩
  unfold W
  linear_combination -S^3*C^2*a+
    (R^2*(U*X+V)-S^2*D+S^2*C*Y)*b

theorem constant (s : 0 < S) (l : S < R) (c : 0 < C) (m : C ≤ M)
    (v : |V| ≤ M) (d : |D| ≤ M) :
    0 < (R^2*V-S^2*D)^2+29*(R-S)*S^3*C^2 ∧
      (R^2*V-S^2*D)^2+29*(R-S)*S^3*C^2 ≤ 33*R^4*M^2 := by
  have r : 0<R := by omega
  have z : 0<R-S := by omega
  have mp : 0<M := by omega
  have u : |R^2*V-S^2*D| ≤ 2*R^2*M := by
    refine (abs_sub _ _).trans ?_
    rw [abs_mul,abs_mul,abs_of_nonneg (sq_nonneg R),abs_of_nonneg (sq_nonneg S)]
    rw [show 2*R^2*M=R^2*M+R^2*M by ring]
    gcongr
  have b := pow_le_pow_left₀ (abs_nonneg _) u 2
  rw [sq_abs] at b
  have k : 29*(R-S)*S^3*C^2 ≤ 29*R*R^3*M^2 := by gcongr;omega
  exact ⟨by positivity,by linarith only [b,k]⟩

end
end A366724.Elmwood
#print axioms A366724.Elmwood.nonsquare
#print axioms A366724.Elmwood.slope_size
#print axioms A366724.Elmwood.clear_X
#print axioms A366724.Elmwood.constant
end

/- ElmwoodHeight -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

variable {P Q R S U V X Y C D M : ℤ}

def height (v : ℕ) := 33*(30*cap v^2)^5*cap v^2

theorem comparable (s : 0<S) (l : S<R) (x : 0<X) (_y : 0<Y)
    (d : R*(X^2-29)=S*(Y^2-29)) : Y ≤ R*X := by
  have r : 1 ≤ R := by omega
  have u : Y^2 ≤ S*Y^2 := le_mul_of_one_le_left (sq_nonneg _) (by omega)
  have p : R ≤ R^2 := by nlinarith only [r]
  have q := mul_le_mul_of_nonneg_right p (sq_nonneg X)
  by_contra! h
  have g := pow_lt_pow_left₀ h (by positivity) (by decide : 2≠0)
  linarith only [d,l,u,q,g]

theorem fixed (h : 2 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (s : 0<S) (t : S<R) (c : IsCoprime R S)
    (e : R^2*(stamp x:ℤ)=S^2*stamp y)
    (f : R*core k=S*core l) : center l ≤ height v := by
  obtain ⟨a,b,_,_,b₀,g⟩ := linear h p
  obtain ⟨u,w,u₀,c₀,w₀,z⟩ := linear h q
  have d : R*(center k^2-29)=S*(center l^2-29) := by
    rw [center_eq,center_eq,add_sub_cancel_right,add_sub_cancel_right]
    linear_combination 4*f
  have i : R^2*(a*center k+b)=S^2*(u*center l+w) := by
    rw [← g,← z]
    unfold offset
    linear_combination e-(R*core k+S*core l)*f
  have r := slope_size c f i (center_eq l) u₀ c₀ w₀
  obtain ⟨j,m⟩ := constant s t u₀ c₀ b₀ w₀
  have b₁ := (Int.le_of_dvd j (clear_X d i)).trans m
  have a₀ : 0 < R := by omega
  have x₀ : 0 < center k := by unfold center;omega
  have y₀ : 0 < center l := by unfold center;omega
  calc
    _ ≤ R*center k := comparable s t x₀ y₀ d
    _ ≤ R*(33*R^4*cap v^2) := mul_le_mul_of_nonneg_left b₁ a₀.le
    _ = 33*R^5*cap v^2 := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ a₀.le r 5) (by decide : (0:ℤ) ≤ 33)) (sq_nonneg _)

theorem separate (x : 0 < X) (y : 0 < Y)
    (l : 0 ≤ P) (r : P ≤ X) (g : 0 ≤ Q) (t : Q ≤ Y)
    (f : X^2+P=Y^2+Q) : X=Y := by
  rcases lt_trichotomy X Y with h|h|h
  · have s := pow_le_pow_left₀ (show 0 ≤ X+1 by omega) (by omega : X+1 ≤ Y) 2
    linarith
  · exact h
  have s := pow_le_pow_left₀ (show 0 ≤ Y+1 by omega) (by omega : Y+1 ≤ X) 2
  linarith

theorem envelope (h : 2 ≤ v) (p : Cross.located v x k)
    (r : 0<R) (f : 2*R*(err v:ℤ) ≤ k) :
    0 < R*core k ∧ 0 ≤ R^2*offset x k ∧ R^2*offset x k ≤ R*core k := by
  obtain ⟨g,t⟩ := fee h p
  have m : 96 ≤ err v := by unfold err;omega
  have l : 2*(err v:ℤ) ≤ 2*R*(err v:ℤ) :=
    mul_le_mul_of_nonneg_right (by omega) (by positivity)
  have a : (4:ℤ) ≤ k := by omega
  have j := Spire.pos (by omega : 3 ≤ k)
  refine ⟨by positivity,by positivity,?_⟩
  have q : R*offset x k ≤ core k := by
    unfold core
    nlinarith only [mul_le_mul_of_nonneg_left t r.le,mul_le_mul_of_nonneg_right f
      (Int.natCast_nonneg k),a]
  rw [pow_two,mul_assoc]
  exact mul_le_mul_of_nonneg_left q r.le

theorem aligned (h : 2 ≤ v) (p : Cross.located v x k) (q : Cross.located v y l)
    (kl : k ≤ l) (s : 0<S) (t : S<R) (c : IsCoprime R S)
    (e : R^2*(stamp x:ℤ)=S^2*stamp y) (f : 2*R*(err v:ℤ) ≤ k) :
    center l ≤ height v := by
  have w : 2*S*(err v:ℤ) ≤ l :=
    (mul_le_mul_of_nonneg_right (by omega : 2*S ≤ 2*R)
      (by positivity : 0 ≤ (err v:ℤ))).trans (by omega)
  obtain ⟨a,b,d⟩ := envelope h p (by omega) f
  obtain ⟨i,j,m⟩ := envelope h q s w
  apply fixed h p q s t c e
  apply separate a i b d j m
  unfold offset
  linear_combination e

end
end A366724.Elmwood
#print axioms A366724.Elmwood.fixed
#print axioms A366724.Elmwood.envelope
#print axioms A366724.Elmwood.aligned
end

/- ElmwoodWide -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}

variable {P Q R S U V X Y C D M : ℤ}

def ceiling (v : ℕ) := (v+1:ℤ)*height v
def fixed_part : ℤ := 33*30^5*512^12

theorem bound_eq (v : ℕ) : ceiling v=fixed_part*(v+1:ℤ)^37 := by
  unfold ceiling fixed_part height cap
  ring

theorem lift (t : 394 ≤ v) :
    ((v:ℤ)+1+1)^74 ≤ 5*((v:ℤ)+1)^74 := by
  have h : 395*((v:ℤ)+1+1) ≤ 396*((v:ℤ)+1) := by omega
  have m := pow_le_pow_left₀ (by positivity) h 74
  rw [mul_pow,mul_pow] at m
  apply le_of_mul_le_mul_left _ (show 0 < (395:ℤ)^74 by decide)
  refine m.trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (by decide +kernel) (by positivity)

set_option maxRecDepth 5000 in
theorem beats (t : 394 ≤ v) : ceiling v^2 < (5:ℤ)^v := by
  induction v,t using Nat.le_induction with
  | base => decide +kernel
  | succ v t ih =>
    rw [pow_succ 5 v]
    rw [bound_eq,mul_pow,← pow_mul] at ih ⊢
    rw [Nat.cast_succ]
    have b := mul_le_mul_of_nonneg_left (lift t) (sq_nonneg fixed_part)
    exact b.trans_lt (by
      rw [mul_left_comm, mul_comm ((5:ℤ)^v)]
      exact mul_lt_mul_of_pos_left ih (by decide))

theorem capacity (h : 2 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (a : 1000000 ≤ K) (z : 5^v ≤ K^2) (l : 1 ≤ j) (w : j ≤ v+1) :
    (K:ℤ) ≤ (v+1:ℤ)*center (u j) := by
  have g := (Cross.path_mono p w le_rfl).trans_eq e.symm
  have c := Rill.zoom (Rill.margin a z) h p e l w
  exact (Rill.weaken (by omega) (by unfold center;omega) (by omega) c
    (by unfold center;omega)).1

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
  exact .inl ((capacity h p e a z (by omega) jv).trans (mul_le_mul_of_nonneg_left t
    (by positivity : (0:ℤ) ≤ v+1)))

theorem forced (g : Restrict v x m K u) (z : 5^v ≤ K^2)
    (h : 394 ≤ v) (ij : i<j) (jv : j ≤ v+1) (sp : 0<s) (lt : s<r) (cop : r.Coprime s)
    (w : r^2*(x+i*m+1)=s^2*(x+j*m+1)) : u i < 2*r*err v := by
  refine (g i j r s ij jv sp lt cop w).resolve_left ?_
  intro a
  have l := (beats h).trans_le (show (5:ℤ)^v ≤ (K:ℤ)^2 by exact_mod_cast z)
  exact l.not_ge (pow_le_pow_left₀ (by positivity) a 2)

end
end A366724.Elmwood
#print axioms A366724.Elmwood.beats
#print axioms A366724.Elmwood.capacity
#print axioms A366724.Elmwood.limited
#print axioms A366724.Elmwood.forced
end

/- ElmwoodDate -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}


theorem numerator (h : 2 ≤ v) (p : Cross.path v x m u) (e : K=u (v+1))
    (a : 1000000 ≤ K) (z : 5^v ≤ K^2)
    (y : 0 < i) (w : i ≤ v+1) (b : u i < 2*r*err v) :
    K < 4*(v+1)*err v*r := by
  have c := capacity h p e a z y w
  unfold center at c
  have f : 2*(u i:ℤ)+1 < 4*(r:ℤ)*err v := by
    have t : (u i:ℤ)<2*r*err v := by exact_mod_cast b
    linarith only [show 1+(u i:ℤ) ≤ 2*r*err v by omega]
  have q : (K:ℤ) < 4*(v+1:ℤ)*err v*r := by
    linarith only [c,mul_lt_mul_of_pos_left f (by positivity : (0:ℤ)<v+1)]
  exact_mod_cast q

theorem date_bound (p : Cross.path v x m u) (e : K=u (v+1))
    (a : 1000000 ≤ K) (jv : j ≤ v+1) : x+j*m+1 < K^4 := by
  have h := (Cross.enclosure (p (v+1) le_rfl)).2
  rw [← e] at h
  have f := h.trans_le (Bend.outer (by omega : 3 ≤ K)).2
  have t := Nat.mul_le_mul_right m jv
  have b := pow_le_pow_left₀ (by positivity : (0:ℤ) ≤ K+2)
    (by omega : (K:ℤ)+2 ≤ 2*K) 4
  have r : (x:ℤ)+j*(m:ℤ)+1 < (K:ℤ)^4 := by
    push_cast at f
    have q : (j:ℤ)*m ≤ (v+1:ℤ)*m := by exact_mod_cast t
    linarith only [f,q,b,show 0 ≤ (K:ℤ)^4 by positivity]
  exact_mod_cast r

theorem common {D n t : ℕ} (dn : D ∣ n) (dt : D ∣ t) (f : 0 < D) (g : 0 < t)
    (cop : r.Coprime s) (w : r^2*n=s^2*t) : D*r^2 ≤ t := by
  obtain ⟨a,rfl⟩ := dn
  obtain ⟨b,rfl⟩ := dt
  have l : r^2*a=s^2*b := by
    apply Nat.eq_of_mul_eq_mul_left f
    linear_combination w
  have u : r^2 ∣ b := ((cop.pow_left 2).pow_right 2).dvd_of_dvd_mul_left ⟨a,l.symm⟩
  exact Nat.le_of_dvd g (Nat.mul_dvd_mul_left D u)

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
  have f := numerator h p e a z ip (ij.le.trans jv) b
  refine ⟨f,?_⟩
  let D := Nat.gcd (x+i*m+1) (x+j*m+1)
  let T := 4*(v+1)*err v
  have v' : 0 < D := Nat.gcd_pos_of_pos_left _ (by omega)
  have s₁ : D*r^2 < K^4 := (common (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_right _ _)
    v' (by omega) c w).trans_lt (date_bound p e a jv)
  have t := Nat.mul_lt_mul_of_pos_left (Nat.pow_lt_pow_left f (by decide : 2 ≠ 0)) v'
  refine Nat.lt_of_mul_lt_mul_right (show D*K^2 < T^2*K^2*K^2 from ?_)
  calc
    _ < D*(T*r)^2 := t
    _ = T^2*(D*r^2) := by ring
    _ ≤ T^2*K^4 := Nat.mul_le_mul_left _ s₁.le
    _ = T^2*K^2*K^2 := by ring

end
end A366724.Elmwood
#print axioms A366724.Elmwood.numerator
#print axioms A366724.Elmwood.date_bound
#print axioms A366724.Elmwood.common
#print axioms A366724.Elmwood.gaps
end

/- ElmwoodGate -/
section
namespace A366724.Elmwood
open Finset 
noncomputable section

open Bend
open Rill (center)
variable {v x y k l m i j a b r s K : ℕ} {u : ℕ → ℕ}


theorem uncommon (h : 394 ≤ v) (p : Cross.path v x m u)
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

theorem dates (h : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (e : K=u (v+1)) (a : 1000000 ≤ K) :
    Rill.separation v x m K u ∧ Rill.powers v x m ∧ Restrict v x m K u ∧ rare v x m K := by
  have z : 5^v ≤ K^2 := by rw [e];exact Vine.square hm p (by rwa [← e])
  have g := Rill.combine p e h a z
  exact ⟨g,Rill.all_pairs g a z,limited h p e a z,gaps h p e a z⟩

end
end A366724.Elmwood
#print axioms A366724.Elmwood.uncommon
#print axioms A366724.Elmwood.dates
end
