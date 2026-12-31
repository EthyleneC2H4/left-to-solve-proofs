import TamarackCore

/- RedwoodCover -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}
variable {A B C D : Row}

theorem into_mix (b : Bound d k) (x : d%4=2)
    (hA : Selected k d 5 A) (hB : Selected k d 29 B)
    (hC : Selected k d 659 C) (hD : Selected k d 331553 D) : k∣3*mix A B C D := by
  rw [← Int.natAbs_dvd_natAbs]
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro p n q z
  by_cases m : n=0
  · rw [m,pow_zero];exact one_dvd _
  have a : (p:ℤ) ∣ k := Int.natCast_dvd.mpr
    (by simpa using Nat.pow_dvd_of_le_of_pow_dvd (show 1≤n by omega) z)
  have h : p≠2 := by
    rintro rfl
    have v := (two_test b.w).2 a
    omega
  by_cases f : p=3
  · subst p
    have v : n≤1 := by
      by_contra! t
      exact (three_test b.w).1 (Int.natCast_dvd.mpr (Nat.pow_dvd_of_le_of_pow_dvd t z))
    rw [show n=1 by omega,pow_one]
    exact Int.natCast_dvd.mp (dvd_mul_right (3:ℤ) _)
  have l : 5≤p := by
    by_contra! t
    interval_cases p <;> first | omega | revert q;decide
  rw [← Int.natCast_dvd,Nat.cast_pow] at z ⊢
  apply dvd_mul_of_dvd_right
  unfold mix
  rcases b.opt p q l a with ⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩|⟨rfl,_⟩
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hB.maximal n z) _) _) _
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (dvd_mul_of_dvd_left (hA.maximal n z) _) _) _
  · exact dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (hC.maximal n z) _) _
  exact dvd_mul_of_dvd_right (hD.maximal n z) _

theorem cover (b : Bound d k) (x : d%4=2) :
    ∃ A ∈ tab5, ∃ B ∈ tab29, ∃ C ∈ tab659, ∃ D ∈ tab331553,
      0<mix A B C D ∧ mix A B C D∣d-orient A B C D ∧
      (mix A B C D)^2 ∣ Clover.form d ∧ d^10 < (2048*(3*mix A B C D)^2)^3 := by
  obtain ⟨A,i,hA⟩ := pick5 b
  obtain ⟨B,j,hB⟩ := pick29 b
  obtain ⟨C,l,hC⟩ := pick659 b
  obtain ⟨D,e,hD⟩ := pick331553 b
  have z : 0<mix A B C D := mul_pos (mul_pos (mul_pos hA.pos hB.pos) hC.pos) hD.pos
  have v := assemble hA hB hC hD hA.divides hB.divides hC.divides hD.divides
  have m := Int.le_of_dvd (pow_pos (show 0<3*mix A B C D by positivity) 2) (pow_dvd_pow_of_dvd (into_mix b x hA hB hC hD) 2)
  exact ⟨A,i,B,j,C,l,D,e,z,residue hA hB hC hD,(pow_dvd_pow_of_dvd v 2).trans b.w.divides,
    b.w.size.trans_le (pow_le_pow_left₀ (by positivity)
      (mul_le_mul_of_nonneg_left m (by decide)) 3)⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.into_mix
#print axioms A366724.Redwood.cover
end

/- RedwoodTest -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}
variable {A B C D : Row}

def test (m r : ℤ) : Bool :=
  let a := initial m r
  decide ((2048*(3*m)^2)^3 ≤ (a+m)^10) &&
    (decide ((2048*(3*m)^2)^3 ≤ a^10) || !decide (a%4=2 ∧ m^2 ∣ Clover.form a))

def testRow (A B C D : Row) := test (mix A B C D) (orient A B C D)

set_option maxHeartbeats 2400000 in
set_option maxRecDepth 4800 in
theorem verified :
    (tab5.all fun A ↦ tab29.all fun B ↦ tab659.all fun C ↦ tab331553.all (testRow A B C))=true := by
  decide +kernel

theorem choice_test (a : A∈tab5) (b : B∈tab29) (c : C∈tab659) (f : D∈tab331553) :
    test (mix A B C D) (orient A B C D)=true := by
  have t := verified
  simp only [List.all_eq_true] at t
  exact t A a B b C c D f

end
end A366724.Redwood
#print axioms A366724.Redwood.verified
#print axioms A366724.Redwood.choice_test
end

/- RedwoodBudget -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

variable {d k j x y u v w m n z : ℤ} {p q a : ℕ}

theorem threshold {r : ℤ} (x : 480<d) (u : d%4=2) (g : 0<k) (h : k ∣ d-r)
    (f : k^2∣Clover.form d) (t : test k r=true) : (2048*(3*k)^2)^3 ≤ d^10 := by
  simp only [test,Bool.and_eq_true,Bool.or_eq_true,decide_eq_true_eq,Bool.not_eq_true',
    decide_eq_false_iff_not] at t
  have w : (d-481)%k=(r-481)%k := by
    rw [Int.emod_eq_emod_iff_emod_sub_eq_zero,sub_sub_sub_cancel_right]
    exact Int.emod_eq_zero_of_dvd h
  have a : d=initial k r+k*((d-481)/k) := by
    unfold initial
    rw [← w,add_assoc,Int.emod_add_mul_ediv]
    omega
  have e := Int.ediv_nonneg (show 0≤d-481 by omega) g.le
  by_cases p : (d-481)/k=0
  · rw [p,mul_zero,add_zero] at a
    rw [a] at u f ⊢
    exact t.2.resolve_right (not_not.mpr ⟨u,f⟩)
  have v : initial k r+k ≤ d := by
    linarith only [a,mul_le_mul_of_nonneg_left (show 1≤(d-481)/k by omega) g.le]
  have z : 0 ≤ initial k r+k := by
    unfold initial
    have := Int.emod_nonneg (r-481) g.ne'
    omega
  exact t.1.trans (pow_le_pow_left₀ z v 10)

theorem budget (g : 480<d) (x : d%4=2) (s : ¬Seventh d) : ∃ H, Budget d H := by
  apply Cypress.int_thin_of_not_deep g
  intro t
  obtain ⟨k,j,h,u,f⟩ := Cypress.take_weight g t
  obtain ⟨A,a,B,b,C,c,D,e,i,l,w,v⟩ := cover (bound_of_weight g s h u f) x
  exact (not_lt_of_ge (threshold g x i l w (choice_test a b c e))) v

end
end A366724.Redwood
#print axioms A366724.Redwood.threshold
#print axioms A366724.Redwood.budget
end

/- RedwoodUpper -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

theorem general_pair (g : 480<d) (R S : (W d).Point) :
    ht (R+S)*ht (R-S) ≤ (30*ht R*ht S)^2 := by
  by_cases p : R=0
  · rw [p,zero_add,zero_sub,hneg,hzero]
    nlinarith only [sq_nonneg (ht S)]
  by_cases q : S=0
  · rw [q,add_zero,sub_zero,hzero]
    nlinarith only [sq_nonneg (ht R)]
  by_cases e : coord R=coord S
  · rcases Clover.same g p q e with rfl|rfl
    · rw [sub_self,hzero,mul_one]
      exact Lupin.upper_two g p
    rw [neg_add_cancel,hzero,one_mul,sub_eq_add_neg,← neg_add,hneg,hneg]
    exact Lupin.upper_two g q
  exact Clover.unequal g p q e

theorem upper_step (g : 480<d) (R : (W d).Point) (i : ℕ) :
    X R (i+i) ≤ 900*(X R i)^4 ∧
    X R (i+i+1)*ht R ≤ 900*(X R i)^2*(X R (i+1))^2 := by
  have a := general_pair g (i • R) (i • R)
  have b := general_pair g (i • R+R) (i • R)
  rw [sub_self,hzero,mul_one] at a
  rw [add_right_comm,add_sub_cancel_left] at b
  simp only [X,add_smul,one_smul]
  constructor
  · linarith only [a]
  linarith only [b]

theorem step_even (g : 480<d) (a : X R i≤900^j₀*(ht R)^r₀) :
    X R (i+i)≤900^(1+j₀*4)*(ht R)^(r₀*4) := by
  rw [pow_add,pow_one,pow_mul,pow_mul,mul_assoc,← mul_pow]
  exact (upper_step g R i).1.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (Clover.hpos g _).le a _) (by decide))

theorem step_odd (g : 480<d) (a : X R i≤900^j₀*(ht R)^r₀)
    (b : X R (i+1)≤900^a₀*(ht R)^b₁) (e : l₁+1=r₀*2+b₁*2) :
    X R (i+i+1)≤900^(1+j₀*2+a₀*2)*(ht R)^l₁ := by
  apply le_of_mul_le_mul_right _ (Clover.hpos g R)
  rw [mul_assoc,← pow_succ,e,pow_add,pow_add,pow_add,pow_one,pow_mul,pow_mul,pow_mul,pow_mul]
  have i₀ := (upper_step g R i).2
  have y := pow_le_pow_left₀ (show 0 ≤ X R i from (Clover.hpos g _).le) a 2
  have z := pow_le_pow_left₀ (show 0 ≤ X R (i+1) from (Clover.hpos g _).le) b 2
  have p := mul_le_mul y z (sq_nonneg _) (sq_nonneg _)
  linarith only [i₀,p]

end
end A366724.Redwood
#print axioms A366724.Redwood.general_pair
#print axioms A366724.Redwood.upper_step
#print axioms A366724.Redwood.step_even
#print axioms A366724.Redwood.step_odd
end

/- RedwoodFifteen -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

theorem fifteen (g : 480<d) (R : (W d).Point) :
    ht ((15:ℤ) • R) ≤ 900^77*(ht R)^225 := by
  have h₁ : X R 1 ≤ 900^0*(ht R)^1 := by simp [X]
  have h₂ : X R 2 ≤ 900^1*(ht R)^4 := step_even g h₁
  have h₃ : X R 3 ≤ 900^3*(ht R)^9 := step_odd g h₁ h₂ (by decide)
  have h₄ : X R 4 ≤ 900^5*(ht R)^16 := step_even g h₂
  have h₇ : X R 7 ≤ 900^17*(ht R)^49 := step_odd g h₃ h₄ (by decide)
  have h₈ : X R 8 ≤ 900^21*(ht R)^64 := step_even g h₄
  rw [show (15:ℤ)=((15:ℕ):ℤ) by decide,natCast_zsmul]
  exact step_odd (l₁:=225) g h₇ h₈ (by decide)

set_option exponentiation.threshold 2100 in
theorem upper_fifteen (g : 480<d) (y : ht R≤3*d^2) :
    (ht ((15:ℤ) • R))^3 < 25^500*d^1500 := by
  have w : 0<d := by omega
  have b := (fifteen g R).trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (Clover.hpos g _).le y 225) (by positivity))
  apply lt_of_le_of_lt (pow_le_pow_left₀ (Clover.hpos g _).le b 3)
  rw [mul_pow (3:ℤ),← mul_assoc,mul_pow,← pow_mul,← pow_mul,
    show d^1500=d^150*d^1350 by rw [← pow_add],← mul_assoc ((25:ℤ)^500)]
  exact mul_lt_mul_of_pos_right
    (lt_of_lt_of_le (show (900^77*3^225:ℤ)^3 < 25^500*480^150 by decide +kernel)
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (by decide) g.le _) (by positivity))) (show 0<d^1350 by positivity)

end
end A366724.Redwood
#print axioms A366724.Redwood.fifteen
#print axioms A366724.Redwood.upper_fifteen
end

/- RedwoodCube -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

theorem recurrence (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (r : T∈band T) (z : ht T≤3*d^2) (k : ℕ) :
    4*(X T k)^4 ≤ H*X T (k+k) ∧
    X T (k+k)*X T (k+1+(k+1)) ≤ (90*d^2*X T (k+k+1))^2 := by
  have v := (band T).nsmul_mem r k
  have s := (band T).add_mem ((band T).add_mem v v) r
  have y := band_pair_height g t c s r
  have u := band_doubled g t c v
  rw [show k • T+k • T+T+T=k • T+T+(k • T+T) by abel,add_sub_cancel_right,
    mul_comm (ht _) (ht _)] at y
  simp only [X,add_smul,one_smul]
  refine ⟨u.1,?_⟩
  apply y.trans
  have h := Clover.hpos g (k • T+k • T+T)
  apply pow_le_pow_left₀ (by have := Clover.hpos g T;positivity)
  linarith only [mul_le_mul_of_nonneg_left z h.le]

theorem odd_base {x y z u v : ℤ} (s : 0<H) (w : 0<z)
    (p : 4*x^4≤H*u) (q : 4*y^4≤H*v) (h : u*v≤(90*d^2*z)^2) :
    4*x^2*y^2 ≤ 90*d^2*H*z := by
  apply le_of_sq_le_sq _ (by positivity)
  linarith only [mul_le_mul p q (by positivity) ((show 0≤4*x^4 by positivity).trans p),
    mul_le_mul_of_nonneg_left h (sq_nonneg H)]

theorem cube_step {x y : ℤ} (v : H^3≤d^16) (h : 0<y)
    (p : 4*x^4≤H*y) : 25*(x^3)^4 ≤ d^16*y^3 := by
  have e := pow_le_pow_left₀ (by positivity) p 3
  rw [mul_pow] at e
  linarith only [e,mul_le_mul_of_nonneg_right v (show 0≤y^3 by positivity),
    show 0≤x^12 by positivity]

theorem cube_odd {x y z : ℤ} (v : H^3≤d^16) (h : 0<z)
    (p : 4*x^2*y^2 ≤ 90*d^2*H*z) :
    (x^3)^2*(y^3)^2 ≤ 25^3*d^22*z^3 := by
  have e := pow_le_pow_left₀ (by positivity) p 3
  linarith only [e,mul_le_mul_of_nonneg_right v (show 0≤d^6*z^3 by positivity),
    show 0≤d^22*z^3 by positivity]

end
end A366724.Redwood
#print axioms A366724.Redwood.recurrence
#print axioms A366724.Redwood.odd_base
#print axioms A366724.Redwood.cube_step
#print axioms A366724.Redwood.cube_odd
end

/- RedwoodScale -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

theorem base_three {x y z : ℤ} (g : 480<d) (s : 0<H) (v : H^3≤d^16) (h : 0<z)
    (l : 25*d^4 ≤ x) (p : 4*x^4≤H*y) (q : x*y≤(90*d^2*z)^2) :
    25^3*d^16 ≤ z^3 := by
  have hp : 0<d := by omega
  have b : 4*(25*d^4)^5 ≤ H*(90*d^2*z)^2 := by
    linarith only [pow_le_pow_left₀ (by positivity) l 5,
      mul_le_mul_of_nonneg_right p ((show 0≤25*d^4 by positivity).trans l),
      mul_le_mul_of_nonneg_left q s.le]
  have e := pow_le_pow_left₀ (by positivity) b 3
  apply le_of_sq_le_sq _ (by positivity)
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<90^6*d^28 by positivity)
  linarith only [e,mul_le_mul_of_nonneg_right v (show 0≤((90*d^2*z)^2)^3 by positivity),
    show 0≤d^60 by positivity]

def scale (k : ℕ) : ℕ :=
  if k<31 then [0,0,3,3,13,9,13,29,53,41,37,41,53,81,117,161,213,185,165,153,149,153,165,185,213,265,325,393,469,553,645][k]?.getD 0 else 500
def degree (k : ℕ) : ℕ :=
  if k<31 then [0,0,12,16,32,34,48,74,112,110,120,142,176,222,280,350,432,422,424,438,464,502,552,614,688,774,872,982,1104,1238,1384][k]?.getD 0 else 1500

def fits (i : ℕ) :=
  scale (i+i) ≤ 1+scale i*4 ∧
  16+degree (i+i) ≤ degree i*4 ∧
  3+scale (i+i+1) ≤ scale i*2+scale (i+1)*2 ∧
  22+degree (i+i+1) ≤ degree i*2+degree (i+1)*2
instance (i : ℕ) : Decidable (fits i) := by unfold fits;infer_instance

set_option maxRecDepth 2400 in
theorem degree_rule (h : 2 ≤ i) : fits i := by
  by_cases p : i<31
  · exact (show ∀ i : Fin 31, 2 ≤ i.val → fits i.val by decide +kernel) ⟨i,p⟩ h
  unfold fits scale degree
  simp only [if_neg p,if_neg (show ¬i+1<31 by omega),if_neg (show ¬i+i<31 by omega),
    if_neg (show ¬i+i+1<31 by omega)]
  decide

end
end A366724.Redwood
#print axioms A366724.Redwood.base_three
#print axioms A366724.Redwood.degree_rule
end

/- RedwoodDemand -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

def demand (d : ℤ) (i : ℕ) := 25^(scale i)*d^(degree i)

theorem demand_pos (g : 480<d) (i : ℕ) : 0<demand d i := by
  unfold demand
  have h : 0<d := by omega
  positivity

theorem demand_even (g : 480<d) (h : 2 ≤ i) :
    d^16*demand d (i+i) ≤ 25*(demand d i)^4 := by
  have p := degree_rule h
  have e := mul_le_mul (pow_le_pow_right₀ (show (1:ℤ)≤25 by decide) p.1)
    (pow_le_pow_right₀ (show 1≤d by omega) p.2.1) (pow_nonneg (show 0≤d by omega) _)
    (by positivity)
  unfold demand
  rw [pow_add,pow_add,pow_one,pow_mul,pow_mul] at e
  linarith only [e]

theorem demand_odd (g : 480<d) (h : 2 ≤ i) :
    25^3*d^22*demand d (i+i+1) ≤ (demand d i)^2*(demand d (i+1))^2 := by
  have p := degree_rule h
  have e := mul_le_mul (pow_le_pow_right₀ (show (1:ℤ)≤25 by decide) p.2.2.1)
    (pow_le_pow_right₀ (show 1≤d by omega) p.2.2.2) (pow_nonneg (show 0≤d by omega) _)
    (by positivity)
  unfold demand
  rw [pow_add,pow_add,pow_add,pow_add,pow_mul,pow_mul,pow_mul,pow_mul] at e
  linarith only [e]

end
end A366724.Redwood
#print axioms A366724.Redwood.demand_pos
#print axioms A366724.Redwood.demand_even
#print axioms A366724.Redwood.demand_odd
end

/- RedwoodLower -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

theorem lower_series (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (z : ht T≤3*d^2) (f : 25*d^4 ≤ ht (T+T)) :
    ∀ k : ℕ, 2≤k → demand d k ≤ (X T k)^3 := by
  have r := recurrence g t c (base_mem T) z
  have s : 0<H := lt_of_lt_of_le (by decide) c.pos
  have h (i : ℕ) : 0<X T i := Clover.hpos g _
  have b : 25*d^4≤X T 2 := by simpa only [X,two_smul] using f
  have d₀ : 0<d := by omega
  intro k
  induction k using Nat.strong_induction_on with
  | h k ih =>
    intro p
    by_cases i : k=2
    · subst k
      change 25^3*d^12≤(X T 2)^3
      have j := pow_le_pow_left₀ (by positivity) b 3
      rwa [mul_pow,← pow_mul] at j
    by_cases j : k=3
    · subst k
      exact base_three g s c.cube (h 3) b (r 2).1 (r 1).2
    let m := k/2
    have l : 2≤m := by unfold m;omega
    have v := ih m (by unfold m;omega) l
    have v₁ := ih (m+1) (by unfold m;omega) (by omega)
    rcases show k=m+m ∨ k=m+m+1 by unfold m;omega with e|e
    · rw [e]
      apply le_of_mul_le_mul_left _ (show 0<d^16 by positivity)
      exact (demand_even g l).trans ((mul_le_mul_of_nonneg_left
        (pow_le_pow_left₀ (demand_pos g _).le v 4) (by decide)).trans
        (cube_step c.cube (h _) (r m).1))
    rw [e]
    have q := odd_base s (h (m+m+1)) (r m).1 (r (m+1)).1 (r m).2
    apply le_of_mul_le_mul_left _ (show 0<25^3*d^22 by positivity)
    exact (demand_odd g l).trans ((mul_le_mul (pow_le_pow_left₀ (demand_pos g _).le v 2)
      (pow_le_pow_left₀ (demand_pos g _).le v₁ 2) (sq_nonneg _) (sq_nonneg _)).trans
      (cube_odd c.cube (h _) q))

end
end A366724.Redwood
#print axioms A366724.Redwood.lower_series
end

/- RedwoodRange -/
section
namespace A366724.Redwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {H d j k u v w l m n z : ℤ} {x y s t b₀ : ℚ} {R S T : (W d).Point}
variable {P I J₀ : Base d} {p : ℕ} {r : ZMod p}

open Lupin (X)
variable {i j₀ r₀ a₀ b₁ l₁ : ℕ}

set_option exponentiation.threshold 2100 in
theorem range_n (g : 480<d) (t : coord T=tx d) (c : Budget d H)
    (z : ht T≤3*d^2) (f : 25*d^4≤ht (T+T)) (b : ht R≤3*d^2)
    (p : (15:ℤ) • R=n • T) : n.natAbs<31 := by
  by_contra! h
  have x := lower_series g t c z f n.natAbs (by omega)
  have y := upper_fifteen g b
  rw [p,abs_height] at y
  unfold X demand scale degree at x
  rw [if_neg (not_lt.mpr h),if_neg (not_lt.mpr h)] at x
  exact (not_lt_of_ge x) y

theorem small_relation (g : 480<d) (e : d%4=2) (s : 9∣d) (a : ¬Seventh d)
    (q : T≠0) (t : coord T=tx d) (b : ht R≤3*d^2) (l : R∈lane T) :
    ∃ n : ℤ, n.natAbs<31 ∧ (15:ℤ) • R=n • T := by
  obtain ⟨H,c⟩ := budget g e a
  obtain ⟨z,f⟩ := Lupin.section_growth g q t s e
  have h : 2*ht T<39*d^2 := by linarith only [z,pow_le_pow_left₀ (by decide) g.le 2]
  obtain ⟨n,p⟩ := times_fifteen g t c (base_mem T) q h l
  exact ⟨n,range_n g t c z f b p,p⟩

end
end A366724.Redwood
#print axioms A366724.Redwood.range_n
#print axioms A366724.Redwood.small_relation
end
