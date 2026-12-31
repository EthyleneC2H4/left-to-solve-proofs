import LupinTripCore

/- LupinFactor -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

def A (s : ℤ) := 84*s^2-29
def B (s : ℤ) := 270*s^3-87*s-1728
def C (s : ℤ) := 4060*(9*s)^2+10160640*(9*s)+7569
def E (s : ℤ) := 11368*(9*s)+28449792
def common (s : ℤ) := Int.gcd (A s) (B s)

theorem factors (s : ℤ) :
    C s*A s-E s*B s=49161021075 ∧ 28*B s-90*s*A s=174*s-48384 := by
  unfold A B C E
  constructor <;> ring

theorem odd_coprime (s : ℤ) : IsCoprime (common s:ℤ) 3 := by
  have i : IsCoprime (A s) 3 := by
    refine ⟨1,10-28*s^2,?_⟩
    unfold A;ring
  exact i.of_isCoprime_of_dvd_left (Int.gcd_dvd_left _ _)

theorem certificate (s : ℤ) :
    common s ∣ 5462335675 ∧ (common s:ℤ) ∣ 174*s-48384 := by
  have p : (common s:ℤ) ∣ A s := Int.gcd_dvd_left _ _
  have q : (common s:ℤ) ∣ B s := Int.gcd_dvd_right _ _
  obtain ⟨m,n⟩ := factors s
  constructor
  · have t : (common s:ℤ) ∣ 3^2 * 5462335675 := by
      rw [show (3:ℤ)^2*5462335675=49161021075 by decide,← m]
      exact dvd_sub (dvd_mul_of_dvd_right p _) (dvd_mul_of_dvd_right q _)
    have v := (odd_coprime s).pow_right.dvd_of_dvd_mul_left t
    exact_mod_cast v
  rw [← n]
  exact dvd_sub (dvd_mul_of_dvd_right q _) (dvd_mul_of_dvd_right p _)

theorem check {q : ℕ} (h : q∣5462335675) : 5*q ≤ 36*(1601029491%q)+18 := by
  obtain ⟨a,b,i,j,rfl⟩ := Nat.dvd_mul.mp (show q∣5^2*(659*331553) from h)
  obtain ⟨c,f,u,v,rfl⟩ := Nat.dvd_mul.mp j
  obtain ⟨k,b,rfl⟩ := (Nat.dvd_prime_pow (by decide : Nat.Prime 5)).mp i
  have l := (show Nat.Prime 659 by norm_num).eq_one_or_self_of_dvd _ u
  have g := (show Nat.Prime 331553 by norm_num).eq_one_or_self_of_dvd _ v
  rcases l with rfl|rfl <;> rcases g with rfl|rfl <;> interval_cases k <;> decide

end
end A366724.Lupin
#print axioms A366724.Lupin.factors
#print axioms A366724.Lupin.odd_coprime
#print axioms A366724.Lupin.certificate
#print axioms A366724.Lupin.check
end

/- LupinDenominator -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem denominator_small {s : ℤ} (a : 480<9*s) (b : (9*s)%4=2) :
    5*(common s:ℤ) ≤ 9*s := by
  let n := ((s-2)/4).toNat
  have t : s=4*(n:ℤ)+2 := by unfold n;omega
  obtain ⟨f,e⟩ := certificate s
  have j : (common s:ℤ) ∣ 5462335675 := by exact_mod_cast f
  have w := (show IsCoprime (5462335675:ℤ) 696 from
    Int.isCoprime_iff_gcd_eq_one.mpr (by decide)).of_isCoprime_of_dvd_left j
  have m : (common s:ℤ) ∣ (n:ℤ)-1601029491 := by
    apply w.dvd_of_dvd_mul_left
    rw [show 696*((n:ℤ)-1601029491)=(174*s-48384)-5462335675*204 by rw [t];ring]
    exact dvd_sub e (dvd_mul_of_dvd_left j _)
  have v : n%common s=1601029491%common s := by
    apply Int.ofNat_injective
    change (↑(n%common s):ℤ)=↑(1601029491%common s:ℕ)
    rw [Int.natCast_emod,Int.natCast_emod,Int.emod_eq_emod_iff_emod_sub_eq_zero]
    exact Int.emod_eq_zero_of_dvd m
  have i := check f
  have z := Nat.mod_le n (common s)
  omega

theorem slope_num {s : ℤ} (h : 480<9*s)
    (p : Yarrow.dup (9*s) x (tx (9*s))) :
    4*(A s:ℚ)^2*(x+2*(29-72*(s:ℚ)^2))=(B s:ℚ)^2 := by
  have y := Sorrel.slope h p
  unfold mark at y
  unfold A B
  push_cast at y ⊢
  linear_combination y/6561

theorem large_den {s : ℤ} (h : 480<9*s) (e : (9*s)%4=2)
    (v₀ : 0<v) (f : 4*A s^2*(u+2*(29-72*s^2)*v)=B s^2*v) :
    25*(9*s)^2 ≤ v := by
  have p : (9*s)^2 ≤ A s := by unfold A;nlinarith
  have g : 0< A s := by nlinarith
  have w : 0<(common s:ℤ) := by
    unfold common
    exact_mod_cast Int.gcd_pos_of_ne_zero_left (B s) g.ne'
  obtain ⟨i,j,c,a,b⟩ := Int.exists_gcd_one (Int.gcd_pos_of_ne_zero_left (B s) g.ne')
  change A s=i*(common s:ℤ) at a
  change B s=j*(common s:ℤ) at b
  have q : i^2 ∣ v := by
    apply (Int.isCoprime_iff_gcd_eq_one.mpr c).pow_left.pow_right.dvd_of_dvd_mul_left (y:=j^2)
    refine ⟨4*(u+2*(29-72*s^2)*v),?_⟩
    apply mul_left_cancel₀ (pow_ne_zero 2 w.ne')
    rw [a,b] at f
    linear_combination -f
  have t : 5*(9*s) ≤ i := by
    apply le_of_mul_le_mul_right _ w
    linarith only [mul_le_mul_of_nonneg_right (denominator_small h e) (show 0≤9*s by omega),p,a]
  linarith only [Int.le_of_dvd v₀ q,pow_le_pow_left₀ (by omega) t 2]

end
end A366724.Lupin
#print axioms A366724.Lupin.denominator_small
#print axioms A366724.Lupin.slope_num
#print axioms A366724.Lupin.large_den
end

/- LupinSection -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem section_two (g : 480<d) (n : T≠0) (t : coord T=tx d) :
    Yarrow.dup d (coord (T+T)) (tx d) := by
  rw [← t]
  obtain ⟨x,y,w,rfl⟩ := real_affine g n
  exact real_twice g w

theorem section_growth (g : 480<d) (n : T≠0) (t : coord T=tx d)
    (f : 9∣d) (e : d%4=2) : ht T ≤ 3*d^2 ∧ 25*d^4 ≤ ht (T+T) := by
  obtain ⟨s,rfl⟩ := f
  have p : tx (9*s)=↑(29-72*s^2:ℤ) := by
    unfold tx
    push_cast
    ring
  constructor
  · have l := Nettle.bounded g n (i:=29-72*s^2) (j:=1) (by decide)
      (by rw [t,p];norm_num)
    linarith only [l,pow_le_pow_left₀ (by decide) g.le 2]
  have q : T+T≠0 := fun k ↦ n (real_no_two g k)
  obtain ⟨P,j,_,_⟩ := recover g q
  have m := slope_num g (section_two g n t)
  rw [← j,Base.X] at m
  have w : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have r : 4*A s^2*(P.u+2*(29-72*s^2)*P.v)=B s^2*P.v := by
    apply Int.cast_injective (α:=ℚ)
    field_simp at m
    push_cast
    linear_combination m
  rw [num_eq q j]
  have h := large_den g e P.vp r
  linarith only [mul_le_mul_of_nonneg_left h (sq_nonneg (9*s)),P.lower]

end
end A366724.Lupin
#print axioms A366724.Lupin.section_two
#print axioms A366724.Lupin.section_growth
end

/- LupinGrowth -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem upper_two (g : 480<d) (p : R≠0) : ht (R+R) ≤ (30*ht R*ht R)^2 := by
  have n : R+R≠0 := fun e ↦ p (real_no_two g e)
  obtain ⟨A,v,_,_⟩ := recover g p
  obtain ⟨I,y,_,_⟩ := recover g n
  have x := twice_base g p v y
  rw [num_eq n y,num_eq p v]
  exact (Clover.doubles g le_rfl x).2

theorem upper_three (g : 480<d) (a : room d) (p : R≠0)
    (z : ht R ≤ 3*d^2) : ht ((3:ℤ) • R) < 1000*d^22 := by
  have n : R+R≠0 := fun e ↦ p (real_no_two g e)
  have t := Clover.unequal g n p (Myrtle.Curve.different g a p)
  rw [add_sub_cancel_right] at t
  have f := Clover.hpos g R
  have j := Clover.hpos g (R+R)
  have v : ht (R+R+R) ≤ 729000000*ht R^9 := by
    apply le_of_mul_le_mul_right _ f
    have q := pow_le_pow_left₀ (by positivity) (upper_two g p) 2
    linarith only [t,mul_le_mul_of_nonneg_right q (sq_nonneg (ht R))]
  have h := pow_le_pow_left₀ (by decide) g.le 4
  rw [show (3:ℤ)=1+1+1 by decide,add_zsmul,add_zsmul,one_zsmul]
  have dp : 0<d := by omega
  linarith only [v,pow_le_pow_left₀ f.le z 9,
    mul_le_mul_of_nonneg_right h (by positivity : (0:ℤ) ≤ d^18),show 0<d^18 by positivity]

def X (T : (W d).Point) (k : ℕ) := ht (k • T)

theorem recurrence (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : T∈triples T) (z : ht T≤3*d^2) (k : ℕ) :
    4*(X T k)^4 ≤ d^6*X T (k+k) ∧
    X T (k+k)*X T (k+1+(k+1)) ≤ (90*d^2*X T (k+k+1))^2 := by
  have v := (triples T).nsmul_mem r k
  have s := (triples T).add_mem ((triples T).add_mem v v) r
  have y := tr_pair_height g t c s r
  have u := tr_doubled g t c v
  rw [show k • T+k • T+T+T=k • T+T+(k • T+T) by abel,add_sub_cancel_right,
    mul_comm (ht _) (ht _)] at y
  simp only [X,add_smul,one_smul]
  refine ⟨u.1.trans (mul_le_mul_of_nonneg_right c.top (Clover.hpos g _).le),?_⟩
  apply y.trans
  have h := Clover.hpos g (k • T+k • T+T)
  apply pow_le_pow_left₀ (by have := Clover.hpos g T;positivity)
  linarith only [mul_le_mul_of_nonneg_left z h.le]

end
end A366724.Lupin
#print axioms A366724.Lupin.upper_two
#print axioms A366724.Lupin.upper_three
#print axioms A366724.Lupin.recurrence
end

/- LupinPowers -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

variable {d a b x y z u v : ℤ}

theorem grow_odd (w : 0<z)
    (p : 4*x^4≤d^6*u) (q : 4*y^4≤d^6*v) (h : u*v≤(90*d^2*z)^2) :
    4*x^2*y^2 ≤ 90*d^8*z := by
  apply le_of_sq_le_sq _ (by positivity)
  linarith only [mul_le_mul p q (by positivity) ((show 0≤4*x^4 by positivity).trans p),
    mul_le_mul_of_nonneg_left h (by positivity : (0:ℤ)≤d^12)]

theorem grow_three (g : 480<d) (w : 0<z)
    (l : 25*d^4 ≤ x) (p : 4*x^4≤d^6*y) (q : x*y≤(90*d^2*z)^2) :
    25*d^5 ≤ z := by
  have t : 0<d := by omega
  apply le_of_sq_le_sq _ w.le
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<8100*d^10 by positivity)
  linarith only [pow_le_pow_left₀ (by positivity) l 5,
    mul_le_mul_of_nonneg_right p ((show 0≤25*d^4 by positivity).trans l),
    mul_le_mul_of_nonneg_left q (by positivity : (0:ℤ)≤d^6),show 0≤d^20 by positivity]

theorem even_four (g : 480<d) (a : 25*d^4 ≤ x) (p : 4*x^4≤d^6*z) :
    1000*d^10 ≤ z := by
  have t : 0<d := by omega
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<d^6 by positivity)
  linarith only [p,pow_le_pow_left₀ (by positivity) a 4,show 0≤d^16 by positivity]

theorem odd_four (g : 480<d) (a : 25*d^4 ≤ x) (b : 25*d^5 ≤ y) (p : 4*x^2*y^2≤90*d^8*z) :
    1000*d^10 ≤ z := by
  have t : 0<d := by omega
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<90*d^8 by positivity)
  linarith only [p,pow_le_pow_left₀ (by positivity) (mul_le_mul a b
    (by positivity) ((show 0≤25*d^4 by positivity).trans a)) 2,show 0≤d^18 by positivity]

theorem even_seven (g : 480<d) (a : 1000*d^10 ≤ x) (p : 4*x^4≤d^6*z) :
    1000*d^22 ≤ z := by
  have t : 0<d := by omega
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<d^6 by positivity)
  linarith only [p,pow_le_pow_left₀ (by positivity) a 4,
    show d^28 ≤ d^40 from pow_le_pow_right₀ (by omega) (by decide),show 0≤d^28 by positivity]

theorem odd_seven (g : 480<d) (a : 25*d^5 ≤ x) (b : 1000*d^10 ≤ y)
    (p : 4*x^2*y^2≤90*d^8*z) : 1000*d^22 ≤ z := by
  have t : 0<d := by omega
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<90*d^8 by positivity)
  linarith only [p,pow_le_pow_left₀ (by positivity) (mul_le_mul a b
    (by positivity) ((show 0≤25*d^5 by positivity).trans a)) 2,show 0≤d^30 by positivity]

end
end A366724.Lupin
#print axioms A366724.Lupin.grow_odd
#print axioms A366724.Lupin.grow_three
#print axioms A366724.Lupin.even_four
#print axioms A366724.Lupin.odd_four
#print axioms A366724.Lupin.even_seven
#print axioms A366724.Lupin.odd_seven
end

/- LupinRange -/
section
namespace A366724.Lupin
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

theorem grow (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : T∈triples T) (z : ht T≤3*d^2) (f : 25*d^4 ≤ ht (T+T)) :
    ∀ k : ℕ, 2≤k → 25*d^4 ≤ X T k ∧ (3≤k → 25*d^5 ≤ X T k) ∧
      (4≤k → 1000*d^10 ≤ X T k) ∧ (7≤k → 1000*d^22 ≤ X T k) := by
  have y : 25*d^4 ≤ X T 2 := by simpa only [X,two_smul] using f
  have a : 25*d^4 ≤ 25*d^5 := by
    exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ (by omega) (by decide)) (by decide)
  have b : 25*d^5 ≤ 1000*d^10 := by
    have e : 0<d := by omega
    exact mul_le_mul (by decide) (pow_le_pow_right₀ (by omega) (by decide))
      (by positivity) (by decide)
  have rec₁ := recurrence g t c r z
  have rec₂ (k : ℕ) := grow_odd (show 0<X T (k+k+1) from Clover.hpos g _)
    (rec₁ k).1 (rec₁ (k+1)).1 (rec₁ k).2
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro p
    by_cases h : k=2
    · subst k
      exact ⟨y,by omega,by omega,by omega⟩
    by_cases j : k=3
    · subst k
      have u : 25*d^5 ≤ X T 3 := grow_three g (Clover.hpos g _) y (rec₁ 2).1 (rec₁ 1).2
      exact ⟨a.trans u,fun _ ↦ u,by omega,by omega⟩
    let m := k/2
    have l : 2≤m := by unfold m;omega
    have n := ih m (by unfold m;omega) l
    have o := ih (m+1) (by unfold m;omega) (by omega)
    rcases show k=m+m ∨ k=m+m+1 by unfold m;omega with u|u
    · rw [u]
      have x := even_four g n.1 (rec₁ m).1
      exact ⟨a.trans (b.trans x),fun _ ↦ b.trans x,fun _ ↦ x,
        fun _ ↦ even_seven g (n.2.2.1 (by omega)) (rec₁ m).1⟩
    rw [u]
    have x := odd_four g n.1 (o.2.1 (by omega)) (rec₂ m)
    exact ⟨a.trans (b.trans x),fun _ ↦ b.trans x,fun _ ↦ x,
      fun _ ↦ odd_seven g (n.2.1 (by omega)) (o.2.2.1 (by omega)) (rec₂ m)⟩

theorem short (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : T∈triples T) (z : ht T≤3*d^2) (f : 25*d^4 ≤ ht (T+T))
    (a : room d) (p : R≠0) (m : ht R ≤ 3*d^2)
    (w : (3:ℤ) • R=n • T) : n.natAbs < 7 := by
  have j := upper_three g a p m
  rw [w,abs_height] at j
  by_contra! k
  exact j.not_ge ((grow g t c r z f n.natAbs (by omega)).2.2.2 k)

end
end A366724.Lupin
#print axioms A366724.Lupin.grow
#print axioms A366724.Lupin.short
end
