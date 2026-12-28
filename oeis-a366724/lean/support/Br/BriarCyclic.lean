import BriarTwo
import Mathlib.Tactic.NormNum.Prime

/- BriarHalving -/
section
namespace A366724.Briar
open Elm
noncomputable section
def G {R : Type} [CommRing R] (x v : R) :=
  x^4+252435120*x^2*v^2+8350637699232*x*v^3+15926697133503984*v^4

theorem dup_val {x y : ℚ} (h : dup x y) : 4*cubic y*x=G y 1 := by
  unfold dup slope cubic at h
  unfold G cubic
  linear_combination h

def Double (P Q : Base) :=
  4*F Q.u Q.v*Q.v*P.num=G Q.num Q.v*P.v

theorem clear_dup {P Q : Base} (h : dup P.X Q.X) : Double P Q := by
  have a := dup_val h
  have j : G Q.X 1*(Q.v:ℚ)^4=(G Q.num Q.v:ℤ) := by
    have v : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
    unfold Base.X G
    push_cast
    field_simp
  have t : 4*(F Q.u Q.v:ℤ)*(Q.v:ℚ)*P.X=(G Q.num Q.v:ℤ) := by
    rw [← j,← a,Q.eqn,Int.cast_pow,← Q.eq_X]
    ring
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  rw [Base.X,← mul_div_assoc,div_eq_iff v] at t
  unfold Double
  exact_mod_cast t

end
end A366724.Briar
#print axioms A366724.Briar.clear_dup
end

/- BriarGCD -/
section
/-! Common divisors in duplication on the fourth-ray elliptic curve. -/
namespace A366724.Briar
open Elm


theorem discriminant (u v : ℤ) :
    21378020728582813182087168*v^6=
    (4*der u v-(3*u-v)^2)*der u v^2+
    (4*(3*u-v)^3+27*F u v-18*(3*u-v)*der u v)*F u v := by
  unfold F der
  ring

theorem numerator (u v : ℤ) :
    G u v = u^4+252435120*u^2*v^2+8350637699232*u*v^3+15926697133503984*v^4 := by
  unfold G
  ring

theorem derivative_eq (u v : ℤ) :
    der u v^2=G u v+4*F u v*(2*u-v) := by
  unfold F G der
  ring

theorem peel {p g c : ℕ} (hp : p.Prime) (v : ¬p ∣ c) (f : g^2 ∣ p*c) : g^2 ∣ c := by
  have h : p.Coprime g := hp.coprime_iff_not_dvd.mpr (by
    intro a
    have y := (pow_dvd_pow_of_dvd a 2).trans f
    rw [pow_two] at y
    exact v (Nat.dvd_of_mul_dvd_mul_left hp.pos y))
  exact (h.symm.pow_left 2).dvd_of_dvd_mul_left f

set_option maxHeartbeats 6500000 in
theorem small_disc {g : ℕ} (u : g^2 ∣ 85512082914331252728348672) : g ∣ 384 := by
  have e1 := peel (by norm_num : Nat.Prime 149) (c:=573906596740478206230528) (by decide) u
  have e2 := peel (by norm_num : Nat.Prime 224443) (c:=2557026045545988096) (by decide) e1
  have e3 := peel (by norm_num : Nat.Prime 320861) (c:=7969264091136) (by decide) e2
  have e4 := peel (by norm_num : Nat.Prime 54045031) (c:=147456) (by decide) e3
  exact (Nat.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp (show g^2 ∣ 384^2 from e4)

theorem gcd_cover {l a b : ℤ} (e : l ∣ a^2) (s : l ∣ b^2) :
    l ∣ (Int.gcd a b:ℤ)^2 := by
  have u : l ∣ a*b := (Int.pow_dvd_pow_iff (by decide : 2 ≠ 0)).mp
    (by rw [mul_pow,pow_two l];exact mul_dvd_mul e s)
  let r := Int.gcdA a b
  let t := Int.gcdB a b
  rw [Int.gcd_eq_gcd_ab,show (a*r+b*t)^2=a^2*r^2+a*b*(2*r*t)+b^2*t^2 by ring]
  exact dvd_add (dvd_add (dvd_mul_of_dvd_left e _) (dvd_mul_of_dvd_left u _)) (dvd_mul_of_dvd_left s _)

end A366724.Briar
#print axioms A366724.Briar.small_disc
#print axioms A366724.Briar.gcd_cover
end

/- BriarDouble -/
section
namespace A366724.Briar
open Elm

variable (P Q : Base)

theorem Base.cop_num : IsCoprime P.num P.v := by
  exact P.cop

theorem Base.cop_G : IsCoprime (G P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left (z:= -252435120*P.u^2*P.v-8350637699232*P.u*P.v^2-15926697133503984*P.v^3)
  convert P.cop.pow_left (m:=4) using 1
  unfold G
  ring

theorem Base.height : 14143*P.v < P.num := by
  have k : 0 < (P.num-14143*P.v)*(P.num^2+14142*P.num*P.v+73792746*P.v^2) := by
    rw [show (P.num-14143*P.v)*(P.num^2+14142*P.num*P.v+73792746*P.v^2)=
      F P.u P.v+178905726*P.v^3 by unfold num F;ring,P.eqn]
    have u := P.vp
    positivity
  have a : 0 ≤ P.num^2+14142*P.num*P.v+73792746*P.v^2 := by
    linarith only [sq_nonneg (2*P.num+14142*P.v),sq_nonneg P.v]
  exact sub_pos.mp (pos_of_mul_pos_left k a)

theorem Base.npos : 0 < P.num := by have := P.vp;have := P.height;omega

def overlap := Int.gcd (2*P.w) (der P.u P.v)

theorem common_bound : overlap P ∣ 384 := by
  let g : ℤ := overlap P
  have v : g^2 ∣ 4*F P.u P.v := by
    rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring]
    exact pow_dvd_pow_of_dvd (Int.gcd_dvd_left _ _) 2
  have u : g^2 ∣ der P.u P.v^2 := pow_dvd_pow_of_dvd (Int.gcd_dvd_right _ _) 2
  have a : g^2 ∣ G P.u P.v := by
    rw [derivative_eq] at u
    exact (dvd_add_left (dvd_mul_of_dvd_left v _)).mp u
  have k : g^2 ∣ 85512082914331252728348672*P.v^6 := by
    obtain ⟨r,hr⟩ := v
    obtain ⟨s,hs⟩ := u
    refine ⟨4*(4*der P.u P.v-(3*P.u-P.v)^2)*s+
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*r,?_⟩
    linear_combination 4*discriminant P.u P.v + 4*(4*der P.u P.v-(3*P.u-P.v)^2)*hs+
      (4*(3*P.u-P.v)^3+27*F P.u P.v-18*(3*P.u-P.v)*der P.u P.v)*hr
  have b := (P.cop_G.of_isCoprime_of_dvd_left a).pow_right.dvd_of_dvd_mul_right k
  apply small_disc
  unfold g at b
  exact_mod_cast b

theorem common_factor {l : ℤ} (v : l ∣ 4*F P.u P.v*P.v) (u : l ∣ G P.u P.v) : l ∣ 147456 := by
  have a := (P.cop_G.of_isCoprime_of_dvd_left u).dvd_of_dvd_mul_right v
  have y : l ∣ der P.u P.v^2 := by rw [derivative_eq];exact dvd_add u (dvd_mul_of_dvd_left a _)
  rw [P.eqn,show 4*P.w^2=(2*P.w)^2 by ring] at a
  have d : ((overlap P:ℤ)) ∣ 384 := by exact_mod_cast common_bound P
  exact (gcd_cover a y).trans (pow_dvd_pow_of_dvd d 2)

variable {P Q}
theorem extract_dup (h : Double P Q) : ∃ k : ℤ, 0 < k ∧ k ≤ 147456 ∧ G Q.u Q.v=k*P.num := by
  unfold Double at h
  let d := 4*F Q.u Q.v*Q.v
  have hp := P.vp
  have wp := Q.wp
  have vp := Q.vp
  have b : P.v ∣ d := P.cop_num.symm.dvd_of_dvd_mul_right ⟨_,h.trans (mul_comm _ _)⟩
  obtain ⟨k,x⟩ := b
  have y : G Q.u Q.v=k*P.num := by
    apply mul_left_cancel₀ hp.ne'
    rw [← mul_assoc,← x,mul_comm P.v (G _ _)]
    exact h.symm
  have p : 0 < d := by unfold d;rw [Q.eqn];positivity
  have kp : 0 < k := pos_of_mul_pos_right (x ▸ p : 0 < P.v*k) hp.le
  have l := common_factor Q (l:=k) (show k ∣ d by rw [x];exact dvd_mul_left _ _)
    (by rw [y];exact dvd_mul_right _ _)
  have t : k ≤ 147456 := Int.le_of_dvd (by decide) l
  exact ⟨k,kp,t,y⟩

theorem shrinks (h : Double P Q) : Q.num^4 ≤ 147456*P.num := by
  obtain ⟨k,_,t,y⟩ := extract_dup h
  apply le_trans _ (mul_le_mul_of_nonneg_right t P.npos.le)
  rw [← y,numerator]
  have u := Q.npos
  have vp := Q.vp
  change Q.num^4 ≤ Q.num^4+252435120*Q.num^2*Q.v^2+8350637699232*Q.num*Q.v^3+15926697133503984*Q.v^4
  exact ((le_add_of_nonneg_right (by positivity)).trans
    (le_add_of_nonneg_right (by positivity))).trans (le_add_of_nonneg_right (by positivity))

theorem rises (h : Double P Q) : P.num ≤ 8*Q.num^4 := by
  obtain ⟨k,l,_,y⟩ := extract_dup h
  apply le_trans (le_mul_of_one_le_left P.npos.le (show 1 ≤ k by omega))
  rw [← y,numerator]
  change _ ≤ 8*Q.u^4
  have v := Q.vp
  obtain ⟨i,t,w⟩ := exists_nonneg_add_of_le Q.height.le
  unfold Base.num at w
  rw [← w]
  apply sub_nonneg.mp
  ring_nf
  positivity
end A366724.Briar
#print axioms A366724.Briar.shrinks

#print axioms A366724.Briar.rises
end

/- BriarProduct -/
section
namespace A366724.Briar
namespace Chord

theorem integral {a b c d E H S : ℤ} (f : IsCoprime a b) (g : IsCoprime c d)
    (bp : 0 < b) (dp : 0 < d)
    (x : E*a*c=b*d*H) (y : E*(a*d+b*c)=S*b*d) : a*c ∣ H := by
  have t : E*a^2=b*(S*a-H*b) := by
    apply mul_left_cancel₀ dp.ne'
    linear_combination a*y-b*x
  have p : b ∣ E := f.symm.pow_right.dvd_of_dvd_mul_right ⟨_,t⟩
  obtain ⟨k,rfl⟩ := p
  have u : k*a*c=d*H := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination x
  have v : k*(a*d+b*c)=S*d := by
    apply mul_left_cancel₀ bp.ne'
    linear_combination y
  have r : d ∣ k*a := g.symm.dvd_of_dvd_mul_right ⟨_,u⟩
  have s : d ∣ k*b := g.symm.dvd_of_dvd_mul_right ⟨S-k*a,by linear_combination v⟩
  have e : d ∣ k := by
    obtain ⟨l,m,w⟩ := f
    rw [← mul_one k,← w,mul_add,mul_left_comm k l,mul_left_comm k m]
    exact dvd_add (dvd_mul_of_dvd_right r _) (dvd_mul_of_dvd_right s _)
  obtain ⟨l,rfl⟩ := e
  refine ⟨l,?_⟩
  apply mul_left_cancel₀ dp.ne'
  linear_combination -u

def top (P Q : Base) :=
  (P.num*Q.num+126217560*P.v*Q.v)^2+4*1043829712404*P.v*Q.v*(P.num*Q.v+Q.num*P.v-P.v*Q.v)

def mid (P Q : Base) :=
  2*((P.num*Q.v+Q.num*P.v)*(P.num*Q.num-126217560*P.v*Q.v)-2*P.num*Q.num*P.v*Q.v-
     2*1043829712404*P.v^2*Q.v^2)

def bot (P Q : Base) := (P.num*Q.v-Q.num*P.v)^2

theorem small (P Q : Base) : 0 < top P Q ∧ top P Q ≤ (3*P.num*Q.num)^2 := by
  have x := P.vp
  have z := Q.vp
  have b := P.npos
  have c := Q.npos
  constructor
  · have p : 0 < P.num*Q.v+Q.num*P.v-P.v*Q.v := by
      linarith only [mul_lt_mul_of_pos_right P.height z,mul_lt_mul_of_pos_right Q.height x,mul_pos x z]
    unfold top
    positivity
  apply sub_nonneg.mp
  obtain ⟨i,s,t⟩ := exists_nonneg_add_of_le P.height.le
  obtain ⟨j,u,v⟩ := exists_nonneg_add_of_le Q.height.le
  unfold top
  rw [← t,← v]
  ring_nf
  positivity

theorem choose {P Q U V : Base}
    (f : bot P Q*U.num*V.num=U.v*V.v*top P Q)
    (g : bot P Q*(U.num*V.v+U.v*V.num)=mid P Q*U.v*V.v) :
    U.num*V.num ≤ (3*P.num*Q.num)^2 := by
  obtain ⟨w,u⟩ := small P Q
  have r := (Int.le_of_dvd w (integral U.cop_num V.cop_num U.vp V.vp f g)).trans u
  exact r

end Chord
end A366724.Briar
#print axioms A366724.Briar.Chord.choose
end

/- BriarPair -/
section
namespace A366724.Briar.Chord
noncomputable section

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z+1

def pair (x z : ℚ) := (x*z+126217560)^2+4*1043829712404*(x+z-1)
def trace (x z : ℚ) := (x+z)*(x*z-126217560)-2*x*z-2*1043829712404
variable {x y z t : ℚ}

theorem expand (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    (x-z)^2*step x y z t=trace x z-2*y*t := by
  have n := sub_ne_zero.mpr h
  unfold step trace
  unfold cubic at p q
  field_simp
  linear_combination p+q

theorem double_sign (p : y^2=cubic x) (q : t^2=cubic z) (h : x ≠ z) :
    (x-z)^2*step x y z t*step x y z (-t)=pair x z ∧
    (x-z)^2*(step x y z t+step x y z (-t))=2*trace x z := by
  have v := expand p q h
  have w := expand p (show (-t)^2=cubic z by rwa [neg_sq]) h
  constructor
  · apply mul_left_cancel₀ (pow_ne_zero 2 (sub_ne_zero.mpr h))
    rw [v,mul_left_comm,w]
    rw [show (trace x z-2*y*t)*(trace x z-2*y*(-t))=trace x z^2-4*y^2*t^2 by ring,p,q]
    unfold trace pair cubic
    ring
  rw [mul_add,v,w]
  ring

theorem clear (P Q : Base) :
    (P.X-Q.X)^2*(P.v:ℚ)^2*Q.v^2=(bot P Q:ℤ) ∧
    pair P.X Q.X*(P.v:ℚ)^2*Q.v^2=(top P Q:ℤ) ∧
    2*trace P.X Q.X*(P.v:ℚ)^2*Q.v^2=(mid P Q:ℤ) := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have q : (Q.v:ℚ) ≠ 0 := by exact_mod_cast Q.vp.ne'
  unfold bot top mid pair trace Base.X
  push_cast
  refine ⟨?_,?_,?_⟩ <;> field_simp <;> ring

theorem bound {P Q U V : Base} (p : y^2=cubic P.X) (q : t^2=cubic Q.X) (h : P.X ≠ Q.X)
    (a : U.X=step P.X y Q.X t) (b : V.X=step P.X y Q.X (-t)) :
    U.num*V.num ≤ (3*P.num*Q.num)^2 := by
  obtain ⟨r,s⟩ := double_sign p q h
  rw [← a,← b] at r s
  obtain ⟨u,v,w⟩ := clear P Q
  have e : (bot P Q:ℚ)*U.X*V.X=top P Q := by
    rw [← u,← v]
    linear_combination (P.v:ℚ)^2*Q.v^2*r
  have f : (bot P Q:ℚ)*(U.X+V.X)=mid P Q := by
    rw [← u,← w]
    linear_combination (P.v:ℚ)^2*Q.v^2*s
  have l : U.X*U.v=U.num := div_mul_cancel₀ _ (by exact_mod_cast U.vp.ne')
  have m : V.X*V.v=V.num := div_mul_cancel₀ _ (by exact_mod_cast V.vp.ne')
  apply choose
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    rw [← l,← m,← e]
    ring
  apply (Int.cast_injective (α:=ℚ))
  push_cast
  rw [← l,← m,← f]
  ring

end
end A366724.Briar.Chord
#print axioms A366724.Briar.Chord.bound
end

/- BriarMeasure -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

open Classical

def ht (R : W.Point) := if R=0 then (1:ℤ) else (coord R).num

theorem hzero : ht 0=1 := by simp [ht]

theorem hneg (R : W.Point) : ht (-R)=ht R := by simp [ht,coord_neg]

theorem base_of (h : R ≠ 0) : ∃ P : Base, P.X=coord R := by
  obtain ⟨x,y,f,rfl⟩ := affine h
  obtain ⟨P,t,_,_⟩ := model f
  exact ⟨P,t⟩

theorem num_eq (e : P.X=coord R) : ht R=P.num := by
  have w : 0 < P.X :=
    div_pos (by exact_mod_cast P.npos) (by exact_mod_cast P.vp)
  have t : R ≠ 0 := by
    rintro rfl
    exact w.ne' e
  rw [ht,if_neg t,← e,Base.X]
  exact Rat.num_div_eq_of_coprime P.vp (by
    change P.num.natAbs.gcd P.v.natAbs=1
    rw [← Int.gcd_eq_natAbs]
    exact Int.isCoprime_iff_gcd_eq_one.mp P.cop_num)

theorem least (v : R≠0) : 14143 ≤ ht R := by
  obtain ⟨P,t⟩ := base_of v
  rw [num_eq t]
  have a := P.height
  have b := P.vp
  omega

theorem hpos (R : W.Point) : 0 < ht R := by
  by_cases p : R=0
  · rw [p,hzero];decide
  have := least p
  omega

theorem doubles (R : W.Point) :
    (ht R)^4 ≤ 147456*ht (R+R) ∧ ht (R+R) ≤ 8*(ht R)^4 := by
  by_cases p : R=0
  · rw [p,add_zero,hzero];decide
  obtain ⟨x,y,h,rfl⟩ := affine p
  obtain ⟨Q,rfl,_,_⟩ := model h
  obtain ⟨P,v⟩ := base_of (R:=pt h+pt h) (fun e ↦ p (no_two e))
  have f := twice h
  rw [← v] at f
  have g := clear_dup (P:=P) (Q:=Q) f
  rw [num_eq v,num_eq (P:=Q) (R:=pt h) rfl]
  exact ⟨shrinks g,rises g⟩

theorem unequal (p : R ≠ 0) (q : S ≠ 0) (e : coord R ≠ coord S) :
    ht (R+S)*ht (R-S) ≤ (3*ht R*ht S)^2 := by
  obtain ⟨x,y,f,rfl⟩ := affine p
  obtain ⟨z,t,g,rfl⟩ := affine q
  obtain ⟨P,rfl,_,_⟩ := model f
  obtain ⟨Q,rfl,_,_⟩ := model g
  change P.X ≠ Q.X at e
  obtain ⟨U,u⟩ := base_of (different_X f g e)
  have n : (-t)^2=cubic Q.X := by rw [neg_sq];exact g
  rw [sub_eq_add_neg,negate]
  obtain ⟨V,v⟩ := base_of (different_X f n e)
  rw [num_eq u,num_eq v,num_eq (P:=P) (R:=pt f) rfl,num_eq (P:=Q) (R:=pt g) rfl]
  exact Chord.bound f g e (u.trans (addition f g e)) (v.trans (addition f n e))

theorem both (R S : W.Point) : ht (R+S)*ht (R-S) ≤ (3*ht R*ht S)^2 := by
  by_cases p : R=0
  · rw [p,hzero,zero_add,zero_sub,hneg]
    nlinarith only [sq_nonneg (ht S)]
  by_cases q : S=0
  · rw [q,hzero,add_zero,sub_zero]
    nlinarith only [sq_nonneg (ht R)]
  by_cases v : coord R=coord S
  · rcases same v with r|r
    · rw [r,sub_self,hzero,mul_one]
      linarith only [(doubles S).2,show 0 ≤ (ht S)^4 by positivity]
    rw [r,neg_add_cancel,hzero,one_mul,hneg,show -S-S= -(S+S) by abel,hneg]
    linarith only [(doubles S).2,show 0 ≤ (ht S)^4 by positivity]
  exact unequal p q v

theorem growth (R S : W.Point) :
    (ht R)^2*(ht S)^2 ≤ 442368*(ht (R+S)*ht (R-S)) := by
  have g := both (R+S) (R-S)
  rw [show R+S+(R-S)=R+R by abel,show R+S-(R-S)=S+S by abel] at g
  have a := hpos (R+R)
  have b := hpos (S+S)
  have c := hpos (R+S)
  have d := hpos (R-S)
  have l := mul_le_mul (doubles R).1 (doubles S).1 (by positivity) (by positivity)
  apply le_of_pow_le_pow_left₀ (by decide : 2≠0) (by positivity)
  linarith only [g,l]

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.num_eq
#print axioms A366724.Briar.MW.least
#print axioms A366724.Briar.MW.hpos
#print axioms A366724.Briar.MW.doubles
#print axioms A366724.Briar.MW.both
#print axioms A366724.Briar.MW.growth
end

/- BriarStep -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem aval : ht A=188174522099591088810 := by
  have a : A ≠ 0 := Point.some_ne_zero _
  rw [ht,if_neg a]
  change ax.num=_
  unfold ax
  decide +kernel

theorem at_point : A≠0 := Point.some_ne_zero _

theorem five : ∀ i j : Fin 5, G (i.val:ZMod 5) (j.val:ZMod 5)=0 →
    (i.val:ZMod 5)=0 ∧ (j.val:ZMod 5)=0 := by decide +kernel

theorem indivisible : ¬ EvenPt A := by
  rintro ⟨T,h⟩
  have n : T ≠ 0 := by intro e;apply at_point;rw [h,e,add_zero]
  obtain ⟨x,y,f,rfl⟩ := affine n
  obtain ⟨Q,rfl,_,_⟩ := model f
  obtain ⟨P,a⟩ := base_of at_point
  have b := twice f
  rw [← h,← a] at b
  obtain ⟨k,_,_,e⟩ := extract_dup (P:=P) (Q:=Q) (clear_dup b)
  have q := (num_eq a).symm.trans aval
  rw [q] at e
  have d : ((G Q.u Q.v:ℤ):ZMod 5)=0 := by
    rw [e,Int.cast_mul]
    have j : ((188174522099591088810:ℤ):ZMod 5)=0 := by decide +kernel
    rw [j,mul_zero]
  have a := five ⟨_,(Q.u:ZMod 5).val_lt⟩ ⟨_,(Q.v:ZMod 5).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at a
  unfold G at d
  push_cast at d
  let _ : Fact (Nat.Prime 5) := ⟨by decide⟩
  exact Q.nonvanish (p:=5) (a d).2 (a d).1

variable {N : ℤ}

theorem cheap (ef : Exhausted) (R : W.Point) :
    ∃ S : W.Point, ∃ j : ℤ, ht S^4 ≤ (147456*3*ht A)*ht R ∧ R=S+S+j • A := by
  have v := hpos R
  have u := hpos A
  have a := aval
  rcases cosets ef R with ⟨S,h⟩|⟨⟨S,h⟩,T,w⟩
  · refine ⟨S,0,?_,by simpa using h⟩
    have g := (doubles S).1
    rw [← h] at g
    rw [a]
    linarith only [v,g]
  have t : ht (R+A) ≤ 3*ht R*ht A ∨ ht (R-A) ≤ 3*ht R*ht A := by
    by_contra! p
    have q := both R A
    rw [sq] at q
    exact (mul_lt_mul p.1 p.2.le (by positivity) (hpos _).le).not_ge q
  rcases t with t|t
  · refine ⟨S,-1,?_,by rw [← h];simp⟩
    rw [h] at t
    linarith only [(doubles S).1,t]
  refine ⟨T,1,?_,by rw [← w];simp⟩
  rw [w] at t
  linarith only [(doubles T).1,t]

theorem less (l : 147456*3*ht A ≤ N) (h : ht R ≤ N)
    (b : ht S^4 ≤ (147456*3*ht A)*ht R) : ht S ≤ N := by
  have p := hpos A
  have r := hpos R
  have n : 1 ≤ N := by omega
  have f : ht S^4 ≤ N^2 := b.trans (by rw [sq];exact mul_le_mul l h r.le (by omega))
  have d : N^2 ≤ N^4 := pow_le_pow_right₀ n (by decide)
  by_contra! e
  exact (pow_lt_pow_left₀ e (by omega) (by decide : 4 ≠ 0)).not_ge (f.trans d)

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.aval
#print axioms A366724.Briar.MW.indivisible
#print axioms A366724.Briar.MW.cheap
#print axioms A366724.Briar.MW.less
end

/- BriarDivide -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def parcel (a : ℤ × ℤ) : ℚ := (a.1:ℚ)/a.2

theorem finite_positions (N : ℤ) : {x | ∃ T, ht T ≤ N ∧ coord T=x}.Finite := by
  have l := ((Set.finite_Icc (1:ℤ) N).prod
    (Set.finite_Icc (1:ℤ) N)).image parcel
  apply (l.insert (0:ℚ)).subset
  rintro x ⟨T,h,rfl⟩
  by_cases v : T=0
  · exact .inl (by rw [v];rfl)
  right
  obtain ⟨P,e⟩ := base_of v
  rw [num_eq e] at h
  have b := P.height
  have p := P.vp
  exact ⟨(P.num,P.v),⟨⟨by dsimp;omega,h⟩,⟨p,by dsimp;omega⟩⟩,e⟩

theorem powers {N : ℤ} (ef : Exhausted) (k : 147456*3*ht A ≤ N) (h : ht R ≤ N) (n : ℕ) :
    ∃ T : W.Point, ht T ≤ N ∧ ∃ j : ℤ, R=(2:ℤ)^n • T+j • A := by
  induction n with
  | zero => exact ⟨R,h,0,by simp⟩
  | succ n ih =>
    obtain ⟨U,w,j,r⟩ := ih
    obtain ⟨T,v,b,p⟩ := cheap ef U
    refine ⟨T,less k w b,2^n*v+j,?_⟩
    rw [r,p,pow_succ,mul_zsmul,add_zsmul,mul_zsmul,zsmul_add,zsmul_add,two_zsmul,zsmul_add]
    abel

theorem repeat_point (ef : Exhausted) (R : W.Point) :
    ∃ i j : ℕ, i < j ∧ ∃ U V : W.Point, coord U=coord V ∧ ∃ a b : ℤ,
      R=(2:ℤ)^i • U+a • A ∧ R=(2:ℤ)^j • V+b • A := by
  let N := max (147456*3*ht A) (ht R)
  have k : 147456*3*ht A ≤ N := le_max_left _ _
  have h : ht R ≤ N := le_max_right _ _
  choose T g y f using powers ef k h
  have own (n : ℕ) : coord (T n) ∈ {x | ∃ D, ht D ≤ N ∧ coord D=x} := ⟨T n,g n,rfl⟩
  obtain ⟨i,j,l,m⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem
    (f:=fun n : ℕ ↦ coord (T n)) own (finite_positions N)
  exact ⟨i,j,l,T i,T j,m,y i,y j,f i,f j⟩

theorem dependence (ef : Exhausted) (R : W.Point) :
    ∃ m n : ℤ, 0 < m ∧ m • R=n • A := by
  obtain ⟨i,j,l,U,V,e,a,b,u,v⟩ := repeat_point ef R
  have t : (2:ℤ)^i < 2^j := pow_lt_pow_right₀ (by decide) l
  rcases same e with w|w
  · refine ⟨2^j-2^i,2^j*a-2^i*b,by omega,?_⟩
    rw [sub_zsmul,sub_zsmul]
    conv => lhs;lhs;rw [u]
    conv => lhs;rhs;rw [v]
    rw [w,zsmul_add,zsmul_add,← mul_zsmul,← mul_zsmul,← mul_zsmul,← mul_zsmul,
      mul_comm ((2:ℤ)^j) ((2:ℤ)^i)]
    abel
  refine ⟨2^j+2^i,2^j*a+2^i*b,by positivity,?_⟩
  rw [add_zsmul,add_zsmul]
  conv => lhs;lhs;rw [u]
  conv => lhs;rhs;rw [v]
  rw [w,zsmul_add,zsmul_add,← mul_zsmul,← mul_zsmul,← mul_zsmul,← mul_zsmul,
    mul_comm ((2:ℤ)^j) ((2:ℤ)^i),zsmul_neg]
  abel

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.finite_positions
#print axioms A366724.Briar.MW.powers
#print axioms A366724.Briar.MW.repeat_point
#print axioms A366724.Briar.MW.dependence
end

/- BriarEight -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def lift8 (R : W.Point) := R+R+(R+R)+(R+R+(R+R))

theorem lift_eq (R : W.Point) : lift8 R=(8:ℤ) • R := by unfold lift8;abel

theorem lift_high (n : R≠0) : 2^502 ≤ ht (lift8 R) := by
  have a : 2^37 ≤ ht (R+R) := by
    apply le_of_mul_le_mul_left _ (by decide : (0:ℤ)<147456)
    exact le_trans (by decide +kernel : (147456:ℤ)*2^37 ≤ 14143^4)
      ((pow_le_pow_left₀ (by decide) (least n) 4).trans (doubles _).1)
  have b : 2^130 ≤ ht (R+R+(R+R)) := by
    apply le_of_mul_le_mul_left _ (by decide : (0:ℤ)<147456)
    exact le_trans (by decide +kernel : (147456:ℤ)*2^130 ≤ (2^37)^4)
      ((pow_le_pow_left₀ (by decide) a 4).trans (doubles _).1)
  apply le_of_mul_le_mul_left _ (by decide : (0:ℤ)<147456)
  exact le_trans (by decide +kernel : (147456:ℤ)*2^502 ≤ (2^130)^4)
    ((pow_le_pow_left₀ (by decide) b 4).trans (doubles _).1)

set_option exponentiation.threshold 5000 in
theorem lift_A : ht (lift8 A) ≤ 2^4415 := by
  let b := A+A
  let c := b+b
  have l : ht b ≤ 2^275 := (doubles A).2.trans (by rw [aval];decide +kernel)
  have u : ht c ≤ 2^1103 := (doubles b).2.trans
    ((mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hpos _).le l 4)
      (by decide : (0:ℤ) ≤ 8)).trans (by decide +kernel))
  exact (doubles c).2.trans
    ((mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hpos _).le u 4)
      (by decide : (0:ℤ) ≤ 8)).trans (by decide +kernel))

def rate : ℤ := 2^492

theorem increases (h : 2^502 ≤ ht S) (R : W.Point) :
    (ht R)^2*rate^2 ≤ ht (R+S)*ht (R-S) := by
  have m : 442368*rate^2 ≤ (ht S)^2 :=
    (by unfold rate;decide +kernel : (442368:ℤ)*rate^2 ≤ (2^502)^2).trans
    (pow_le_pow_left₀ (by decide) h 2)
  apply le_of_mul_le_mul_left _ (by decide : (0:ℤ)<442368)
  rw [mul_left_comm 442368]
  exact (mul_le_mul_of_nonneg_left m (sq_nonneg (ht R))).trans (growth R S)

set_option exponentiation.threshold 520 in
theorem successive (h : 2^502 ≤ ht S) (n : ℕ) :
    ht (n • S)*rate^(2*n+1) ≤ ht ((n+1) • S) := by
  induction n with
  | zero =>
    simp only [zero_nsmul,hzero,one_mul,mul_zero,zero_add,pow_one,one_nsmul]
    exact le_trans (by unfold rate;decide +kernel : rate ≤ 2^502) h
  | succ n ih =>
    have l := increases h ((n+1) • S)
    rw [show (n+1) • S-S=n • S by rw [succ_nsmul,add_sub_cancel_right],
      ← succ_nsmul] at l
    apply le_of_mul_le_mul_right _ (hpos (n • S))
    calc
      _ = (ht (n • S)*rate^(2*n+1))*(ht ((n+1) • S)*rate^2) := by
        rw [show 2*(n+1)+1=(2*n+1)+2 by omega,pow_add]
        ring
      _ ≤ ht ((n+1) • S)*(ht ((n+1) • S)*rate^2) :=
        mul_le_mul_of_nonneg_right ih (mul_nonneg (hpos _).le (sq_nonneg rate))
      _ = _ := by rw [← mul_assoc,← sq]
      _ ≤ _ := l

theorem acceleration (h : 2^502 ≤ ht S) (n : ℕ) : rate^(n^2) ≤ ht (n • S) := by
  induction n with
  | zero => simp [hzero]
  | succ n ih =>
    rw [show (n+1)^2=n^2+(2*n+1) by ring,pow_add]
    exact (mul_le_mul_of_nonneg_right ih (pow_nonneg
      (by unfold rate;positivity : 0 ≤ rate) _)).trans (successive h n)

theorem strong (h : R≠0) (n : ℕ) : (2:ℤ)^(492*n^2) ≤ ht (lift8 (n • R)) := by
  rw [lift_eq,← natCast_zsmul,← mul_zsmul,mul_comm (8:ℤ),mul_zsmul,natCast_zsmul,← lift_eq,pow_mul]
  exact acceleration (lift_high h) n

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.lift_eq
#print axioms A366724.Briar.MW.lift_high
#print axioms A366724.Briar.MW.lift_A
#print axioms A366724.Briar.MW.increases
#print axioms A366724.Briar.MW.successive
#print axioms A366724.Briar.MW.acceleration
#print axioms A366724.Briar.MW.strong
end

/- BriarGeneration -/
section
namespace A366724.Briar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

theorem cancel_nat {n : ℕ} (p : 0<n) (h : n • R=n • S) : R=S := by
  by_contra g
  have u := strong (sub_ne_zero.mpr g) n
  rw [← natCast_zsmul,zsmul_sub,natCast_zsmul,natCast_zsmul,h,sub_self,lift_eq,zsmul_zero,hzero] at u
  exact (one_lt_pow₀ (by decide : (1:ℤ)<2)
    (by positivity : 492*n^2 ≠ 0)).not_ge u

set_option exponentiation.threshold 5000 in
theorem primitive {n : ℕ} (h : n • R=A) : n=1 := by
  have v : R ≠ 0 := by rintro rfl;exact at_point (by rw [← h];simp)
  have e := strong v n
  rw [h] at e
  have w := (pow_le_pow_iff_right₀ (by decide : (1:ℤ)<2)).mp (e.trans lift_A)
  have l : n<3 := by
    by_contra! a
    have b := Nat.pow_le_pow_left a 2
    omega
  have p : 0 < n := by
    by_contra! f
    rw [show n=0 by omega,zero_nsmul] at h
    exact at_point h.symm
  rcases (by omega : n=1 ∨ n=2) with c|c
  · exact c
  rw [c,two_nsmul] at h
  exact (indivisible ⟨R,h.symm⟩).elim

theorem make_gen {m n : ℤ} (t : 0 < m) (e : m • R=n • A) (c : IsCoprime m n) :
    R=n • A := by
  obtain ⟨a,b,p⟩ := c
  have f : m • (a • A+b • R)=A := by
    rw [zsmul_add,← mul_zsmul,← mul_zsmul,mul_comm m b,mul_zsmul R b m,e,
      ← mul_zsmul,mul_comm m a,← add_zsmul,p,one_zsmul]
  have z : m.toNat • (a • A+b • R)=A := by rw [← natCast_zsmul,Int.toNat_of_nonneg t.le,f]
  have l := primitive z
  rw [show m=1 by omega,one_zsmul] at e
  exact e

theorem generates (ef : Exhausted) (R : W.Point) : ∃ n : ℤ, R=n • A := by
  obtain ⟨m,n,p,v⟩ := dependence ef R
  let d := Int.gcd m n
  have h : 0 < d := Int.gcd_pos_of_ne_zero_left n p.ne'
  have g : (0:ℤ)<d := by omega
  obtain ⟨i,f⟩ := Int.gcd_dvd_left m n
  obtain ⟨j,k⟩ := Int.gcd_dvd_right m n
  change m=↑d*i at f
  change n=↑d*j at k
  have q : 0 < i := pos_of_mul_pos_right (f ▸ p : 0 < (d:ℤ)*i) g.le
  have a : IsCoprime i j := by
    refine ⟨Int.gcdA m n,Int.gcdB m n,?_⟩
    apply mul_left_cancel₀ g.ne'
    have b : (d:ℤ)=m*Int.gcdA m n+n*Int.gcdB m n := Int.gcd_eq_gcd_ab _ _
    linear_combination -b-(Int.gcdA m n)*f-(Int.gcdB m n)*k
  rw [f,k,mul_zsmul,mul_zsmul,natCast_zsmul,natCast_zsmul] at v
  exact ⟨j,make_gen q (cancel_nat h v) a⟩

theorem unique {a b : ℤ} (h : a • A=b • A) : a=b := by
  have j : ∀ k : ℤ, 0 < k → k • A=0 → False := by
    intro k l t
    have e : k.toNat • A=k.toNat • (0:W.Point) := by
      rw [← natCast_zsmul,Int.toNat_of_nonneg l.le,t,nsmul_zero]
    exact at_point (cancel_nat (by omega) e)
  rcases lt_trichotomy a b with u|u|u
  · exact (j (b-a) (by omega) (by rw [sub_zsmul,h];abel)).elim
  · exact u
  exact (j (a-b) (by omega) (by rw [sub_zsmul,h];abel)).elim

end
end A366724.Briar.MW
#print axioms A366724.Briar.MW.cancel_nat
#print axioms A366724.Briar.MW.primitive
#print axioms A366724.Briar.MW.make_gen
#print axioms A366724.Briar.MW.generates
#print axioms A366724.Briar.MW.unique
end
