import ChestnutAll

/- DogwoodVal -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {p a b c e z h i j k m n : ℕ} {q l u v w f r x y s t : ℤ}

structure Val (p : ℕ) (u : ℤ) (a : ℕ) : Prop where
  low : (p:ℤ)^a∣u
  high : ¬(p:ℤ)^(a+1)∣u

theorem Val.ne (x : Val p u a) : u≠0 :=
  fun h ↦ x.high (by rw [h];exact dvd_zero _)

theorem Val.le (x : Val p u a) (y : (p:ℤ)^b∣u) : b≤a := by
  by_contra! z
  exact x.high ((pow_dvd_pow _ z).trans y)

theorem Val.unique (x : Val p u a) (y : Val p u b) : a=b :=
  le_antisymm (y.le x.low) (x.le y.low)

theorem Val.weaken (x : Val p u a) (y : b≤a) : (p:ℤ)^b∣u :=
  (pow_dvd_pow _ y).trans x.low

theorem Val.unit (x : Val p u a) : ∃ w : ℤ, u=(p:ℤ)^a*w ∧ ¬(p:ℤ)∣w := by
  obtain ⟨t,y⟩ := x.low
  refine ⟨t,y,fun j ↦ x.high ?_⟩
  rw [pow_succ,y]
  exact mul_dvd_mul_left _ j

variable [Fact p.Prime]

theorem of_unit (h : u=(p:ℤ)^a*w) (s : ¬(p:ℤ)∣w) : Val p u a := by
  refine ⟨⟨w,h⟩,?_⟩
  rw [h,pow_succ]
  exact fun v ↦ s (Int.dvd_of_mul_dvd_mul_left (pow_ne_zero _ (ip p).ne_zero) v)

theorem Val.mul (x : Val p u a) (y : Val p v b) : Val p (u*v) (a+b) := by
  obtain ⟨s,r,h⟩ := x.unit
  obtain ⟨t,w,e⟩ := y.unit
  apply of_unit (w:=s*t)
  · rw [pow_add,r,w,mul_mul_mul_comm]
  exact mt (ip p).dvd_mul.mp (not_or.mpr ⟨h,e⟩)

theorem Val.pow (x : Val p u a) (n : ℕ) : Val p (u^n) (a*n) := by
  obtain ⟨s,r,h⟩ := x.unit
  apply of_unit (w:=s^n)
  · rw [pow_mul,r,mul_pow]
  exact fun y ↦ h ((ip p).dvd_of_dvd_pow y)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.Val.ne
#print axioms A366724.Dogwood.Val.le
#print axioms A366724.Dogwood.Val.unique
#print axioms A366724.Dogwood.Val.weaken
#print axioms A366724.Dogwood.Val.unit
#print axioms A366724.Dogwood.of_unit
#print axioms A366724.Dogwood.Val.mul
#print axioms A366724.Dogwood.Val.pow
end

/- DogwoodPrime -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {p a b c e z h i j k m n : ℕ} {q l u v w f r x y s t : ℤ}

variable [Fact p.Prime]
theorem eval (p : ℕ) [Fact p.Prime] (x : u≠0) :
    Val p u (u.natAbs.factorization p) := by
  have h : p.Prime := Fact.out
  have z := Int.natAbs_ne_zero.mpr x
  constructor
  · rw [← Nat.cast_pow,Int.natCast_dvd]
    exact (h.pow_dvd_iff_le_factorization z).mpr le_rfl
  rw [← Nat.cast_pow,Int.natCast_dvd]
  exact Nat.pow_succ_factorization_not_dvd z h

theorem by_order (x : u≠0)
    (f : ∀ (p : ℕ) [Fact p.Prime] (a : ℕ), Val p u a → (p:ℤ)^a ∣ v) : u∣v := by
  rw [← Int.natAbs_dvd_natAbs]
  apply (Nat.dvd_iff_prime_pow_dvd_dvd _ _).mpr
  intro q n r e
  have : Fact q.Prime := ⟨r⟩
  have t := eval q x
  rw [← Int.natCast_dvd,Nat.cast_pow] at e ⊢
  exact (pow_dvd_pow _ (t.le e)).trans (f q _ t)

omit [Fact p.Prime] in
theorem plus (s : (p:ℤ)^a∣u) (h : (p:ℤ)^b∣v) :
    (p:ℤ)^(min a b)∣u+v :=
  dvd_add ((pow_dvd_pow _ (min_le_left _ _)).trans s)
    ((pow_dvd_pow _ (min_le_right _ _)).trans h)

omit [Fact p.Prime] in
theorem minus (s : (p:ℤ)^a∣u) (h : (p:ℤ)^b∣v) :
    (p:ℤ)^(min a b)∣u-v :=
  dvd_sub ((pow_dvd_pow _ (min_le_left _ _)).trans s)
    ((pow_dvd_pow _ (min_le_right _ _)).trans h)

omit [Fact p.Prime] in
theorem times (s : (p:ℤ)^a∣u) (h : (p:ℤ)^b∣v) :
    (p:ℤ)^(a+b)∣u*v := by rw [pow_add];exact mul_dvd_mul s h

omit [Fact p.Prime] in
theorem raise_by (s : (p:ℤ)^a∣u) (i : ℕ) : (p:ℤ)^(a*i)∣u^i := by
  rw [pow_mul];exact pow_dvd_pow_of_dvd s i

omit [Fact p.Prime] in
theorem Val.add_small (s : Val p u a) (h : (p:ℤ)^b∣v) (f : a < b) : Val p (u+v) a := by
  have t := (pow_dvd_pow (p:ℤ) (show a+1≤b by omega)).trans h
  exact ⟨dvd_add s.low ((pow_dvd_pow _ f.le).trans h),fun w ↦ s.high ((dvd_add_left t).mp w)⟩

omit [Fact p.Prime] in
theorem Val.diff_min (s : Val p u a) (h : Val p v b) (f : Val p (u-v) c) (t : a≠b) : c=min a b := by
  have i := s.le (show (p:ℤ)^min c b ∣ u by simpa using plus f.low h.low)
  have j := h.le (show (p:ℤ)^min a c ∣ v by simpa using minus s.low f.low)
  have k := f.le (minus s.low h.low)
  omega

end
end A366724.Dogwood
#print axioms A366724.Dogwood.eval
#print axioms A366724.Dogwood.by_order
#print axioms A366724.Dogwood.plus
#print axioms A366724.Dogwood.minus
#print axioms A366724.Dogwood.times
#print axioms A366724.Dogwood.raise_by
#print axioms A366724.Dogwood.Val.add_small
#print axioms A366724.Dogwood.Val.diff_min
end

/- DogwoodThird -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {p a b c e z h i j k m n : ℕ} {q l u v w f r x y s t : ℤ}

def third (q l t : ℤ) := l^2-t*q^2
def tail (q l t : ℤ) := 2*l*third q l t+q^4
def fifth (q l t : ℤ) := q^4*tail q l t-third q l t^3
def disc (q l t : ℤ) :=
  (-64*l+16*t^2)*third q l t+8*t*l*q^2-27*q^4

theorem second_identity (q l t : ℤ) :
    third q l t^3*(disc q l t*q^4) =
      (tail q l t-q^4)^3*tail q l t+
        third q l t^3*(-8*tail q l t^2-20*tail q l t*q^4+q^8+16*third q l t^3) := by
  unfold disc tail third
  ring

variable [Fact p.Prime]

theorem length (v : Val p q a) (w : Val p (third q l t) b) :
    ∃ h : ℕ, (p:ℤ)^h∣l ∧ min b (2*a) ≤ 2*h := by
  by_cases e : l=0
  · exact ⟨a,by rw [e];exact dvd_zero _,min_le_right _ _⟩
  have y := eval p e
  refine ⟨_,y.low,?_⟩
  have c : (p:ℤ)^min b (a*2)∣l^2 := by
    rw [show l^2=third q l t+t*q^2 by unfold third;ring]
    exact plus w.low (dvd_mul_of_dvd_right (v.pow 2).low _)
  have := (y.pow 2).le c
  omega

theorem tail_order (v : Val p q a) (w : Val p (third q l t) b)
    (s : (p:ℤ)^h∣l) (e : 4*a < h+b) : Val p (tail q l t) (a*4) := by
  rw [tail,add_comm]
  exact (v.pow 4).add_small (times (dvd_mul_of_dvd_right s _) w.low) (by omega)

theorem basic (v : Val p q a) (w : Val p (third q l t) b)
    (s : (p:ℤ)^h∣l) (e : min b (2*a) ≤ 2*h) : (p:ℤ)^min b (3*a)∣disc q l t := by
  have y := minus (plus (dvd_mul_of_dvd_right w.low (-64*l+16*t^2))
    (times (dvd_mul_of_dvd_right s (8*t)) (v.pow 2).low))
    (dvd_mul_of_dvd_right (v.pow 4).low 27)
  have j : min b (3*a)≤min (min b (h+a*2)) (a*4) := by omega
  exact (pow_dvd_pow _ j).trans y

theorem three_dvd (n : q≠0) (m : third q l t≠0)
    (f : third q l t^2 ∣ q^2*tail q l t) : third q l t∣disc q l t := by
  apply by_order m
  intro p hp b w
  have v := eval p n
  obtain ⟨h,s,r⟩ := length v w
  have y : b≤3*q.natAbs.factorization p := by
    by_contra! e
    have u := tail_order v w s (by omega)
    have := ((v.pow 2).mul u).le ((w.pow 2).low.trans f)
    omega
  simpa only [min_eq_left y] using basic v w s r

end
end A366724.Dogwood
#print axioms A366724.Dogwood.second_identity
#print axioms A366724.Dogwood.length
#print axioms A366724.Dogwood.tail_order
#print axioms A366724.Dogwood.basic
#print axioms A366724.Dogwood.three_dvd
end

/- DogwoodFifth -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

variable {p a b c e z h i j k m n : ℕ} {q l u v w f r x y s t : ℤ}
variable [Fact p.Prime]

theorem further (v : Val p q a) (w : Val p (third q l t) b)
    (f : Val p (tail q l t) c) (d : Val p (disc q l t) z) :
    min ((min c (a*4))*3+c) (b*3+min (min (min (c*2) (c+a*4)) (a*8)) (b*3)) ≤ b*3+(z+a*4) := by
  apply ((w.pow 3).mul (d.mul (v.pow 4))).le
  rw [second_identity]
  apply plus
  · exact times (raise_by (minus f.low (v.pow 4).low) _) f.low
  exact times (w.pow 3).low
    (plus (plus (minus (dvd_mul_of_dvd_right (f.pow 2).low _)
      (times (dvd_mul_of_dvd_right f.low _) (v.pow 4).low)) (v.pow 8).low)
      (dvd_mul_of_dvd_right (w.pow 3).low _))

theorem top_order (v : Val p q a) (w : Val p (third q l t) b)
    (f : Val p (tail q l t) c) (u : Val p (fifth q l t) e)
    (m : fifth q l t^2∣q^2*third q l t*tail q l t*(fifth q l t+tail q l t^2))
    (l₀ : c*2 < e) : e*2 ≤ a*2+b+c+c*2 := by
  have z := (f.pow 2).add_small u.low l₀
  rw [add_comm] at z
  exact ((((v.pow 2).mul w).mul f).mul z).le ((u.pow 2).low.trans m)

omit [Fact p.Prime] in
theorem compare_orders (r : min b (2*a) ≤ 2*h) (v : min b (3*a)≤z)
    (k : min (h+b) (a*4)≤c) (l : 4*a < h+b → c=a*4)
    (f : a*4+c≠b*3 → e=min (a*4+c) (b*3))
    (g : c*2 < e → e*2 ≤ a*2+b+c+c*2)
    (w : min ((min c (a*4))*3+c) (b*3+min (min (min (c*2) (c+a*4)) (a*8)) (b*3)) ≤
      b*3+(z+a*4)) : e≤z*3 := by
  by_cases i : 4*a < h+b
  · have := l i
    omega
  by_cases m : a*4+c=b*3
  · omega
  have := f m
  omega

theorem count (v : Val p q a) (w : Val p (third q l t) b)
    (f : Val p (tail q l t) c) (u : Val p (fifth q l t) e) (d : Val p (disc q l t) z)
    (m : fifth q l t^2∣q^2*third q l t*tail q l t*(fifth q l t+tail q l t^2)) : e≤z*3 := by
  obtain ⟨h,s,r⟩ := length v w
  have k := f.le (plus (times (dvd_mul_of_dvd_right s (2:ℤ)) w.low) (v.pow 4).low)
  exact compare_orders r (d.le (basic v w s r)) k (fun i ↦ f.unique (tail_order v w s i))
    (((v.pow 4).mul f).diff_min (w.pow 3) u) (top_order v w f u m) (further v w f d)

omit [Fact p.Prime] in
theorem five_dvd (n : q≠0) (s : third q l t≠0) (h : tail q l t≠0) (y : fifth q l t≠0)
    (m : fifth q l t^2∣q^2*third q l t*tail q l t*(fifth q l t+tail q l t^2)) :
    fifth q l t ∣ disc q l t^3 := by
  by_cases j : disc q l t=0
  · rw [j,zero_pow (by decide)];exact dvd_zero _
  apply by_order y
  intro p hp e u
  have v := eval p j
  exact (v.pow 3).weaken (count (eval p n) (eval p s) (eval p h) u v m)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.further
#print axioms A366724.Dogwood.top_order
#print axioms A366724.Dogwood.compare_orders
#print axioms A366724.Dogwood.count
#print axioms A366724.Dogwood.five_dvd
end

/- DogwoodAlgebra -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

theorem substitute {q l b k x u v s : ℚ} (a : q*u=b) (c : b^2*v=q*k)
    (p : b=l^2-3*x*q) (r : k=2*l*b+q^2) (n : q≠0) (m : b≠0)
    (t : (u-v)^2*s=q+2*l*(u+v)+12*x*u*v+2*u*v*(u+v)) :
    (q^2*k-b^3)^2*s=q*b*k*(q^2*k-b^3+k^2) := by
  have f : u=b/q := (eq_div_iff n).mpr (by rw [mul_comm,a])
  have g : v=q*k/b^2 := (eq_div_iff (pow_ne_zero 2 m)).mpr (by rw [mul_comm,c])
  rw [f,g] at t
  field_simp at t
  linear_combination t + 4*q*b^3*k*p - q*b*(b^3+2*b*k*l+k^2)*r

theorem left_coord {d : ℤ} {x u v s : ℚ}
    (t : (u-v)^2*(s+x)=2*Yarrow.trace d u v) :
    (u-x-(v-x))^2*(s-x)=4*rhs (d:ℚ) x+2*(3*x^2+Hinge.a (d:ℚ))*(u-x+(v-x))+
      12*x*(u-x)*(v-x)+2*(u-x)*(v-x)*(u-x+(v-x)) := by
  unfold Yarrow.trace at t
  unfold rhs
  linear_combination t

end
end A366724.Dogwood
#print axioms A366724.Dogwood.substitute
#print axioms A366724.Dogwood.left_coord
end

/- DogwoodIntegral -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

def V (d x : ℤ) := 4*rhs d x
def deriv (d x : ℤ) := 3*x^2+Hinge.a d
def B (d x : ℤ) := deriv d x^2-3*x*V d x
def K (d x : ℤ) := 2*deriv d x*B d x+V d x^2
def E (d x : ℤ) := V d x^2*K d x-B d x^3
def Z (d : ℤ) := 4*total d
def N3 (d x : ℤ) := V d x*K d x
def N5 (d x : ℤ) := V d x*B d x*K d x*(E d x+K d x^2)

theorem equation_B (d x : ℤ) : B d x=psi d x 1 := by
  rw [psi_sq]
  unfold B V deriv L F rhs
  ring

theorem integer_point (g : 480<d) (n : R≠0) (e : coord R=(x:ℚ)) :
    ∃ y : ℤ, y^2=V d x ∧ y≠0 := by
  obtain ⟨P,_,u,v⟩ := recover g n
  rw [e,Rat.num_intCast] at u
  rw [e,Rat.den_intCast,Nat.cast_one] at v
  have k := P.eqn
  rw [u,v] at k
  have t : rhs d x=P.w^2 := by simpa only [F,rhs,one_pow,mul_one] using k
  refine ⟨2*P.w,by rw [V,t];ring,mul_ne_zero (by decide) ?_⟩
  intro a
  rw [a,zero_pow (by decide)] at t
  exact Nettle.integral g x t

theorem packages (e : y^2=V d x) :
    third y (deriv d x) (3*x)=B d x ∧ tail y (deriv d x) (3*x)=K d x ∧
    fifth y (deriv d x) (3*x)=E d x ∧ disc y (deriv d x) (3*x)=Z d := by
  have a : third y (deriv d x) (3*x)=B d x := by rw [third,B,e]
  have c : tail y (deriv d x) (3*x)=K d x := by
    rw [tail,K,a,show y^4=(y^2)^2 by ring,e]
  refine ⟨a,c,by rw [fifth,E,c,a,show y^4=(y^2)^2 by ring,e],?_⟩
  rw [disc,a,B,show y^4=(y^2)^2 by ring,e]
  have l := disc_id d x 1
  unfold Z total deriv V rhs
  unfold F L at l
  linear_combination -4*l

theorem V_ne (g : 480<d) (x : ℤ) : V d x≠0 :=
  mul_ne_zero (by decide) (Nettle.integral g x)

theorem B_ne (h : room d) (x : ℤ) : B d x≠0 := by
  rw [equation_B]
  exact Myrtle.Curve.psi_ne h x

end
end A366724.Dogwood
#print axioms A366724.Dogwood.equation_B
#print axioms A366724.Dogwood.integer_point
#print axioms A366724.Dogwood.packages
#print axioms A366724.Dogwood.V_ne
#print axioms A366724.Dogwood.B_ne
end

/- DogwoodCoordinates -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem V_cast (d x : ℤ) : (V d x:ℚ) = 4*rhs (d:ℚ) (x:ℚ) := by
  unfold V rhs Hinge.a Hinge.b;push_cast;rfl

theorem deriv_cast (d x : ℤ) : (deriv d x:ℚ) = 3*(x:ℚ)^2+Hinge.a (d:ℚ) := by
  unfold deriv Hinge.a;push_cast;rfl

theorem times_two (g : 480<d) (n : R≠0) (e : coord R=(x:ℚ)) :
    (V d x:ℚ)*(coord (R+R)-x)=B d x := by
  have t : Yarrow.dup d (coord (R+R)) x := by
    rw [← e]
    obtain ⟨z,w,h,rfl⟩ := real_affine g n
    exact real_twice g h
  rw [B,Int.cast_sub,Int.cast_pow,Int.cast_mul,Int.cast_mul,Int.cast_ofNat,V_cast,deriv_cast]
  unfold Yarrow.dup rhs at t
  unfold rhs
  linear_combination t

theorem times_three (g : 480<d) (h : room d) (n : R≠0) (e : coord R=(x:ℚ)) :
    (B d x:ℚ)^2*(coord ((3:ℤ) • R)-x)=V d x*(K d x:ℚ) := by
  have p := Tamarack.triple_eq g h n e
  rw [K,equation_B]
  have v : V d x=4*F d x 1 := by unfold V rhs F;ring
  have k : deriv d x=L d x 1 := by unfold deriv L;ring
  rw [v,k]
  push_cast
  linear_combination p

theorem third_ne (g : 480<d) (h : room d) (n : R≠0) :
    (3:ℤ) • R ≠ 0 := fun e ↦ n (Myrtle.Curve.no_three g h e)

theorem K_ne (g : 480<d) (h : room d) (n : R≠0) (e : coord R=(x:ℚ)) :
    K d x≠0 := by
  intro s
  have p := times_three g h n e
  rw [s,Int.cast_zero,mul_zero] at p
  have y := (mul_eq_zero.mp p).resolve_left (pow_ne_zero 2 (Int.cast_ne_zero.mpr (B_ne h x)))
  have a := (sub_eq_zero.mp y).trans e.symm
  have v : R+R≠0 := fun q ↦ n (real_no_two g q)
  rcases Clover.same g (third_ne g h n) n a with t|t
  · apply v
    rw [show R+R=(3:ℤ) • R-R by abel,t,sub_self]
  apply v
  apply real_no_two g
  rw [show R+R+(R+R)=(3:ℤ) • R+R by abel,t,neg_add_cancel]

theorem different (g : 480<d) (h : room d) (n : R≠0) (f : (5:ℤ) • R≠0) :
    coord ((3:ℤ) • R)≠coord (R+R) := by
  have v : R+R≠0 := fun q ↦ n (real_no_two g q)
  intro s
  rcases Clover.same g (third_ne g h n) v s with t|t
  · apply n
    rw [show R=(3:ℤ) • R-(R+R) by abel]
    exact sub_eq_zero.mpr t
  apply f
  rw [show (5:ℤ) • R=(3:ℤ) • R+(R+R) by abel,t,neg_add_cancel]

end
end A366724.Dogwood
#print axioms A366724.Dogwood.V_cast
#print axioms A366724.Dogwood.deriv_cast
#print axioms A366724.Dogwood.times_two
#print axioms A366724.Dogwood.times_three
#print axioms A366724.Dogwood.third_ne
#print axioms A366724.Dogwood.K_ne
#print axioms A366724.Dogwood.different
end

/- DogwoodImage -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

theorem times_five (g : 480<d) (h : room d) (n : R≠0) (e : coord R=(x:ℚ))
    (f : (5:ℤ) • R≠0) :
    (E d x:ℚ)^2*(coord ((5:ℤ) • R)-x)=N5 d x := by
  have p := (trace_id g (show R+R≠0 from fun a ↦ n (real_no_two g a)) (third_ne g h n)
    (different g h n f).symm).1
  rw [show R+R+(3:ℤ) • R=(5:ℤ) • R by abel,show R+R-(3:ℤ) • R= -R by abel,coord_neg,e] at p
  have w : (B d x:ℚ)=(deriv d x:ℚ)^2-3*x*(V d x:ℚ) := by rw [B];push_cast;rfl
  have r : (K d x:ℚ)=2*(deriv d x:ℚ)*(B d x:ℚ)+(V d x:ℚ)^2 := by rw [K];push_cast;rfl
  have y := left_coord p
  rw [← V_cast,← deriv_cast] at y
  have v := substitute (times_two g n e) (times_three g h n e) w r
    (Int.cast_ne_zero.mpr (V_ne g x)) (Int.cast_ne_zero.mpr (B_ne h x)) y
  unfold N5 E
  push_cast
  exact v

theorem three_integral (g : 480<d) (h : room d) (n : R≠0) (e : coord R=(x:ℚ))
    (y : coord ((3:ℤ) • R)=(z:ℚ)) :
    N3 d x=B d x^2*(z-x) ∧ B d x≠0 ∧ B d x∣Z d := by
  have a : N3 d x=B d x^2*(z-x) := by
    have p := times_three g h n e
    rw [y] at p
    apply Int.cast_injective (α:=ℚ)
    unfold N3
    push_cast
    exact p.symm
  refine ⟨a,B_ne h _,?_⟩
  obtain ⟨q,v,t⟩ := integer_point g n e
  obtain ⟨b,k,_,j⟩ := packages v
  rw [← b,← j]
  apply three_dvd t (by rw [b];exact B_ne h _)
  rw [v,b,k]
  exact ⟨_,a⟩

theorem five_integral (g : 480<d) (h : room d) (n : R≠0) (e : coord R=(x:ℚ))
    (f : (5:ℤ) • R≠0) (y : coord ((5:ℤ) • R)=(z:ℚ)) :
    N5 d x=E d x^2*(z-x) ∧ E d x≠0 ∧ E d x∣Z d^3 := by
  have a : N5 d x=E d x^2*(z-x) := by
    have p := times_five g h n e f
    rw [y] at p
    apply Int.cast_injective (α:=ℚ)
    push_cast
    exact p.symm
  have h₀ := K_ne g h n e
  have m : E d x≠0 := by
    intro i
    unfold N5 at a
    rw [i,zero_add,zero_pow (by decide),zero_mul] at a
    exact mul_ne_zero (mul_ne_zero (mul_ne_zero (V_ne g x) (B_ne h x)) h₀)
      (pow_ne_zero _ h₀) a
  refine ⟨a,m,?_⟩
  obtain ⟨q,v,t⟩ := integer_point g n e
  obtain ⟨b,k,l,j⟩ := packages v
  rw [← l,← j]
  apply five_dvd t (by rw [b];exact B_ne h _) (by rw [k];exact h₀) (by rw [l];exact m)
  rw [v,b,k,l]
  exact ⟨_,a⟩

end
end A366724.Dogwood
#print axioms A366724.Dogwood.times_five
#print axioms A366724.Dogwood.three_integral
#print axioms A366724.Dogwood.five_integral
end

/- DogwoodNode -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem root (a : ¬ram p d) (e : (V d x:ZMod p)=0) (r : (B d x:ZMod p)=0) :
    Node d (x:ZMod p) := by
  have c := (Clover.nonzero a).1
  unfold B at r
  rw [Int.cast_sub,Int.cast_pow,Int.cast_mul,e,mul_zero,sub_zero] at r
  have t := eq_zero_of_pow_eq_zero r
  rw [V,Int.cast_mul,Int.cast_ofNat,show (4:ZMod p)=2*2 by ring] at e
  have s := (mul_eq_zero.mp e).resolve_left (mul_ne_zero c c)
  unfold rhs at s
  unfold deriv at t
  push_cast at t s
  exact ⟨by linear_combination t,by linear_combination s-(x:ZMod p)*t⟩

theorem vanish (e : (E d x:ZMod p)=0)
    (o : (N5 d x:ZMod p)=0) : (V d x:ZMod p)=0 ∧ (B d x:ZMod p)=0 := by
  unfold N5 at o
  rw [Int.cast_mul,Int.cast_add,e,zero_add,Int.cast_pow] at o
  rw [E,Int.cast_sub,Int.cast_mul,Int.cast_pow,Int.cast_pow,sub_eq_zero] at e
  have a : (K d x:ZMod p)=2*(deriv d x:ZMod p)*(B d x:ZMod p)+(V d x:ZMod p)^2 := by
    rw [K];push_cast;rfl
  by_cases b : (V d x:ZMod p)=0
  · rw [b,zero_pow (by decide),zero_mul] at e
    exact ⟨b,eq_zero_of_pow_eq_zero e.symm⟩
  have v := pow_ne_zero 2 b
  have n : (B d x:ZMod p)≠0 := by
    intro y
    rw [y,zero_pow (by decide),a,y,mul_zero,zero_add] at e
    exact mul_ne_zero v v e
  have t : (K d x:ZMod p)≠0 := by
    intro y
    rw [y,mul_zero] at e
    exact pow_ne_zero 3 n e.symm
  rw [Int.cast_mul,Int.cast_mul] at o
  exact (mul_ne_zero (mul_ne_zero (mul_ne_zero b n) t) (pow_ne_zero 2 t) o).elim

theorem three_node (a : ¬ram p d) (f : N3 d x=B d x^2*(z-x))
    (h : (p:ℤ)∣B d x) : Node d (x:ZMod p) := by
  have b := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr h
  have i := congrArg (Int.cast (R:=ZMod p)) f
  unfold N3 K at i
  rw [Int.cast_mul,Int.cast_add,Int.cast_mul,b,mul_zero,zero_add,Int.cast_pow,
    Int.cast_mul,Int.cast_pow,b,zero_pow (by decide),zero_mul,← pow_succ'] at i
  exact root a (eq_zero_of_pow_eq_zero i) b

theorem five_node (a : ¬ram p d) (f : N5 d x=E d x^2*(z-x))
    (h : (p:ℤ)∣E d x) : Node d (x:ZMod p) := by
  have b := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr h
  have i := congrArg (Int.cast (R:=ZMod p)) f
  rw [Int.cast_mul,Int.cast_pow,b,zero_pow (by decide),zero_mul] at i
  exact (vanish b i).elim (root a)

theorem same_root {u v : ZMod p} (a : ¬ram p d) (b : Node d u) (c : Node d v) : u=v := by
  obtain ⟨f,g,_⟩ := Clover.nonzero a
  have m := mul_left_cancel₀ (neg_ne_zero.mpr g) (b.one.symm.trans c.one)
  have n := mul_left_cancel₀ f (b.two.symm.trans c.two)
  by_cases h : v=0
  · rw [h,zero_pow (by decide)] at m
    exact (eq_zero_of_pow_eq_zero m).trans h.symm
  rw [pow_succ u 2,pow_succ v 2,m] at n
  exact mul_left_cancel₀ (pow_ne_zero 2 h) n

end
end A366724.Dogwood
#print axioms A366724.Dogwood.root
#print axioms A366724.Dogwood.vanish
#print axioms A366724.Dogwood.three_node
#print axioms A366724.Dogwood.five_node
#print axioms A366724.Dogwood.same_root
end

/- DogwoodSeparate -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem together (g : 480<d) (t : coord ((15:ℤ) • R)=tx d)
    (a : ¬ram p d) (c : Node d r) (m : singular r ((3:ℤ) • R))
    (b : singular r ((5:ℤ) • R)) : Seventh d := by
  let T := (15:ℤ) • R
  have e : R∈lane T := ⟨15,1,by decide,by rw [one_zsmul]⟩
  have y := fixed_away c a t
  have r₁ : singular r R := Classical.byContradiction (fun x ↦ c.mul_away g x 3 m)
  have r₃ : singular r (R+R+R) := by rwa [show R+R+R=(3:ℤ) • R by abel]
  have r₅ : singular r (R+R+R+(R+R)) := by rwa [show R+R+R+(R+R)=(5:ℤ) • R by abel]
  have e₂ := (lane T).add_mem e e
  have e₃ := (lane T).add_mem e₂ e
  have r₂ := must_double g c y e r₁
  have r₄ := must_double g c y e₂ r₂
  have r₆ := must_double g c y e₃ r₃
  have f₂₁ : singular r (R+R-R) := by rwa [add_sub_cancel_right]
  have f₃₁ : singular r (R+R+R-R) := by rwa [add_sub_cancel_right]
  have f₃₂ : singular r (R+R+R-(R+R)) := by rwa [add_sub_cancel_left]
  have s₃₁ : singular r (R+R+R+R) := by rwa [add_assoc (R+R)]
  obtain ⟨P,h⟩ := lift g r₁.1
  obtain ⟨I,i⟩ := lift g r₂.1
  obtain ⟨J₀,j⟩ := lift g r₃.1
  by_cases v : (p:ℤ)^2∣2*P.w
  · rcases depth g j i r₃ r₂ r₅ f₃₂ with u|u
    · exact paired g t a e₃ e j h r₃ r₁ r₆ r₂ s₃₁ f₃₁ u v
    exact paired g t a e₂ e i h r₂ r₁ r₄ r₂ r₃ f₂₁ u v
  exact paired g t a e₃ e₂ j i r₃ r₂ r₆ r₄ r₅ f₃₂
    ((depth g j h r₃ r₁ s₃₁ f₃₁).resolve_right v)
    ((depth g i h r₂ r₁ r₃ f₂₁).resolve_right v)


theorem gives (n : R≠0) (a : coord R=(x:ℚ)) : singular (x:ZMod p) R := by
  refine ⟨n,?_⟩
  rw [along,a,Rat.num_intCast,Rat.den_intCast,Nat.cast_one,mul_one]

theorem separate (g : 480<d) (t : coord ((15:ℤ) • R)=tx d)
    (m : ¬Seventh d) (c : Track R)
    (u : coord ((3:ℤ) • R)=(x:ℚ)) (v : coord ((5:ℤ) • R)=(y:ℚ))
    (e : N5 d x=E d x^2*(z-x)) (b : N3 d y=B d y^2*(z-y))
    (f : (p:ℤ)∣E d x) (h : (p:ℤ)∣B d y) : ram p d := by
  by_contra a
  have r := five_node a e f
  have j := three_node a b h
  have l := gives (p:=p) c.five.nz v
  rw [← same_root a r j] at l
  exact m (together g t a r (gives c.three.nz u) l)

end
end A366724.Dogwood
#print axioms A366724.Dogwood.together
#print axioms A366724.Dogwood.gives
#print axioms A366724.Dogwood.separate
end

/- DogwoodWitness -/
section
namespace A366724.Dogwood
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d x y z u v w n j : ℤ} {R S T : (W d).Point} {p : ℕ} {r : ZMod p}

structure Witness (d x y z : ℤ) : Prop where
  fixed : 9*z=261-8*d^2
  three : N3 d y=B d y^2*(z-y)
  five : N5 d x=E d x^2*(z-x)
  pos3 : 0<rhs d y
  pos5 : 0<rhs d x
  nonzero3 : B d y≠0
  nonzero5 : E d x≠0
  dv3 : B d y∣Z d
  dv5 : E d x∣Z d^3
  common : ∀ p : ℕ, p.Prime → (p:ℤ)∣E d x → (p:ℤ)∣B d y → ram p d

theorem pos_rhs (g : 480<d) (n : R≠0) (e : coord R=(x:ℚ)) : 0<rhs d x := by
  obtain ⟨r,v,h⟩ := integer_point g n e
  unfold V at v
  linarith only [v,sq_pos_of_ne_zero h]

theorem witness (g : 480<d) (h : room d) (m : ¬Seventh d) (c : Fifteenth d) :
    ∃ x y z : ℤ, Witness d x y z := by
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
  refine ⟨x,y,z,f,b,i,pos_rhs g s.five.nz v,pos_rhs g s.three.nz u,l,j,r,w,?_⟩
  intro p q
  have : Fact p.Prime := ⟨q⟩
  exact separate g t m s u v i b

def Captures (d M : ℤ) :=
  ∀ p n : ℕ, p.Prime → ram p d → (p:ℤ)^n∣Clover.form d → (p:ℤ)^n∣M

theorem prod_rule {M : ℤ} (g : 480<d) (c : Witness d x y z) (e : Captures d M) :
    E d x * B d y^3 ∣ Z d^3*(64*d^2*M)^3 := by
  by_cases f : Clover.form d=0
  · have : Z d=0 := by rw [show Z d=64*d^2*Clover.form d by unfold Z total Clover.form;ring,f,mul_zero]
    rw [this,zero_pow (by decide),zero_mul]
    exact dvd_zero _
  have v : 0<d := by omega
  have a : 64*d^2≠0 := by positivity
  have j : Z d=64*d^2*Clover.form d := by unfold Z total Clover.form;ring
  apply by_order (mul_ne_zero c.nonzero5 (pow_ne_zero 3 c.nonzero3))
  intro p hp n t
  have l := eval p c.nonzero5
  have r := eval p c.nonzero3
  have w := l.mul (r.pow 3)
  have u := t.unique w
  rw [u,pow_add]
  by_cases b : (p:ℤ)∣E d x
  case neg =>
    have y : (E d x).natAbs.factorization p=0 := (of_unit (a:=0)
      (show E d x=(p:ℤ)^0*E d x by simp) b).unique l |>.symm
    rw [y,pow_zero,one_mul]
    exact dvd_mul_of_dvd_left ((r.pow 3).low.trans (pow_dvd_pow_of_dvd c.dv3 3)) _
  by_cases h : (p:ℤ)∣B d y
  case neg =>
    have y₀ : (B d y).natAbs.factorization p=0 := (of_unit (a:=0)
      (show B d y=(p:ℤ)^0*B d y by simp) h).unique r |>.symm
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
  exact (pow_dvd_pow _ m).trans (times s.low (e p _ hp.out (c.common p hp.out b h) q.low))

end
end A366724.Dogwood
#print axioms A366724.Dogwood.pos_rhs
#print axioms A366724.Dogwood.witness
#print axioms A366724.Dogwood.prod_rule
end
