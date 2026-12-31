import IronwoodAll

/- HickoryResultant -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

theorem prime_three (x : ¬ram p d) :
    IsCoprime (p:ℤ) 2 ∧ IsCoprime (p:ℤ) 3 ∧ IsCoprime (p:ℤ) d := by
  obtain ⟨a,b,c⟩ := Clover.nonzero x
  refine ⟨(ip p).coprime_iff_not_dvd.mpr ?_,(ip p).coprime_iff_not_dvd.mpr ?_,
    (ip p).coprime_iff_not_dvd.mpr ?_⟩
  · exact mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by rw [Int.cast_ofNat];exact a)
  · exact mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr (by rw [Int.cast_ofNat];exact b)
  exact mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr c

omit [Fact p.Prime] in
theorem resultant_id (d : ℤ) : 
    (-53613556570*d^3+2496932851200*d^2-26387131199182*d-82728484389888)*Hinge.a d+
    (-1848743330*d^3+37141309440*d^2+100510035207*d-4279059537408)*Hinge.b d =
      2^6*3*(13*269*4547)^2*d^2 := by
  unfold Hinge.a Hinge.b
  ring

theorem impossible_cube (x : ¬ram p d) (v : (p:ℤ)^3∣Hinge.a d) (w : (p:ℤ)^3∣Hinge.b d) : False := by
  obtain ⟨a,b,c⟩ := prime_three x
  have t : (p:ℤ)^3∣2^6*3*(13*269*4547)^2*d^2 := by
    rw [← resultant_id]
    exact dvd_add (dvd_mul_of_dvd_right v _) (dvd_mul_of_dvd_right w _)
  have z : (p:ℤ)^3∣(13*269*4547)^2 :=
    (a.pow_right.mul_right b).pow_left.dvd_of_dvd_mul_left
      (c.pow_left.pow_right.dvd_of_dvd_mul_right t)
  have j : p^3∣(13*269*4547)^2 := by exact_mod_cast z
  have m : p.Prime := Fact.out
  have r := m.dvd_of_dvd_pow ((dvd_pow_self p (by decide : (3:ℕ)≠0)).trans j)
  rw [m.dvd_mul,m.dvd_mul] at r
  rcases r with (r|r)|r
  · obtain rfl := (Nat.prime_dvd_prime_iff_eq m (by norm_num : Nat.Prime 13)).mp r
    exact absurd j (by decide)
  · obtain rfl := (Nat.prime_dvd_prime_iff_eq m (by norm_num : Nat.Prime 269)).mp r
    exact absurd j (by decide)
  obtain rfl := (Nat.prime_dvd_prime_iff_eq m (by norm_num : Nat.Prime 4547)).mp r
  exact absurd j (by decide)

end
end A366724.Hickory
#print axioms A366724.Hickory.prime_three
#print axioms A366724.Hickory.resultant_id
#print axioms A366724.Hickory.impossible_cube
end

/- HickoryZero -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

theorem at_zero (v : branch (0:ZMod p) P) : (p:ℤ)∣P.u := by
  unfold branch at v
  rw [zero_mul] at v
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp v

theorem next_power (v : branch (0:ZMod p) P) (w : branch (0:ZMod p) I)
    (f : Double I P) (h : (p:ℤ)^a ∣ 2*P.w) :
    (p:ℤ)^(a+1) ∣ L d P.u P.v := by
  have l : (p:ℤ)^(a*2+1) ∣ (L d P.u P.v)^2 := by
    apply (cop_den w).pow_left.dvd_of_dvd_mul_right
    rw [double_derivative f,pow_add,pow_one,pow_mul]
    exact mul_dvd_mul (pow_dvd_pow_of_dvd h 2)
      (dvd_add (dvd_mul_of_dvd_right (at_zero w) _)
        (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right (at_zero v) _) _))
  by_cases k : L d P.u P.v=0
  · rw [k];exact dvd_zero _
  have y := Dogwood.eval p k
  have e := (y.pow 2).le l
  exact y.weaken (by omega)

theorem zero_cubic (x : ¬ram p d) (v : branch (0:ZMod p) P)
    (s : (p:ℤ)^3 ∣ L d P.u P.v) (q : (p:ℤ)^2 ∣ 2*P.w) :
    (p:ℤ)^4 ∣ Hinge.b d*P.v^3-2*P.u^3 := by
  have r := (prime_three x).1.pow_left.dvd_of_dvd_mul_left q
  have c : (p:ℤ)^4∣F d P.u P.v := by
    rw [P.eqn,show (p:ℤ)^4=((p:ℤ)^2)^2 by ring]
    exact pow_dvd_pow_of_dvd r _
  have h : (p:ℤ)^4∣P.u*L d P.u P.v :=
    by rw [show (p:ℤ)^4=p*(p:ℤ)^3 by ring];exact mul_dvd_mul (at_zero v) s
  rw [show Hinge.b d*P.v^3-2*P.u^3=F d P.u P.v-P.u*L d P.u P.v by unfold F L;ring]
  exact dvd_sub c h

theorem no_two (x : ¬ram p d) (v : branch (0:ZMod p) P)
    (s : (p:ℤ)^3 ∣ L d P.u P.v) (q : (p:ℤ)^2 ∣ 2*P.w) :
    ¬(p:ℤ)^2∣P.u := by
  intro y
  have i : (p:ℤ)^3 ∣ Hinge.a d*P.v^2 := by
    have z := (pow_dvd_pow (p:ℤ) (by decide : 3≤2*2)).trans
      (show (p:ℤ)^(2*2)∣P.u^2 by rw [pow_mul];exact pow_dvd_pow_of_dvd y 2)
    exact (dvd_add_right (dvd_mul_of_dvd_right z 3)).mp s
  have j : (p:ℤ)^3 ∣ Hinge.b d*P.v^3 := by
    have k := (pow_dvd_pow (p:ℤ) (show 3≤4 by decide)).trans (zero_cubic x v s q)
    exact (dvd_sub_left (dvd_mul_of_dvd_right (pow_dvd_pow_of_dvd (at_zero v) 3) 2)).mp k
  have c := cop_den v
  exact impossible_cube x (c.pow_left.pow_right.dvd_of_dvd_mul_right i)
    (c.pow_left.pow_right.dvd_of_dvd_mul_right j)

end
end A366724.Hickory
#print axioms A366724.Hickory.at_zero
#print axioms A366724.Hickory.next_power
#print axioms A366724.Hickory.zero_cubic
#print axioms A366724.Hickory.no_two
end

/- HickorySum -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

theorem cube_sum (x : ¬ram p d) (h : (p:ℤ)∣u) (i : (p:ℤ)∣v)
    (a : (p:ℤ)^4∣u^3-v^3) (b : (p:ℤ)^2∣u+v) : (p:ℤ)^2∣u := by
  have t : (p:ℤ)^4∣u^3+v^3 := by
    rw [show u^3+v^3=(u+v)*(u^2-u*v+v^2) by ring,
      show (p:ℤ)^4=(p:ℤ)^2*(p:ℤ)^2 by ring]
    exact mul_dvd_mul b (dvd_add (dvd_sub (pow_dvd_pow_of_dvd h _)
      (by rw [sq];exact mul_dvd_mul h i)) (pow_dvd_pow_of_dvd i _))
  have y : (p:ℤ)^4 ∣ u^3 := by
    apply (prime_three x).1.pow_left.dvd_of_dvd_mul_left
    rw [show 2*u^3=(u^3-v^3)+(u^3+v^3) by ring]
    exact dvd_add a t
  by_cases m : u=0
  · rw [m];exact dvd_zero _
  have r := Dogwood.eval p m
  have z := (r.pow 3).le y
  exact r.weaken (by omega)

theorem limited_sum (x : ¬ram p d) (a : branch (0:ZMod p) P) (b : branch (0:ZMod p) I)
    (u : (p:ℤ)^3 ∣ L d P.u P.v) (v : (p:ℤ)^3 ∣ L d I.u I.v)
    (r : (p:ℤ)^2∣2*P.w) (s : (p:ℤ)^2∣2*I.w) :
    ¬(p:ℤ)^2∣P.u*I.v+I.u*P.v := by
  intro i
  apply no_two x a u r
  apply (cop_den b).pow_left.dvd_of_dvd_mul_right
  apply cube_sum x (dvd_mul_of_dvd_left (at_zero a) _) (dvd_mul_of_dvd_left (at_zero b) _) _ i
  apply (prime_three x).1.pow_left.dvd_of_dvd_mul_left
  rw [show 2*((P.u*I.v)^3-(I.u*P.v)^3) =
      (Hinge.b d*I.v^3-2*I.u^3)*P.v^3-(Hinge.b d*P.v^3-2*P.u^3)*I.v^3 by ring]
  exact dvd_sub (dvd_mul_of_dvd_left (zero_cubic x b v s) _)
    (dvd_mul_of_dvd_left (zero_cubic x a u r) _)

theorem squeeze (h : ¬(p:ℤ)^2∣u)
    (a₀ : (p:ℤ)^(a+1) ∣ u*v) : (p:ℤ)^a ∣ v := by
  by_cases j : v=0
  · rw [j];exact dvd_zero _
  have i : u≠0 := by intro y;apply h;rw [y];exact dvd_zero _
  have w := Dogwood.eval p i
  have z := Dogwood.eval p j
  have l := (w.mul z).le a₀
  have r : u.natAbs.factorization p<2 := by
    by_contra! y
    exact h (w.weaken y)
  exact z.weaken (by omega)

end
end A366724.Hickory
#print axioms A366724.Hickory.cube_sum
#print axioms A366724.Hickory.limited_sum
#print axioms A366724.Hickory.squeeze
end

/- HickoryDifferent -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

theorem higher_close (x : ¬ram p d) (s : r≠0)
    (a : branch r P) (b : branch r I)
    (u : (p:ℤ)^n₀ ∣ L d P.u P.v) (v : (p:ℤ)^n₀ ∣ L d I.u I.v) :
    (p:ℤ)^n₀ ∣ P.u*I.v-I.u*P.v := by
  obtain ⟨f,g,_⟩ := nonzero x
  have k : (↑(3*(P.u*I.v+I.u*P.v):ℤ):ZMod p)≠0 := by
    unfold branch at a b
    push_cast
    rw [a,b,show r*P.v*I.v+r*I.v*P.v=2*r*P.v*I.v by ring]
    exact mul_ne_zero g (mul_ne_zero (mul_ne_zero (mul_ne_zero f s)
      (coord_nonzero P.cop a)) (coord_nonzero I.cop b))
  have t := (ip p).coprime_iff_not_dvd.mpr
    (mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr k)
  apply t.pow_left.dvd_of_dvd_mul_left
  rw [show 3*(P.u*I.v+I.u*P.v)*(P.u*I.v-I.u*P.v) =
    L d P.u P.v*I.v^2-L d I.u I.v*P.v^2 by unfold L;ring]
  exact dvd_sub (dvd_mul_of_dvd_left u _) (dvd_mul_of_dvd_left v _)


theorem same_order (g : 480<d) (x : ¬ram p d)
    (h : Lift R P) (i : Lift S I) (a : singular r R) (b : singular r S)
    (j : singular r (R+R)) (w : singular r (S+S))
    (c : singular r (R+S)) (f : singular r (R-S))
    (u : Val p (2*P.w) n₀) (l : Val p (2*I.w) n₀) : False := by
  obtain ⟨U,m⟩ := lift g j.1
  obtain ⟨V,n⟩ := lift g w.1
  have o := twice_base g h.nz h.x m.x
  have s := twice_base g i.nz i.x n.x
  suffices k : (p:ℤ)^n₀ ∣ P.u*I.v-I.u*P.v by
    have t := (u.mul l).le (measure g h i a b c f k)
    omega
  by_cases k : n₀≤1
  · exact (pow_dvd_pow (p:ℤ) k).trans (by rw [pow_one];exact det_dvd (h.branch_at a) (i.branch_at b))
  by_cases z : r=0
  case neg =>
    exact higher_close x z (h.branch_at a) (i.branch_at b)
      ((at_power o (cop_den (m.branch_at j)) u.low).trans (Int.gcd_dvd_right _ _))
      ((at_power s (cop_den (n.branch_at w)) l.low).trans (Int.gcd_dvd_right _ _))
  subst r
  have p₁ := next_power (h.branch_at a) (m.branch_at j) o u.low
  have p₂ := next_power (i.branch_at b) (n.branch_at w) s l.low
  have v : (p:ℤ)^3∣(p:ℤ)^(n₀+1) := pow_dvd_pow _ (by omega)
  apply squeeze (limited_sum x (h.branch_at a) (i.branch_at b) (v.trans p₁) (v.trans p₂)
      (u.weaken (by omega)) (l.weaken (by omega)))
  apply (prime_three x).2.1.pow_left.dvd_of_dvd_mul_left
  rw [show 3*((P.u*I.v+I.u*P.v)*(P.u*I.v-I.u*P.v)) =
    L d P.u P.v*I.v^2-L d I.u I.v*P.v^2 by unfold L;ring]
  exact dvd_sub (dvd_mul_of_dvd_left p₁ _) (dvd_mul_of_dvd_left p₂ _)

end
end A366724.Hickory
#print axioms A366724.Hickory.higher_close
#print axioms A366724.Hickory.same_order
end

/- HickoryLevel -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

omit [Fact p.Prime] in
theorem w_nonzero (g : 480<d) (P : Base d) : 2*P.w≠0 := by
  apply mul_ne_zero (by decide)
  intro e
  have t := homogeneous (u:=P.u) d P.vp
  rw [P.eqn,e,zero_pow (by decide),Int.cast_zero] at t
  exact mul_ne_zero (Nettle.rational g _) (pow_ne_zero _ (by exact_mod_cast P.vp.ne')) t

theorem w_branch (c : Node d r) (e : branch r P) : (p:ℤ)∣2*P.w := by
  have t := congrArg (Int.cast (R:=ZMod p)) P.eqn
  unfold F at t
  push_cast at t
  rw [e,c.one,c.two] at t
  apply dvd_mul_of_dvd_right
  apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mp
  apply eq_zero_of_pow_eq_zero (n:=2)
  rw [← t];ring

def level (p : ℕ) (g : 480<d) (R : (W d).Point) : ℕ := by
  classical
  exact if n : R≠0 then (2*(Classical.choose (lift g n)).w).natAbs.factorization p else 0

theorem level_ok (p : ℕ) [Fact p.Prime] (g : 480<d) (n : R≠0) :
    ∃ P : Base d, Lift R P ∧ Val p (2*P.w) (level p g R) := by
  classical
  unfold level
  rw [dif_pos n]
  exact ⟨_,Classical.choose_spec (lift g n),Dogwood.eval p (w_nonzero g _)⟩

theorem level_bounds (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (c : Node d r) (e : R∈lane T) (z : singular r R) :
    1 ≤ level p g R ∧ (p:ℤ)^(2*level p g R+1)∣Clover.form d := by
  obtain ⟨P,h,a⟩ := level_ok p g z.1
  have j := must_double g c (fixed_away c x t) e z
  obtain ⟨I,i⟩ := lift g j.1
  have u : 1 ≤ level p g R := a.le (by rw [pow_one];exact w_branch c (h.branch_at z))
  have f := twice_base g h.nz h.x i.x
  have b := at_power f (cop_den (i.branch_at j)) a.low
  have q := (local_bound g t e h.nz h.top h.low f i.top i.low).2 p
    Fact.out ((dvd_pow_self _ (show level p g R≠0 by omega)).trans b) x
  have m : (p:ℤ)^(2*level p g R+1)∣total d := by
    rw [pow_succ,mul_comm 2,pow_mul,mul_comm]
    exact (mul_dvd_mul_left _ (pow_dvd_pow_of_dvd b 2)).trans q
  have v := (regular_p (p:=p) Fact.out x).2
  unfold total at m
  rw [mul_assoc (16*d^2)] at m
  exact ⟨u,v.pow_left.dvd_of_dvd_mul_left m⟩

end
end A366724.Hickory
#print axioms A366724.Hickory.w_nonzero
#print axioms A366724.Hickory.w_branch
#print axioms A366724.Hickory.level_ok
#print axioms A366724.Hickory.level_bounds
end

/- HickoryConsecutive -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

theorem unequal_levels (g : 480<d) (x : ¬ram p d) (a : singular r R) (b : singular r S)
    (j : singular r (R+R)) (w : singular r (S+S)) (c : singular r (R+S)) (f : singular r (R-S)) :
    level p g R ≠ level p g S := by
  obtain ⟨P,h,y⟩ := level_ok p g a.1
  obtain ⟨I,i,z⟩ := level_ok p g b.1
  intro q
  rw [q] at y
  exact same_order g x h i a b j w c f y z

theorem injective (g : 480<d) (x : ¬ram p d) (e : ∀ i : ℕ, 1 ≤ i → i ≤ 2*n₀ →
      singular r (i • R)) :
    Set.InjOn (fun i : ℕ ↦ level p g (i • R)) ↑(Icc 1 n₀) := by
  have a (i j : ℕ) (i₀ : 1 ≤ i) (j₀ : 1 ≤ j) (u : i≤n₀) (v : j≤n₀) (w : j < i) :
      level p g (i • R) ≠ level p g (j • R) := by
    apply unequal_levels g x (e i i₀ (by omega)) (e j j₀ (by omega))
    · rw [← add_smul];exact e _ (by omega) (by omega)
    · rw [← add_smul];exact e _ (by omega) (by omega)
    · rw [← add_smul];exact e _ (by omega) (by omega)
    rw [sub_eq_add_neg,← sub_nsmul _ w.le]
    exact e _ (by omega) (by omega)
  intro i hi j hj eq
  obtain ⟨i₀,u⟩ := mem_Icc.mp hi
  obtain ⟨j₀,v⟩ := mem_Icc.mp hj
  exact le_antisymm (le_of_not_gt (fun w ↦ a i j i₀ j₀ u v w eq))
    (le_of_not_gt (fun w ↦ a j i j₀ i₀ v u w eq.symm))

theorem consecutive (g : 480<d) (t : coord T=tx d) (x : ¬ram p d)
    (c : Node d r) (a : R∈lane T) (h : 0 < n₀)
    (e : ∀ i : ℕ, 1 ≤ i → i ≤ 2*n₀ → singular r (i • R)) :
    (p:ℤ)^(2*n₀+1)∣Clover.form d := by
  by_contra l
  have j : Set.MapsTo (fun i : ℕ ↦ level p g (i • R)) ↑(Icc 1 n₀) ↑(Ico 1 n₀) := by
    intro i b
    obtain ⟨m,n⟩ := mem_Icc.mp b
    obtain ⟨q,w⟩ := level_bounds g t x c ((lane T).nsmul_mem a i) (e i m (by omega))
    apply mem_Ico.mpr
    refine ⟨q,?_⟩
    by_contra! y
    exact l ((pow_dvd_pow _ (show 2*n₀+1≤2*level p g (i • R)+1 by omega)).trans w)
  have v := Finset.card_le_card_of_injOn _ j (injective g x e)
  rw [Nat.card_Icc,Nat.card_Ico] at v
  omega

end
end A366724.Hickory
#print axioms A366724.Hickory.unequal_levels
#print axioms A366724.Hickory.injective
#print axioms A366724.Hickory.consecutive
end

/- HickoryFifteen -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

omit [Fact p.Prime] in
theorem cover15 (i : ℕ) (a : 1 ≤ i) (b : i≤14) :
    ∃ u v : ℤ, u*(i:ℤ)+v*15=3 ∨ u*(i:ℤ)+v*15=5 := by
  interval_cases i
  · exact ⟨3,0,by decide⟩
  · exact ⟨9,-1,by decide⟩
  · exact ⟨1,0,by decide⟩
  · exact ⟨5,-1,by decide⟩
  · exact ⟨1,0,by decide⟩
  · exact ⟨3,-1,by decide⟩
  · exact ⟨5,-2,by decide⟩
  · exact ⟨6,-3,by decide⟩
  · exact ⟨2,-1,by decide⟩
  · exact ⟨2,-1,by decide⟩
  · exact ⟨3,-2,by decide⟩
  · exact ⟨4,-3,by decide⟩
  · exact ⟨5,-4,by decide⟩
  · exact ⟨10,-9,by decide⟩

theorem fifteen (g : 480<d) (t : coord ((15:ℤ) • R)=tx d)
    (x : ¬ram p d) (c : Node d r) (a : singular r ((3:ℤ) • R))
    (b : singular r ((5:ℤ) • R)) : (p:ℤ)^15∣Clover.form d := by
  have w : R ∈ lane ((15:ℤ) • R) := ⟨15,1,by decide,by rw [one_zsmul]⟩
  apply consecutive (n₀:=7) g t x c w (by decide)
  intro i v h
  obtain ⟨j,k,u⟩ := cover15 i v h
  by_contra s
  rw [← natCast_zsmul] at s
  have y := c.away g (c.mul_away g s j) (c.mul_away g (fixed_away c x t) k)
  rw [← mul_zsmul,← mul_zsmul,← add_zsmul] at y
  rcases u with o|o
  · rw [o] at y;exact y a
  rw [o] at y;exact y b

end
end A366724.Hickory
#print axioms A366724.Hickory.cover15
#print axioms A366724.Hickory.fifteen
end

/- HickoryShared -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open Dogwood
open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u v w l m n z h₀ : ℤ} {x y s t : ℚ} {R S T : (W d).Point}
variable {P I J₀ K : Base d} {p : ℕ} {r : ZMod p}
open Dogwood (Val)
variable {a b c n₀ m₀ : ℕ}
variable [Fact p.Prime]

def strict (p : ℕ) (d : ℤ) := ram p d ∨ (p:ℤ)^15∣Clover.form d

theorem shared {x y : ℤ} (g : 480<d) (t : coord ((15:ℤ) • R)=tx d)
    (c : Track R)
    (u : coord ((3:ℤ) • R)=(x:ℚ)) (v : coord ((5:ℤ) • R)=(y:ℚ))
    (e : N5 d x=Dogwood.E d x^2*(z-x)) (b : N3 d y=Dogwood.B d y^2*(z-y))
    (f : (p:ℤ)∣Dogwood.E d x) (h : (p:ℤ)∣Dogwood.B d y) : strict p d := by
  by_cases a : ram p d
  · exact .inl a
  have r := five_node a e f
  have j := three_node a b h
  have l := gives (p:=p) c.five.nz v
  rw [← same_root a r j] at l
  exact .inr (fifteen g t a r (gives c.three.nz u) l)

end
end A366724.Hickory
#print axioms A366724.Hickory.shared
end

/- HickoryCertificate -/
section
namespace A366724.Hickory
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open Dogwood
open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

structure Certificate (d x y z : ℤ) : Prop where
  fixed : 9*z=261-8*d^2
  three : N3 d y=Dogwood.B d y^2*(z-y)
  five : N5 d x=Dogwood.E d x^2*(z-x)
  pos3 : 0<rhs d y
  pos5 : 0<rhs d x
  nonzero3 : Dogwood.B d y≠0
  nonzero5 : Dogwood.E d x≠0
  dv3 : Dogwood.B d y∣Dogwood.Z d
  dv5 : Dogwood.E d x∣Dogwood.Z d^3
  common : ∀ p : ℕ, p.Prime → (p:ℤ)∣Dogwood.E d x → (p:ℤ)∣Dogwood.B d y → strict p d

def Includes (d M : ℤ) :=
  ∀ p n : ℕ, p.Prime → strict p d → (p:ℤ)^n∣Clover.form d → (p:ℤ)^n∣M

theorem prod_global {M : ℤ} (g : 480<d) (c : Certificate d x y z) (e : Includes d M) :
    Dogwood.E d x * Dogwood.B d y^3 ∣ Dogwood.Z d^3*(64*d^2*M)^3 := by
  by_cases f : Clover.form d=0
  · have : Dogwood.Z d=0 := by rw [show Dogwood.Z d=64*d^2*Clover.form d by unfold Dogwood.Z total Clover.form;ring,f,mul_zero]
    rw [this,zero_pow (by decide),zero_mul]
    exact dvd_zero _
  have v : 0<d := by omega
  have a : 64*d^2≠0 := by positivity
  have j : Dogwood.Z d=64*d^2*Clover.form d := by unfold Dogwood.Z total Clover.form;ring
  apply by_order (mul_ne_zero c.nonzero5 (pow_ne_zero 3 c.nonzero3))
  intro p hp n t
  have l := Dogwood.eval p c.nonzero5
  have r := eval p c.nonzero3
  have w := l.mul (r.pow 3)
  have u := t.unique w
  rw [u,pow_add]
  by_cases b : (p:ℤ)∣Dogwood.E d x
  case neg =>
    have y : (Dogwood.E d x).natAbs.factorization p=0 := (of_unit (a:=0)
      (show Dogwood.E d x=(p:ℤ)^0*Dogwood.E d x by simp) b).unique l |>.symm
    rw [y,pow_zero,one_mul]
    exact dvd_mul_of_dvd_left ((r.pow 3).low.trans (pow_dvd_pow_of_dvd c.dv3 3)) _
  by_cases h : (p:ℤ)∣Dogwood.B d y
  case neg =>
    have y₀ : (Dogwood.B d y).natAbs.factorization p=0 := (of_unit (a:=0)
      (show Dogwood.B d y=(p:ℤ)^0*Dogwood.B d y by simp) h).unique r |>.symm
    rw [y₀,zero_mul,pow_zero,mul_one]
    exact dvd_mul_of_dvd_left (l.low.trans c.dv5) _
  apply mul_dvd_mul (l.low.trans c.dv5)
  rw [pow_mul]
  apply pow_dvd_pow_of_dvd
  have q := eval p f
  have s := eval p a
  have i := r.low.trans c.dv3
  rw [j] at i
  have m := (s.mul q).le i
  exact (pow_dvd_pow _ m).trans (Dogwood.times s.low (e p _ hp.out (c.common p hp.out b h) q.low))

theorem bounded_certificate (g : 480<d) (h : room d) (c : Fifteenth d) :
    ∃ x y z : ℤ, Certificate d x y z ∧ 2*|x| ≤ 3*d^2 ∧ 2*|y| ≤ 3*d^2 := by
  obtain ⟨S,s,t,k,_⟩ := c
  obtain ⟨x,u⟩ := s.three.integer
  obtain ⟨y,v⟩ := s.five.integer
  obtain ⟨z,e⟩ := k.integer
  have f : 9*z=261-8*d^2 := by
    have a := e.symm.trans t
    rw [tx,eq_div_iff (by norm_num),mul_comm] at a
    exact_mod_cast a
  have y₀ : coord ((3:ℤ) • ((5:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  have x₀ : coord ((5:ℤ) • ((3:ℤ) • S))=(z:ℚ) := by rw [← mul_zsmul];exact e
  obtain ⟨b,l,r⟩ := three_integral g h s.five.nz v y₀
  have n : (5:ℤ) • ((3:ℤ) • S)≠0 := by rw [← mul_zsmul];exact k.nz
  obtain ⟨i,j,w⟩ := five_integral g h s.three.nz u n x₀
  have z₀ : (z:ℚ)≤(d:ℚ)^2 := by
    exact_mod_cast (show z≤d^2 by linarith only [f,pow_le_pow_left₀ (by decide) g.le 2])
  refine ⟨x,y,z,⟨f,b,i,pos_rhs g s.five.nz v,pos_rhs g s.three.nz u,l,j,r,w,?_⟩,
    small g s.three.nz u (fun q ↦ z₀.not_gt (x₀ ▸ fifth_right g h s.three.nz n q)),
    small g s.five.nz v (fun q ↦ z₀.not_gt (y₀ ▸ shift_right g h s.five.nz q))⟩
  intro p q
  have : Fact p.Prime := ⟨q⟩
  exact shared g t s u v i b

theorem bound_global {M : ℤ} (g : 480<d) (h : room d)
    (c : Fifteenth d) (s : 0<M) (w : Includes d M) :
    d^2≤16384*M := by
  obtain ⟨x,y,z,t,b,e⟩ := bounded_certificate g h c
  obtain ⟨_,zp,zb⟩ := Z_bound g
  have l : 0<d := by omega
  have r := prod_global g t w
  have u : -Dogwood.E d x*Dogwood.B d y^3 ∣ Dogwood.Z d^3*(64*d^2*M)^3 := by rwa [neg_mul,neg_dvd]
  have v := Int.le_of_dvd (by positivity) u
  have a := mul_le_mul (E_bound g b) (pow_le_pow_left₀ (by positivity) (B_bound g e) 3)
    (by positivity) ((show 0≤8*d^24 by positivity).trans (E_bound g b))
  have n := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ zp.le zb 3)
    (show 0≤(64*d^2*M)^3 by positivity)
  have k := a.trans (v.trans n)
  apply (pow_le_pow_iff_left₀ (by positivity) (by positivity) (by decide : 3≠0)).mp
  apply le_of_mul_le_mul_left _ (show (0:ℤ)<64*d^42 by positivity)
  linarith only [k]

end
end A366724.Hickory
#print axioms A366724.Hickory.prod_global
#print axioms A366724.Hickory.bounded_certificate
#print axioms A366724.Hickory.bound_global
end
