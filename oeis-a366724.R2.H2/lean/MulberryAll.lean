import MulberryCore
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/- MulberryCurve -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y z t : ℝ}

def curve (x : ℝ) := (x^2-29)^3+248832
def vel (x : ℝ) := 6*x*(x^2-29)^2
def acc (x : ℝ) := 6*(x^2-29)*(5*x^2-29)
def arc (x : ℝ) := (curve x) ^ ((7:ℝ)⁻¹)
def rate (x : ℝ) := vel x * (7:ℝ)⁻¹ * (curve x)^((7:ℝ)⁻¹-1)
def bend (x : ℝ) :=
  (7*curve x*acc x-6*(vel x)^2)/49 * (curve x)^((7:ℝ)⁻¹-2)

theorem signs (p : 480≤x) : 0 < curve x ∧ 0 < vel x ∧ bend x<0 := by
  have x₀ : 0<x := by linarith
  have y : 0<x^2-29 := by nlinarith
  have a : 0 < curve x := by unfold curve;positivity
  have z : 7*curve x*acc x-6*(vel x)^2<0 := by
    obtain ⟨u,h,rfl⟩ := exists_nonneg_add_of_le p
    unfold curve vel acc
    apply neg_pos.mp
    ring_nf
    positivity
  exact ⟨a,by unfold vel;positivity,mul_neg_of_neg_of_pos (div_neg_of_neg_of_pos z (by norm_num))
    (Real.rpow_pos_of_pos a _)⟩

theorem dcurve (t : ℝ) : HasDerivAt curve (vel t) t := by
  have v := ((((hasDerivAt_id' t).pow 2).sub_const 29).pow 3).add_const 248832
  convert v using 1 <;> try rfl
  unfold vel
  norm_num
  ring

theorem dvel (t : ℝ) : HasDerivAt vel (acc t) t := by
  have v := ((hasDerivAt_id' t).const_mul 6).mul (((hasDerivAt_id' t).pow 2).sub_const 29 |>.pow 2)
  convert v using 1 <;> try rfl
  unfold acc
  norm_num
  ring

theorem darc (h : 480≤x) : HasDerivAt arc (rate x) x :=
  (dcurve x).rpow_const (Or.inl (signs h).1.ne')

end
end A366724.Mulberry
#print axioms A366724.Mulberry.signs
#print axioms A366724.Mulberry.dcurve
#print axioms A366724.Mulberry.dvel
#print axioms A366724.Mulberry.darc
end

/- MulberrySlope -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y z t : ℝ}

theorem drate (h : 480≤x) : HasDerivAt rate (bend x) x := by
  have c := (signs h).1
  have v := ((dvel x).mul_const ((7:ℝ)⁻¹)).mul
    ((dcurve x).rpow_const (p:=(7:ℝ)⁻¹-1) (.inl c.ne'))
  convert v using 1 <;> try rfl
  unfold bend
  rw [show (7:ℝ)⁻¹-1-1=7⁻¹-2 by ring,show (7:ℝ)⁻¹-1=7⁻¹-2+1 by ring,Real.rpow_add_one c.ne']
  ring

theorem decreases (h : 480≤x) (v : x < y) : rate y < rate x := by
  obtain ⟨z,p,q⟩ := exists_hasDerivAt_eq_slope rate bend v
    (fun s w ↦ (drate (h.trans w.1)).continuousAt.continuousWithinAt)
    (fun s w ↦ drate (h.trans w.1.le))
  have e := (signs (h.trans p.1.le)).2.2
  rw [q] at e
  rw [div_lt_iff₀ (sub_pos.mpr v),zero_mul] at e
  exact sub_neg.mp e

theorem secant (h : 480≤x) (v : x < y) :
    ∃ z : ℝ, x<z ∧ z < y ∧ (arc y-arc x)=rate z*(y-x) ∧ 0 < rate z := by
  obtain ⟨z,p,q⟩ := exists_hasDerivAt_eq_slope arc rate v
    (fun s w ↦ (darc (h.trans w.1)).continuousAt.continuousWithinAt)
    (fun s w ↦ darc (h.trans w.1.le))
  have s := signs (h.trans p.1.le)
  refine ⟨z,p.1,p.2,((eq_div_iff (sub_ne_zero.mpr v.ne')).mp q).symm,?_⟩
  unfold rate
  exact mul_pos (mul_pos s.2.1 (by norm_num)) (Real.rpow_pos_of_pos s.1 _)

end
end A366724.Mulberry
#print axioms A366724.Mulberry.drate
#print axioms A366724.Mulberry.decreases
#print axioms A366724.Mulberry.secant
end

/- MulberryVectors -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def stepSize (f : ℕ → ℕ) (i : ℕ) := f (i+1)-f i
def vector (f g : ℕ → ℕ) (i : ℕ) := (stepSize f i,stepSize g i)

theorem steps_total (f : ℕ → ℕ) (n : ℕ) (h : ∀ i < n, f i < f (i+1)) :
    ∑ i∈range n, stepSize f i ≤ f n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have u := ih (fun i y ↦ h i (by omega))
    have t := h n (by omega)
    rw [sum_range_succ]
    change _ + (f (n+1)-f n) ≤ _
    omega

theorem vector_bound {f g : ℕ → ℕ} (n a b : ℕ)
    (h : ∀ i < n, f i < f (i+1)) (t : ∀ i < n, g i < g (i+1))
    (z : Set.InjOn (vector f g) ↑(range n)) :
    n*(a*b) ≤ (a*b)^2+b*f n+a*g n := by
  let short := fun i ↦ stepSize f i ≤ a ∧ stepSize g i ≤ b
  let _ : DecidablePred short := fun i ↦ inferInstanceAs
    (Decidable (stepSize f i ≤ a ∧ stepSize g i ≤ b))
  have s : ((range n).filter short).card ≤ a*b := by
    have e : ((range n).filter short).card ≤ (Icc 1 a ×ˢ Icc 1 b).card := by
      apply Finset.card_le_card_of_injOn (vector f g)
      · intro i k
        obtain ⟨v,p,q⟩ := mem_filter.mp k
        have l := h i (mem_range.mp v)
        have m := t i (mem_range.mp v)
        exact mem_product.mpr ⟨mem_Icc.mpr ⟨show 1 ≤ stepSize f i by unfold stepSize;omega,p⟩,
          mem_Icc.mpr ⟨show 1 ≤ stepSize g i by unfold stepSize;omega,q⟩⟩
      intro i l j r e
      exact z (mem_filter.mp l).1 (mem_filter.mp r).1 e
    simpa only [card_product,Nat.card_Icc,Nat.add_sub_cancel] using e
  have w : ∑ _i∈range n, a*b ≤ ∑ i∈range n,
      ((if short i then a*b else 0)+b*stepSize f i+a*stepSize g i) := by
    apply Finset.sum_le_sum
    intro i _
    split
    · omega
    rename_i r
    unfold short at r
    by_cases p : stepSize f i ≤ a
    · have u : b≤stepSize g i := le_of_not_gt (fun k ↦ r ⟨p,k.le⟩)
      exact (Nat.mul_le_mul_left _ u).trans (Nat.le_add_left _ _)
    have l := Nat.mul_le_mul_right b (le_of_not_ge p)
    rw [mul_comm (stepSize f i)] at l
    omega
  rw [sum_const,nsmul_eq_mul,card_range,sum_add_distrib,sum_add_distrib,
    ← sum_filter,sum_const,nsmul_eq_mul,← Finset.mul_sum,← Finset.mul_sum] at w
  rw [sq]
  exact w.trans (Nat.add_le_add (Nat.add_le_add (Nat.mul_le_mul_right _ s)
    (Nat.mul_le_mul_left _ (steps_total f n h))) (Nat.mul_le_mul_left _ (steps_total g n t)))

end
end A366724.Mulberry
#print axioms A366724.Mulberry.steps_total
#print axioms A366724.Mulberry.vector_bound
end

/- MulberryLattice -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem arc_inc {s : ℝ} (p : 0<s) (u : 480≤x) (m : x < y)
    (a : arc x=s*t) (b : arc y=s*k) : t < k := by
  obtain ⟨z,w,q,l,h⟩ := secant (x:=(x:ℝ)) (y:=(y:ℝ)) (by exact_mod_cast u) (by exact_mod_cast m)
  rw [a,b,← mul_sub] at l
  have c : 0<s*((k:ℝ)-t) := l.symm ▸ mul_pos h (sub_pos.mpr (by exact_mod_cast m))
  have e := pos_of_mul_pos_right c p.le
  exact_mod_cast sub_pos.mp e

theorem no_match {s : ℝ}
    {f g : ℕ → ℕ} (h : ∀ i ≤ n, 480≤f i ∧ arc (f i)=s*g i)
    (m : ∀ i j, i < j → j≤n → f i < f j)
    (p : ∀ i < n, g i < g (i+1))
    (a : u < v) (b : v < n) : vector f g u ≠ vector f g v := by
  have j := m u (u+1) (by omega) (by omega)
  have k := m v (v+1) (by omega) (by omega)
  have w : f (u+1) ≤ f v := by
    rcases lt_or_eq_of_le (show u+1≤v by omega) with l|l
    · exact (m _ _ l b.le).le
    rw [l]
  obtain ⟨X,x,z,e,_⟩ := secant (x:=(f u:ℝ)) (y:=(f (u+1):ℝ))
    (by exact_mod_cast (h u (by omega)).1) (by exact_mod_cast j)
  obtain ⟨Y,y,_,r,_⟩ := secant (x:=(f v:ℝ)) (y:=(f (v+1):ℝ))
    (by exact_mod_cast (h v (by omega)).1) (by exact_mod_cast k)
  have xy := z.trans_le (show (f (u+1):ℝ)≤(f v:ℝ) by exact_mod_cast w)
  have q := decreases (show 480≤X by linarith only [x,show (480:ℝ)≤f u by exact_mod_cast (h u (by omega)).1]) (xy.trans y)
  intro t
  obtain ⟨i,l⟩ := Prod.mk.inj t
  unfold stepSize at i l
  have i₀ := congrArg (Nat.cast (R:=ℝ)) i
  have l₀ := congrArg (Nat.cast (R:=ℝ)) l
  rw [Nat.cast_sub j.le,Nat.cast_sub k.le] at i₀
  rw [Nat.cast_sub (p u (by omega)).le,Nat.cast_sub (p v b).le] at l₀
  rw [(h (u+1) (by omega)).2,(h u (by omega)).2,← mul_sub,i₀,l₀] at e
  rw [(h (v+1) (by omega)).2,(h v (by omega)).2,← mul_sub] at r
  exact q.ne (mul_right_cancel₀ (show (f (v+1):ℝ)-f v≠0 from
    (sub_pos.mpr (by exact_mod_cast k)).ne') (r.symm.trans e))

theorem lattice {s : ℝ} {f g : ℕ → ℕ} (p : 0<s)
    (h : ∀ i ≤ n, 480≤f i ∧ arc (f i)=s*g i)
    (m : ∀ i j, i < j → j≤n → f i < f j) (a b : ℕ) :
    n*(a*b) ≤ (a*b)^2+b*f n+a*g n := by
  have j (i : ℕ) (p : i < n) := m i (i+1) (by omega) p
  have k (i : ℕ) (b : i < n) : g i < g (i+1) :=
    arc_inc p (h i b.le).1 (j i b) (h i b.le).2 (h (i+1) b).2
  apply vector_bound _ _ _ j k
  intro i x v y e
  have u := mem_range.mp x
  have l := mem_range.mp y
  exact le_antisymm (le_of_not_gt (fun z ↦ no_match h m k z u e.symm))
    (le_of_not_gt (fun z ↦ no_match h m k z l e))

end
end A366724.Mulberry
#print axioms A366724.Mulberry.arc_inc
#print axioms A366724.Mulberry.no_match
#print axioms A366724.Mulberry.lattice
end

/- MulberryLayer -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem interpolation {s : ℝ} (u : 0<s) (A : Finset ℕ)
    (h : ∀ x∈A, 480≤x ∧ x≤v ∧ ∃ y : ℕ, y≤w ∧ arc x=s*y) (a b : ℕ) :
    (A.card-1)*(a*b) ≤ (a*b)^2+b*v+a*w := by
  classical
  by_cases e : A.card=0
  · simp [e]
  let n := A.card-1
  have k : A.card=n+1 := by unfold n;omega
  let f (i : ℕ) := if u : i ≤ n then A.orderEmbOfFin k ⟨i,Nat.lt_succ_of_le u⟩ else 0
  have ft (i : ℕ) (t : i ≤ n) : f i∈A := by
    rw [show f i=A.orderEmbOfFin k ⟨i,Nat.lt_succ_of_le t⟩ from dif_pos t]
    exact A.orderEmbOfFin_mem _ _
  have inc (i j : ℕ) (p : i < j) (q : j≤n) : f i < f j := by
    simp only [f,dif_pos q,dif_pos (p.le.trans q)]
    exact (A.orderEmbOfFin k).strictMono p
  have yy (i : ℕ) : ∃ j : ℕ, i ≤ n → j≤w ∧ arc (f i)=s*j := by
    by_cases t : i ≤ n
    · obtain ⟨j,a⟩ := (h _ (ft i t)).2.2
      exact ⟨j,fun _ ↦ a⟩
    exact ⟨0,fun u ↦ (t u).elim⟩
  choose g y using yy
  have r (i : ℕ) (t : i ≤ n) : 480≤f i ∧ arc (f i)=s*g i :=
    ⟨(h _ (ft _ t)).1,(y _ t).2⟩
  have z := lattice u r inc a b
  exact z.trans (Nat.add_le_add (Nat.add_le_add le_rfl (Nat.mul_le_mul_left b
    (h _ (ft n le_rfl)).2.1)) (Nat.mul_le_mul_left a (y n le_rfl).1))

theorem fits_arc (e : Hinge.G (d:ℤ)=(m:ℤ)*(p:ℤ)^7) :
    arc d=(m:ℝ)^((7:ℝ)⁻¹)*p := by
  have y : curve d=(m:ℝ)*(p:ℝ)^7 := by
    have r : curve d=(↑(Hinge.G (d:ℤ)):ℝ) := by unfold curve Hinge.G;push_cast;ring
    rw [r,e];push_cast;rfl
  rw [arc,y,Real.mul_rpow (by positivity) (by positivity)]
  rw [← Real.rpow_natCast_mul (by positivity)]
  norm_num

def layer (v m : ℕ) : Finset ℕ := by
  classical
  exact (Icc 481 v).filter (fun d ↦ ∃ p : ℕ, Hinge.G (d:ℤ)=(m:ℤ)*(p:ℤ)^7)

theorem layer_mem (x v m : ℕ) : x∈layer v m ↔
    (481≤x ∧ x≤v) ∧ ∃ p : ℕ, Hinge.G (x:ℤ)=(m:ℤ)*(p:ℤ)^7 := by
  classical
  simp only [layer,mem_filter,mem_Icc]

theorem param_bound (h : 0 < m) (x : 480<d) (e : Hinge.G (d:ℤ)=(m:ℤ)*(p:ℤ)^7) : p≤d := by
  have y := (size_QG x).2.2
  rw [e] at y
  have j : m*p^7≤d^6 := by exact_mod_cast y
  apply (Nat.pow_le_pow_iff_left (by decide : (6:ℕ)≠0)).mp
  exact (Nat.pow_le_pow_right (show 0 < p by
    have v := (size_QG x).2.1
    by_contra! f;rw [e,show p=0 by omega] at v;norm_num at v)
    (by decide : 6≤7)).trans ((Nat.le_mul_of_pos_left _ h).trans j)

theorem layer_count (h : 0 < m) (s : 0<t) : (layer (t^18) m).card ≤ 4*t^12 := by
  have y (d : ℕ) (v : d∈layer (t^18) m) :
      480≤d ∧ d≤t^18 ∧ ∃ p : ℕ, p≤t^18 ∧ arc d=(m:ℝ)^((7:ℝ)⁻¹)*p := by
    obtain ⟨⟨u,w⟩,p,e⟩ := (layer_mem _ _ _).mp v
    exact ⟨by omega,w,p,(param_bound h u e).trans w,fits_arc e⟩
  have w := interpolation (Real.rpow_pos_of_pos (by exact_mod_cast h : (0:ℝ) < m) _) _ y (t^6) (t^6)
  have c : ((layer (t^18) m).card-1)≤3*t^12 := by
    apply Nat.le_of_mul_le_mul_right _ (show 0<t^6*t^6 by positivity)
    linarith only [w]
  have : 0<t^12 := by positivity
  omega

end
end A366724.Mulberry
#print axioms A366724.Mulberry.interpolation
#print axioms A366724.Mulberry.fits_arc
#print axioms A366724.Mulberry.layer_mem
#print axioms A366724.Mulberry.param_bound
#print axioms A366724.Mulberry.layer_count
end

/- MulberryTube -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def tube (t m : ℕ) := (Icc 1 (t^18)).filter (fun d : ℕ ↦ (m:ℤ)^7∣Clover.form d)

theorem tube_sub (t m : ℕ) : tube t m ⊆ bucket (t^3) m := by
  intro d h
  obtain ⟨e,w⟩ := mem_filter.mp h
  obtain ⟨a,b⟩ := mem_Icc.mp e
  apply mem_filter.mpr
  refine ⟨mem_Icc.mpr ⟨a,b.trans ?_⟩,w⟩
  rw [← pow_mul]
  have i := Nat.pos_of_ne_zero (show t≠0 from by
    intro c;rw [c,zero_pow (by decide)] at b;omega)
  exact Nat.pow_le_pow_right i (by decide)

theorem tube_count (h : 0<t) (u : t^2 ≤ m) (q : m≤t^5) :
    (tube t m).card ≤ 2*modulus^2*t^9 := by
  have v := modulus_positive
  have w : 0 < m := lt_of_lt_of_le (by positivity) u
  have l : (tube t m).card ≤ ((range (modulus*m)) ×ˢ (range (modulus*t^4+1))).card := by
    apply Finset.card_le_card_of_injOn (address m)
    · intro x a
      have c := (mem_Icc.mp (mem_filter.mp a).1).2
      have z : modulus*x ≤ m^7*(modulus*t^4) := by
        have b := Nat.mul_le_mul_right (modulus*t^4) (Nat.pow_le_pow_left u 7)
        linarith only [b,Nat.mul_le_mul_left modulus c]
      exact mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ (by positivity)),
        mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_of_le_mul z))⟩
    intro x a y b e
    exact injective_address (tube_sub t m a) (tube_sub t m b) e
  rw [card_product,card_range,card_range] at l
  have i : modulus*t^4+1 ≤ 2*(modulus*t^4) := by
    have v : 0 < modulus*t^4 := by positivity
    omega
  refine l.trans ?_
  have y := Nat.mul_le_mul (Nat.mul_le_mul_left modulus q) i
  linarith only [y]

theorem medium_split (h : 2≤t) (s : t^2≤k) :
    (∃ p : ℕ, p.Prime ∧ t^3≤p ∧ p∣k) ∨
    ∃ m : ℕ, t^2 ≤ m ∧ m≤t^5 ∧ m∣k := by
  by_cases p : ∃ p : ℕ, p.Prime ∧ t^3≤p ∧ p∣k
  · exact .inl p
  right
  have g : ∃ m : ℕ, t^2 ≤ m ∧ m∣k := ⟨k,s,dvd_rfl⟩
  let m := Nat.find g
  obtain ⟨b,f⟩ := Nat.find_spec g
  change t^2 ≤ m at b
  change m∣k at f
  have a : 1 < m := lt_of_lt_of_le (by nlinarith) b
  obtain ⟨q,w,r⟩ := Nat.exists_prime_and_dvd a.ne'
  have j : q<t^3 := lt_of_not_ge (fun e ↦ p ⟨q,w,e,r.trans f⟩)
  have u := Nat.div_lt_self (by omega : 0 < m) w.one_lt
  have y : m/q≤t^2 := by
    by_contra! x
    exact Nat.find_min g u ⟨x.le,(Nat.div_dvd_of_dvd r).trans f⟩
  have z := Nat.mul_le_mul y j.le
  rw [Nat.div_mul_cancel r,← pow_add] at z
  exact ⟨m,b,z,f⟩

end
end A366724.Mulberry
#print axioms A366724.Mulberry.tube_sub
#print axioms A366724.Mulberry.tube_count
#print axioms A366724.Mulberry.medium_split
end

/- MulberryBig -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem lower_index (h : threshold≤t) (e : t^15<d)
    (q : Ironwood.Necessary d) : t^2 ≤ Ironwood.root7 (Ironwood.size d) := by
  by_contra! j
  have w : 16384*21332104302730035^6 ≤ t^4 :=
    (show 16384*21332104302730035^6≤threshold^4 by decide +kernel).trans (Nat.pow_le_pow_left h 4)
  have a := (maximum q).trans (Nat.mul_le_mul w (Nat.pow_le_pow_left j.le 13))
  linarith only [a,Nat.pow_lt_pow_left e (by decide : (2:ℕ)≠0)]

theorem upper_Q (x : 480 < d) : Hinge.Q (d:ℤ) ≤ 16*(d:ℤ)^4 := by
  obtain ⟨k,u,f⟩ := exists_nonneg_add_of_le (show (480:ℤ)≤d by omega)
  unfold Hinge.Q
  rw [← f]
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem big_prime (l : threshold≤t) (b : 480<d) (v : d≤t^18)
    (f : p.Prime) (g : t^15 < p) (c : (p:ℤ)^7∣Clover.form d) :
    ∃ m : ℕ, 1 ≤ m ∧ m≤t^3 ∧ d∈layer (t^18) m := by
  obtain ⟨s,r⟩ := very_large l
  have w := Nat.pow_lt_pow_left g (by decide : (7:ℕ)≠0)
  rw [← pow_mul] at w
  have u := size_QG b
  have q : modulus < p := lt_trans s (lt_of_le_of_lt (Nat.le_self_pow (by decide) _) g)
  rcases split_value f q c with a|a
  · have h := (Int.le_of_dvd u.1.1 a).trans (upper_Q b)
    have j : p^7 ≤ 16*d^4 := by exact_mod_cast h
    have k := j.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left v 4))
    have o : 16≤t^33 := (show 16≤t by omega).trans (Nat.le_self_pow (by decide) _)
    have y := k.trans (Nat.mul_le_mul_right _ o)
    rw [← pow_mul,← pow_add] at y
    exact (not_lt_of_ge y w).elim
  obtain ⟨m,i⟩ := a
  have t₀ : 0 < p := f.pos
  have z : 0 < m := pos_of_mul_pos_right (i ▸ u.2.1 : 0<(p:ℤ)^7*m) (by positivity)
  have h : m≤(t:ℤ)^3 := by
    apply le_of_mul_le_mul_left _ (show 0<(p:ℤ)^7 by positivity)
    rw [← i]
    have v₀ : (d:ℤ)^6≤((t:ℤ)^18)^6 := by exact_mod_cast Nat.pow_le_pow_left v 6
    have y : (t:ℤ)^105≤(p:ℤ)^7 := by exact_mod_cast w.le
    linarith only [u.2.2,v₀,mul_le_mul_of_nonneg_right y (show 0≤(t:ℤ)^3 by positivity)]
  refine ⟨m.toNat,by omega,?_,(layer_mem _ _ _).mpr ⟨⟨b,v⟩,p,?_⟩⟩
  · have s₀ : m≤↑(t^3:ℕ) := by rwa [Nat.cast_pow]
    omega
  rw [Int.toNat_of_nonneg z.le,mul_comm,i]

end
end A366724.Mulberry
#print axioms A366724.Mulberry.lower_index
#print axioms A366724.Mulberry.upper_Q
#print axioms A366724.Mulberry.big_prime
end

/- MulberryRegion -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def coarses (t : ℕ) := (Icc 1 (t^3)).biUnion (layer (t^18))
def primes (t : ℕ) := ((Icc (t^3) (t^15)).filter Nat.Prime).biUnion (tube t)
def mediums (t : ℕ) := (Icc (t^2) (t^5)).biUnion (tube t)
def cover (t : ℕ) := Icc 1 (t^15) ∪ (mediums t ∪ (primes t ∪ coarses t))

theorem region (h : threshold≤t) (b : t^15 < d) (a : d≤t^18)
    (c : Ironwood.Necessary d) : d∈cover t := by
  obtain ⟨g,l⟩ := very_large h
  have x : 480<d := lt_of_le_of_lt (l.le.trans (Nat.le_self_pow (by decide) t)) b
  have y := lower_index h b c
  have r (k : ℕ) (c₀ : k∣Ironwood.root7 (Ironwood.size d)) :
      (k:ℤ)^7∣Clover.form d := by
    rw [← Nat.cast_pow,Int.natCast_dvd]
    exact (pow_dvd_pow_of_dvd c₀ 7).trans c.divisor7
  have f (k : ℕ) (e : k∣Ironwood.root7 (Ironwood.size d)) :
      d∈tube t k := mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega,a⟩,r k e⟩
  apply mem_union_right
  rcases medium_split (by omega : 2≤t) y with ⟨p,m,j,k⟩|⟨p,i,j,k⟩
  · apply mem_union_right
    rcases le_or_gt p (t^15) with e|e
    · exact mem_union_left _ (mem_biUnion.mpr ⟨p,mem_filter.mpr ⟨mem_Icc.mpr ⟨j,e⟩,m⟩,f p k⟩)
    obtain ⟨u,w,z,v⟩ := big_prime h x a m e (r p k)
    exact mem_union_right _ (mem_biUnion.mpr ⟨u,mem_Icc.mpr ⟨w,z⟩,v⟩)
  exact mem_union_left _ (mem_biUnion.mpr ⟨p,mem_Icc.mpr ⟨i,j⟩,f p k⟩)

theorem coarse_card (h : 0<t) : (coarses t).card ≤ 4*t^15 := by
  have x := sum_count (Icc 1 (t^3)) (layer (t^18)) (4*t^12)
    (fun _ i ↦ layer_count (mem_Icc.mp i).1 h)
  rw [Nat.card_Icc,Nat.add_sub_cancel] at x
  unfold coarses
  exact x.trans_eq (by ring)

theorem primes_card (h : threshold≤t) : (primes t).card ≤ 10*t^15 := by
  let S := (Icc (t^3) (t^15)).filter Nat.Prime
  obtain ⟨s,p⟩ := very_large h
  have y : S.card ≤ t^15 := by
    apply (Finset.card_filter_le _ _).trans
    rw [Nat.card_Icc]
    have x : 0<t^3 := by positivity
    omega
  have f (u : ℕ) (k : u∈S) : (tube t u).card ≤ 10 := by
    obtain ⟨r,q⟩ := mem_filter.mp k
    have a := (mem_Icc.mp r).1
    have j := s.trans_le ((Nat.le_self_pow (by decide : (3:ℕ)≠0) t).trans a)
    exact (Finset.card_le_card (tube_sub _ _)).trans (prime_count q j a)
  rw [mul_comm]
  exact (sum_count S _ 10 f).trans (Nat.mul_le_mul_right _ y)

theorem mediums_card (h : threshold≤t) : (mediums t).card ≤ t^15 := by
  have p := (very_large h).2
  have v : 0<t := by omega
  have x := sum_count (Icc (t^2) (t^5)) (tube t) (2*modulus^2*t^9)
    (fun _ i ↦ tube_count v (mem_Icc.mp i).1 (mem_Icc.mp i).2)
  have s : (Icc (t^2) (t^5)).card ≤ t^5 := by
    rw [Nat.card_Icc]
    have : 0<t^2 := by positivity
    omega
  apply (x.trans (Nat.mul_le_mul_right _ s)).trans
  unfold threshold at h
  linarith only [Nat.mul_le_mul_right (t^14) h]

theorem card_cover (h : threshold≤t) : (cover t).card ≤ 16*t^15 := by
  unfold cover
  apply (Finset.card_union_le _ _).trans
  rw [Nat.card_Icc,Nat.add_sub_cancel]
  have x := coarse_card (show 0<t from lt_trans (by decide) (very_large h).2)
  have y := primes_card h
  have z := mediums_card h
  have i := Finset.card_union_le (mediums t) (primes t ∪ coarses t)
  have j := Finset.card_union_le (primes t) (coarses t)
  omega

end
end A366724.Mulberry
#print axioms A366724.Mulberry.region
#print axioms A366724.Mulberry.coarse_card
#print axioms A366724.Mulberry.primes_card
#print axioms A366724.Mulberry.mediums_card
#print axioms A366724.Mulberry.card_cover
end

/- MulberrySixth -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem include_region (h : threshold≤t) (a : n≤t^18) :
    exceptional n ⊆ cover t := by
  intro d j
  obtain ⟨⟨f,l⟩,v,x,y,p,q,m,e⟩ := (appears _ _).mp j
  rcases le_or_gt d (t^15) with b|b
  · exact mem_union_left _ (mem_Icc.mpr ⟨f,b⟩)
  rcases Ironwood.physical p q (by omega : (0:ℤ)<d) m e with w|w
  · exact (v w).elim
  exact region h b (l.trans a) w

theorem eighteen_card (h : threshold≤t) (a : n≤t^18) :
    (exceptional n).card ≤ 16*t^15 :=
  (card_le_card (include_region h a)).trans (card_cover h)

theorem round (h : 480<t) : 16*t^15≤17*(t-1)^15 := by
  have z : (16:ℤ)*(t:ℤ)^15 ≤ 17*((t:ℤ)-1)^15 := by
    obtain ⟨x,s,e⟩ := exists_nonneg_add_of_le (show (480:ℤ)≤t by omega)
    rw [← e]
    apply sub_nonneg.mp
    ring_nf
    positivity
  have y : (16:ℤ)*(t:ℤ)^15≤17*(↑(t-1:ℕ):ℤ)^15 := by rw [Nat.cast_sub (by omega),Nat.cast_one];exact z
  exact_mod_cast y

def roof (n : ℕ) := Nat.find (show ∃ t : ℕ, n≤t^18 from ⟨n,Nat.le_self_pow (by decide) _⟩)

theorem roof_bounds (x : threshold^18≤n) :
    threshold ≤ roof n ∧ n≤(roof n)^18 ∧ (roof n-1)^18<n := by
  have v : 480 < threshold := (very_large (t:=threshold) le_rfl).2
  have m : ∃ t : ℕ, n≤t^18 := ⟨n,Nat.le_self_pow (by decide) _⟩
  have y : n≤(roof n)^18 := Nat.find_spec m
  have i : threshold ≤ roof n := (Nat.pow_le_pow_iff_left (by decide : (18:ℕ)≠0)).mp (x.trans y)
  exact ⟨i,y,lt_of_not_ge (Nat.find_min m (show roof n-1 < roof n by omega))⟩

theorem sixth_power (x : threshold^18≤n) : (exceptional n).card^6 ≤ 17^6*n^5 := by
  obtain ⟨h,v,b⟩ := roof_bounds x
  have y := (eighteen_card h v).trans (round (very_large h).2)
  apply (Nat.pow_le_pow_left y 6).trans
  rw [mul_pow,← pow_mul,show (15:ℕ)*6=18*5 by decide,pow_mul]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left b.le 5)

theorem density_zero (k : ℕ) :
    ∀ n : ℕ, max (threshold^18) ((17*k)^6) ≤ n → k*(exceptional n).card≤n := by
  intro n v
  obtain ⟨a,b⟩ := max_le_iff.mp v
  apply (Nat.pow_le_pow_iff_left (by decide : (6:ℕ)≠0)).mp
  rw [mul_pow]
  apply (Nat.mul_le_mul_left _ (sixth_power a)).trans
  linarith only [Nat.mul_le_mul_right (n^5) b]

end
end A366724.Mulberry
#print axioms A366724.Mulberry.include_region
#print axioms A366724.Mulberry.eighteen_card
#print axioms A366724.Mulberry.round
#print axioms A366724.Mulberry.roof_bounds
#print axioms A366724.Mulberry.sixth_power
#print axioms A366724.Mulberry.density_zero
end

/- MulberryFinal -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def zone (d : ℕ) := ∀ t : ℕ, threshold≤t → d≤t^18 → d∈cover t

theorem alternative (h : 0<d) {a u : ℤ} (f : 0<a) (w : 0<u)
    (p : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Twin d ∨ zone d := by
  by_cases y : Twin d
  · exact .inl y
  right
  intro t k i
  have b : d∈exceptional d := (appears _ _).mpr ⟨⟨h,le_rfl⟩,y,a,u,f,w,p,e⟩
  exact include_region k i b

theorem zones (n : ℕ) (h : threshold^18≤n) (U : Finset ℕ)
    (q : ∀ d∈U, d≤n ∧ zone d) : U.card^6≤17^6*n^5 := by
  obtain ⟨p,a,b⟩ := roof_bounds h
  have v : U ⊆ cover (roof n) := by
    intro x w
    exact (q x w).2 _ p ((q x w).1.trans a)
  have y := ((card_le_card v).trans (card_cover p)).trans (round (very_large p).2)
  apply (Nat.pow_le_pow_left y 6).trans
  rw [mul_pow,← pow_mul,show (15:ℕ)*6=18*5 by decide,pow_mul]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left b.le 5)

theorem count_ap (n : ℕ) (h : threshold^18≤n) (U : Finset ℕ)
    (q : ∀ d∈U, 0<d ∧ d≤n ∧ (¬Two d) ∧ ∃ a u : ℤ, 0<a ∧ 0<u ∧
      1000000<2*u+d ∧ Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    U.card^6≤17^6*n^5 := by
  apply zones _ h
  intro d j
  obtain ⟨a,b,c,x,u,f,w,p,e⟩ := q d j
  have t : Fork.AP x u d 1 := by
    unfold Fork.AP
    rw [show x+1*(u+d)+1*u=x+2*u+d by ring,show x+1*(u+d)=x+u+d by ring]
    exact e
  exact ⟨b,(alternative a f w p t).resolve_left (fun y ↦ c y.two)⟩

end
end A366724.Mulberry
#print axioms A366724.Mulberry.alternative
#print axioms A366724.Mulberry.zones
#print axioms A366724.Mulberry.count_ap
end
