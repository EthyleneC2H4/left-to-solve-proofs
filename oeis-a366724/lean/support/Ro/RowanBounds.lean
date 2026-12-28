import RowanFactors

/- RowanMass -/
section
namespace A366724.Rowan
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {a b d : Elm ℤ} {x y z t : ℚ}

def Base.mass (P : Base) := P.u+9000*P.v

theorem Base.as_point (P : Base) : ∃ y : ℚ, y^2=cubic P.X := by
  obtain ⟨j,h⟩ := P.square
  have v : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  have t : (P.v:ℚ)=(j:ℚ)^2 := by exact_mod_cast h
  refine ⟨(P.w:ℚ)/((P.v:ℚ)*j),?_⟩
  rw [div_pow,mul_pow,← t,← P.eq_X,← pow_succ]
  field_simp

theorem Base.range (P : Base) :
    -5898*P.v<P.u ∧ (8046*P.v<P.u ∨ P.u< -2148*P.v) := by
  obtain ⟨y,p⟩ := P.as_point
  have v : 0 < (P.v:ℚ) := by exact_mod_cast P.vp
  have h := MW.interval p
  unfold Base.X num at h
  rw [lt_div_iff₀ v,lt_div_iff₀ v,div_lt_iff₀ v] at h
  exact_mod_cast h

theorem Base.lower (P : Base) : 3000*P.v < P.mass := by
  unfold mass;have := P.range.1;have := P.vp;omega

theorem Base.mp (P : Base) : 0 < P.mass := by have := P.lower;have := P.vp;omega

theorem Base.mcop (P : Base) : IsCoprime P.mass P.v := by
  unfold mass
  exact P.cop.add_mul_right_left _

theorem cushion (x y : ℤ) : x^4+1000000000000000*y^4 ≤ G x y := by
  unfold G
  linarith only [sq_nonneg (104150000*x*y+407852111696*y^2),
     show 0 ≤ y^4 by positivity]

theorem Base.fourth (P : Base) : P.mass^4 ≤ 32*G P.u P.v := by
  have w := cushion P.u P.v
  have u := P.mp
  have v := P.vp
  rcases P.range.2 with h|h
  · have a : (4*P.mass)^4 ≤ (9*P.u)^4 :=
      pow_le_pow_left₀ (by positivity) (by unfold mass;omega) _
    linarith only [a,w,show 0 ≤ P.u^4 by positivity,show 0 ≤ P.v^4 by positivity]
  have a : P.mass^4 ≤ (7000*P.v)^4 :=
    pow_le_pow_left₀ u.le (by unfold mass;omega) _
  linarith only [a,w,show 0 ≤ P.u^4 by positivity,show 0 ≤ P.v^4 by positivity]

theorem smaller (h : Double P Q) : Q.mass^4 ≤ 1179648*P.mass := by
  obtain ⟨k,b,c,d,_⟩ := extract_dup h
  have r := Q.fourth
  rw [d] at r
  have z : P.num ≤ P.mass := by unfold Base.mass Base.num;have := P.vp;omega
  linarith only [r,mul_le_mul_of_nonneg_left z b.le,mul_le_mul_of_nonneg_right c P.mp.le]

end
end A366724.Rowan
#print axioms A366724.Rowan.Base.range
#print axioms A366724.Rowan.Base.lower
#print axioms A366724.Rowan.cushion
#print axioms A366724.Rowan.Base.fourth
#print axioms A366724.Rowan.smaller
end

/- RowanProduct -/
section
namespace A366724.Rowan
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
  (P.num*Q.num+52075000*P.v*Q.v)^2+4*101963027924*P.v*Q.v*(P.num*Q.v+Q.num*P.v-P.v*Q.v)

def mid (P Q : Base) :=
  2*((P.num*Q.v+Q.num*P.v)*(P.num*Q.num-52075000*P.v*Q.v)-2*P.num*Q.num*P.v*Q.v-
     2*101963027924*P.v^2*Q.v^2)

def bot (P Q : Base) := (P.num*Q.v-Q.num*P.v)^2


def amount (P Q : Base) := top P Q+9000*mid P Q+9000^2*bot P Q

def shell (m w v : ℤ) := (m-190943000*v)^2+4*362369027924*v*(w-27001*v)

theorem translate (P Q : Base) :
    amount P Q=shell (P.mass*Q.mass) (P.mass*Q.v+Q.mass*P.v) (P.v*Q.v) := by
  unfold amount top mid bot shell Base.mass Base.num
  ring

theorem cost {m w v : ℤ} (p : 0<v) (u : 9000000*v ≤ m) (a : 3000*w ≤ 2*m) :
    shell m w v ≤ (26*m)^2 := by
  have d : (m-190943000*v)^2 ≤ (23*m)^2 :=
    sq_le_sq' (by omega) (by omega)
  have k : 0 ≤ m := by omega
  have h := mul_le_mul_of_nonneg_left a p.le
  have g := mul_le_mul_of_nonneg_right u k
  unfold shell
  linarith only [d,h,g,sq_nonneg m,sq_nonneg v]

theorem small (P Q : Base) : amount P Q ≤ (26*P.mass*Q.mass)^2 := by
  rw [translate,mul_assoc]
  apply cost (mul_pos P.vp Q.vp)
  · have v := P.vp
    linarith only [mul_le_mul P.lower.le Q.lower.le (by have := Q.vp;positivity) P.mp.le]
  linarith only [mul_le_mul_of_nonneg_left P.lower.le Q.mp.le,
    mul_le_mul_of_nonneg_left Q.lower.le P.mp.le]

theorem choose {P Q U V : Base} (h : 0 < bot P Q)
    (f : bot P Q*U.num*V.num=U.v*V.v*top P Q)
    (g : bot P Q*(U.num*V.v+U.v*V.num)=mid P Q*U.v*V.v) :
    U.mass*V.mass ≤ (26*P.mass*Q.mass)^2 := by
  have a : bot P Q*U.mass*V.mass=U.v*V.v*amount P Q := by
    unfold Base.mass amount
    unfold Base.num at f g
    linear_combination f+9000*g
  have b : bot P Q*(U.mass*V.v+U.v*V.mass)=(mid P Q+18000*bot P Q)*U.v*V.v := by
    unfold Base.mass
    unfold Base.num at g
    linear_combination g
  have m : 0<amount P Q := pos_of_mul_pos_right
    (a ▸ mul_pos (mul_pos h U.mp) V.mp) (mul_pos U.vp V.vp).le
  exact (Int.le_of_dvd m (integral U.mcop V.mcop U.vp V.vp a b)).trans (small P Q)

end Chord
end A366724.Rowan
#print axioms A366724.Rowan.Chord.small
#print axioms A366724.Rowan.Chord.choose
end

/- RowanPair -/
section
namespace A366724.Rowan.Chord
noncomputable section

def step (x y z t : ℚ) := ((y-t)/(x-z))^2-x-z+1

def pair (x z : ℚ) := (x*z+52075000)^2+4*101963027924*(x+z-1)
def trace (x z : ℚ) := (x+z)*(x*z-52075000)-2*x*z-2*101963027924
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
    U.mass*V.mass ≤ (26*P.mass*Q.mass)^2 := by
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
  refine choose (P:=P) (Q:=Q) ?_ ?_ ?_
  · have a : (0:ℚ)<P.v := by exact_mod_cast P.vp
    have b : (0:ℚ)<Q.v := by exact_mod_cast Q.vp
    have d : 0<(bot P Q:ℚ) := by rw [← u];exact mul_pos (mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr h)) (by positivity)) (by positivity)
    exact_mod_cast d
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    rw [← l,← m,← e]
    ring
  apply (Int.cast_injective (α:=ℚ))
  push_cast
  rw [← l,← m,← f]
  ring

end
end A366724.Rowan.Chord
#print axioms A366724.Rowan.Chord.bound
end

/- RowanMeasure -/
section
namespace A366724.Rowan.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

open Classical

def ht (R : W.Point) := if R=0 then (1:ℤ) else (coord R).num+9000*(coord R).den

theorem hzero : ht 0=1 := by simp [ht]

theorem hneg (R : W.Point) : ht (-R)=ht R := by simp [ht,coord_neg]

theorem base_of (h : R ≠ 0) : ∃ P : Base, P.X=coord R := by
  obtain ⟨x,y,f,rfl⟩ := affine h
  obtain ⟨P,t,_,_⟩ := model f
  exact ⟨P,t⟩

theorem num_eq (e : P.X=coord R) : ht R=P.mass := by
  obtain ⟨y,f⟩ := P.as_point
  have t : R ≠ 0 := by rintro rfl;exact hx f e
  have h : P.u.natAbs.Coprime P.v.natAbs := by
    rw [Nat.Coprime,← Int.gcd_eq_natAbs]
    exact Int.isCoprime_iff_gcd_eq_one.mp P.cop
  rw [ht,if_neg t,← e,Base.X,Base.num,
    Rat.num_div_eq_of_coprime P.vp h,Rat.den_div_eq_of_coprime P.vp h]
  rfl

theorem least (v : R≠0) : 3000 < ht R := by
  obtain ⟨P,t⟩ := base_of v
  rw [num_eq t]
  have a := P.lower
  have b := P.vp
  omega

theorem hpos (R : W.Point) : 0 < ht R := by
  by_cases p : R=0
  · rw [p,hzero];decide
  have := least p
  omega

theorem doubles (R : W.Point) :
    (ht R)^4 ≤ 1179648*ht (R+R) := by
  by_cases p : R=0
  · rw [p,add_zero,hzero];decide
  obtain ⟨x,y,h,rfl⟩ := affine p
  obtain ⟨Q,rfl,_,_⟩ := model h
  obtain ⟨P,v⟩ := base_of (R:=pt h+pt h) (fun e ↦ p (no_two e))
  have f := twice h
  rw [← v] at f
  have g := clear_dup (P:=P) (Q:=Q) f
  rw [num_eq v,num_eq (P:=Q) (R:=pt h) rfl]
  exact smaller g

theorem unequal (p : R ≠ 0) (q : S ≠ 0) (e : coord R ≠ coord S) :
    ht (R+S)*ht (R-S) ≤ (26*ht R*ht S)^2 := by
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


theorem seats_cost : ht A ≤ 22000000000 ∧ ht B ≤ 22000000000 ∧ ht (A+B) ≤ 22000000000 := by
  constructor
  · rw [ht,first_coord]
    split <;> decide +kernel
  constructor
  · rw [ht,second_coord]
    split <;> decide +kernel
  rw [ht,joint_coord]
  split <;> decide +kernel

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.num_eq
#print axioms A366724.Rowan.MW.doubles
#print axioms A366724.Rowan.MW.unequal
#print axioms A366724.Rowan.MW.seats_cost
end

/- RowanCode -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}
def Code (R : W.Point) (k : ℕ) : Prop := ∃ i j : ℤ,
    |i| < 2^(k+1) ∧ |j| < 2^(k+1) ∧ R=i • A+j • B

variable {R S : W.Point} {k : ℕ}
theorem empty : Code 0 0 := ⟨0,0,by norm_num,by norm_num,by simp⟩
theorem oneA : Code A 0 := ⟨1,0,by norm_num,by norm_num,by simp⟩
theorem oneB : Code B 0 := ⟨0,1,by norm_num,by norm_num,by simp⟩
theorem oneAB : Code (A+B) 0 := ⟨1,1,by norm_num,by norm_num,by simp⟩

theorem Code.neg (c : Code R k) : Code (-R) k := by
  obtain ⟨i,j,u,v,e⟩ := c
  exact ⟨-i,-j,by rwa [abs_neg],by rwa [abs_neg],by rw [e,neg_add,neg_zsmul,neg_zsmul]⟩

theorem Code.raise (c : Code R 0) : Code R k := by
  obtain ⟨i,j,u,v,e⟩ := c
  have w : (2:ℤ)^(0+1) ≤ 2^(k+1) := pow_le_pow_right₀ (by decide) (by omega)
  exact ⟨i,j,u.trans_le w,v.trans_le w,e⟩

theorem Code.next (c : Code R 0) (d : Code S k) : Code (S+S+R) (k+1) := by
  obtain ⟨i,j,u,v,e⟩ := c
  obtain ⟨a,b,s,t,h⟩ := d
  rw [zero_add,pow_one] at u v
  refine ⟨a+a+i,b+b+j,?_,?_,?_⟩
  · rw [pow_succ,abs_lt];rw [abs_lt] at u s;omega
  · rw [pow_succ,abs_lt];rw [abs_lt] at v t;omega
  rw [h,e,add_zsmul,add_zsmul,add_zsmul,add_zsmul]
  abel

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.Code.neg
#print axioms A366724.Rowan.MW.Code.next
end

/- RowanFall -/
section
namespace A366724.Rowan.MW
open Finset 
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
open Elm
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def rate : ℤ := 700000000000000000
def Fold (R T : W.Point) := ∃ S, (ht S)^4 ≤ rate*ht R ∧
    (R=S+S+T ∨ R=S+S-T)

theorem plain (h : EvenPt R) : Fold R 0 := by
  obtain ⟨S,rfl⟩ := h
  exact ⟨S,(doubles S).trans (mul_le_mul_of_nonneg_right (by unfold rate;decide) (hpos _).le),
    .inl (by abel)⟩

theorem close_value {T : W.Point}
    (a : ht R*ht T ≤ (26*ht S*22000000000)^2) :
    ht R ≤ 572000000000*ht S ∨ ht T ≤ 572000000000*ht S := by
  by_contra! f
  linarith only [a,mul_lt_mul_of_pos_right f.1 (hpos T),
    mul_lt_mul_of_pos_left f.2 (by have := hpos S;positivity : 0<572000000000*ht S)]

theorem cheaper (h : R=S+S) {T : W.Point} (b : ht R ≤ 572000000000*ht T) :
    ht S^4 ≤ rate*ht T := by
  rw [h] at b
  unfold rate
  linarith only [doubles S,b,hpos T]

theorem turn (h : EvenPt (R+S)) (q : ht S ≤ 22000000000) : Fold R S := by
  by_cases t : R=0
  · subst R
    rw [zero_add] at h
    obtain ⟨T,e⟩ := h
    have b : ht S ≤ 572000000000*ht (0:W.Point) := by rw [hzero];omega
    exact ⟨T,cheaper e b,.inr (by rw [e];abel)⟩
  by_cases b : S=0
  · subst S
    rw [add_zero] at h
    exact plain h
  by_cases k : coord R=coord S
  · have a : ht (0:W.Point)^4 ≤ rate*ht R := by
      rw [hzero];unfold rate;have := hpos R;omega
    refine ⟨0,a,?_⟩
    rcases same k with e|e
    · exact .inl (by rw [e];abel)
    exact .inr (by rw [e];abel)
  have u := unequal t b k
  have g : ht (R+S)*ht (R-S) ≤ (26*ht R*22000000000)^2 := by
    apply u.trans
    have := hpos R
    have := hpos S
    gcongr
  obtain ⟨T,e⟩ := h
  rcases close_value g with i|i
  · exact ⟨T,cheaper e i,.inr (by rw [← e];abel)⟩
  have v : R-S=T-S+(T-S) := by rw [show T-S+(T-S)=T+T-S-S by abel,← e];abel
  exact ⟨T-S,cheaper v i,.inl (by rw [← v];abel)⟩

theorem descend (w : Classes) (f : Hazel.Exhausted) (R : W.Point) :
    ∃ T, Code T 0 ∧ Fold R T := by
  rcases seats w f R with a|a|a|a
  · exact ⟨0,empty,plain a⟩
  · exact ⟨A,oneA,turn a seats_cost.1⟩
  · exact ⟨B,oneB,turn a seats_cost.2.1⟩
  exact ⟨A+B,oneAB,turn a seats_cost.2.2⟩

end
end A366724.Rowan.MW
#print axioms A366724.Rowan.MW.plain
#print axioms A366724.Rowan.MW.cheaper
#print axioms A366724.Rowan.MW.turn
#print axioms A366724.Rowan.MW.descend
end
