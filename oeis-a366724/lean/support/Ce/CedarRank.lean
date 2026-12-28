import CedarTwo

/- CedarMass -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

def Base.mass (P : Base) := P.u+30000*P.v

theorem Base.shift (P : Base) : 0 < P.u+29999*P.v := by
  by_contra! e
  obtain ⟨i,h,z⟩ := exists_nonneg_add_of_le e
  have g : P.u= -29999*P.v-i := by linarith only [z]
  have f : 0 ≤ F P.u P.v := by rw [P.eqn];positivity
  have b : 0 < -F P.u P.v := by
    have v := P.vp
    rw [g]
    unfold F
    ring_nf
    positivity
  linarith

theorem Base.tall (P : Base) : P.v < P.mass := by
  unfold mass;have := P.shift;omega

theorem Base.mp (P : Base) : 0 < P.mass := P.vp.trans P.tall

theorem Base.mcop (P : Base) : IsCoprime P.mass P.v := by
  unfold mass
  exact P.cop.add_mul_right_left _

def G {R : Type} [CommRing R] (u v : R) :=
  u^4+1672204592*u^2*v^2-14279624954720*u*v^3+699074189188948976*v^4

theorem der2 (u v : ℤ) : der u v^2=G u v+4*F u v*(2*u-v) := by
  unfold der G F;ring

theorem copG (P : Base) : IsCoprime (G P.u P.v) P.v := by
  apply IsCoprime.of_add_mul_right_left
    (z:= -1672204592*P.u^2*P.v+14279624954720*P.u*P.v^2-699074189188948976*P.v^3)
  convert P.cop.pow_left (m:=4) using 1
  unfold G
  ring

def scale := (4*(589824*3818036512407477859985)^2:ℤ)

theorem divisor (a : k ∣ 4*F P.u P.v*P.v) (g : k ∣ G P.u P.v) : k ∣ scale := by
  have c := (copG P).of_isCoprime_of_dvd_left g
  have v := c.dvd_of_dvd_mul_right a
  have w : k ∣ der P.u P.v^2 := by
    rw [der2];exact dvd_add g (dvd_mul_of_dvd_left v _)
  let m := -15049841334*P.u-48181192687736*P.v
  let n := 5016613778*P.u^2+16058725357986*P.u*P.v-2796273553201346780*P.v^2
  have t : 589824*3818036512407477859985*P.v^4=m*F P.u P.v+n*der P.u P.v := by
    have z := derivative_test P.u P.v
    rw [tr2_alpha] at z
    exact z
  apply (c.pow_right (n:=8)).dvd_of_dvd_mul_right
  rw [show scale*P.v^8=4*(589824*3818036512407477859985*P.v^4)^2 by unfold scale;ring,t]
  rw [show 4*(m*F P.u P.v+n*der P.u P.v)^2=
    4*F P.u P.v*(m^2*F P.u P.v+2*m*n*der P.u P.v)+4*n^2*der P.u P.v^2 by ring]
  exact dvd_add (dvd_mul_of_dvd_left v _) (dvd_mul_of_dvd_right w _)

theorem lowerG (u v : ℤ) : u^4+100000000000000000*v^4 ≤ G u v := by
  unfold G
  linarith only [sq_nonneg (1672204592*u*v-7139812477360*v^2),
    show 0 ≤ v^4 by positivity]

theorem sum_four (a b : ℤ) : (a+b)^4 ≤ 8*(a^4+b^4) := by
  have h : (a+b)^2 ≤ 2*(a^2+b^2) := by linarith only [sq_nonneg (a-b)]
  linarith only [pow_le_pow_left₀ (sq_nonneg _) h 2,sq_nonneg (a^2-b^2)]

theorem growth (P : Base) : P.mass^4 ≤ 128*G P.u P.v := by
  unfold Base.mass
  linarith only [sum_four P.u (30000*P.v),lowerG P.u P.v,
    show 0 ≤ P.u^4 by positivity,show 0 ≤ P.v^4 by positivity]

end
end A366724.Cedar
#print axioms A366724.Cedar.Base.tall
#print axioms A366724.Cedar.Base.mcop
#print axioms A366724.Cedar.divisor
#print axioms A366724.Cedar.growth
end

/- CedarShrink -/
section
namespace A366724.Cedar
open Finset 
noncomputable section

open Elm
variable {P Q : Base} {x y r t : ℚ} {u v k : ℤ}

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

theorem shrinks (h : Double P Q) : Q.mass^4 ≤ 128*scale*P.mass := by
  unfold Double at h
  let d := 4*F Q.u Q.v*Q.v
  have hp := P.vp
  have wp := Q.wp
  have vp := Q.vp
  have b : P.v ∣ d := P.cop.symm.dvd_of_dvd_mul_right ⟨_,h.trans (mul_comm _ _)⟩
  obtain ⟨k,x⟩ := b
  have y : G Q.u Q.v=k*P.num := by
    apply mul_left_cancel₀ hp.ne'
    rw [← mul_assoc,← x,mul_comm P.v (G _ _)]
    exact h.symm
  have p : 0 < d := by unfold d;rw [Q.eqn];positivity
  have kp : 0 < k := pos_of_mul_pos_right (x ▸ p : 0 < P.v*k) hp.le
  have l := divisor (P:=Q) (k:=k) (show k ∣ d by rw [x];exact dvd_mul_left _ _)
    (by rw [y];exact dvd_mul_right _ _)
  have t : k ≤ scale := Int.le_of_dvd (by unfold scale;positivity) l
  have z : G Q.u Q.v ≤ k*P.mass := by
    rw [y,Base.num,Base.mass]
    linarith only [mul_pos kp hp]
  calc
    _ ≤ 128*G Q.u Q.v := growth Q
    _ ≤ 128*(scale*P.mass) :=
      mul_le_mul_of_nonneg_left (z.trans (mul_le_mul_of_nonneg_right t P.mp.le)) (by decide)
    _ = _ := by ring

end
end A366724.Cedar
#print axioms A366724.Cedar.clear_dup
#print axioms A366724.Cedar.shrinks
end

/- CedarProduct -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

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


def bot (u v : ℤ) := (u-41290*v)^2

def mid (u v : ℤ) := 2*((u+41290*v)*(41290*u-836102296*v)-2*41290*u*v+
    2*1784953119340*v^2)+60000*bot u v

def top (u v : ℤ) := (u*41290+836102296*v)^2-4*1784953119340*v*(u+41289*v)+
    30000*(mid u v-30000*bot u v)

theorem top_small (P : Base) :
    top P.u P.v ≤ (2000000000*P.mass)^2 := by
  have h := P.shift
  have t := P.vp
  have w := P.mp
  apply sub_nonneg.mp
  obtain ⟨i,f,e⟩ := exists_nonneg_add_of_le h.le
  have r : P.u=i-29999*P.v := by linarith only [e]
  unfold top mid bot Base.mass
  rw [r]
  ring_nf
  positivity

theorem small {P U V : Base}
    (p : bot P.u P.v*U.mass*V.mass=U.v*V.v*top P.u P.v)
    (q : bot P.u P.v*(U.mass*V.v+U.v*V.mass)=mid P.u P.v*U.v*V.v)
    (e : P.u ≠ 41290*P.v) :
    U.mass ≤ 2000000000*P.mass ∨ V.mass ≤ 2000000000*P.mass := by
  have h := U.mp
  have t := V.mp
  have a := U.vp
  have b := V.vp
  have f : 0 < bot P.u P.v := by unfold bot;exact sq_pos_of_ne_zero (sub_ne_zero.mpr e)
  have c : 0 < top P.u P.v := pos_of_mul_pos_right
    (by rw [← p];positivity : 0 < U.v*V.v*top P.u P.v) (by positivity)
  have y := integral U.mcop V.mcop U.vp V.vp p q
  have m := (Int.le_of_dvd c y).trans (top_small P)
  by_contra! u
  have z := P.mp
  rw [_root_.sq] at m
  exact (mul_lt_mul u.1 u.2.le (by positivity) h.le).not_ge m

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.integral
#print axioms A366724.Cedar.MW.top_small
#print axioms A366724.Cedar.MW.small
end

/- CedarLighter -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def midQ (x : ℚ) := 2*((x+41290)*(41290*x-836102296)-2*41290*x+2*1784953119340)+
    60000*(x-41290)^2
def topQ (x : ℚ) := (x*41290+836102296)^2-4*1784953119340*(x+41289)+
    30000*(midQ x-30000*(x-41290)^2)

theorem expand (p : y^2=cubic x) (q : t^2=cubic 41290) (e : x ≠ 41290) :
    (x-41290)^2*(step x y 41290 t+30000)=midQ x/2-2*y*t := by
  have n := sub_ne_zero.mpr e
  unfold step midQ
  unfold cubic at p q
  field_simp
  linear_combination 2*p+2*q

theorem both (p : y^2=cubic x) (e : x ≠ 41290) :
    let r := step x y 41290 6136320+30000
    let s := step x y 41290 (-6136320)+30000
    (x-41290)^2*r*s=topQ x ∧ (x-41290)^2*(r+s)=midQ x := by
  dsimp only
  have v := expand p fixed e
  have w := expand p (show (-6136320:ℚ)^2=cubic 41290 by rw [neg_sq];exact fixed) e
  constructor
  · apply mul_left_cancel₀ (pow_ne_zero 2 (sub_ne_zero.mpr e))
    rw [v,mul_left_comm,w]
    unfold midQ topQ
    unfold midQ
    unfold cubic at p
    linear_combination -4*6136320^2*p
  rw [mul_add,v,w]
  ring

theorem clearing (P : Base) :
    (P.X-41290)^2*(P.v:ℚ)^2=bot P.u P.v ∧
    midQ P.X*(P.v:ℚ)^2=mid P.u P.v ∧
    topQ P.X*(P.v:ℚ)^2=top P.u P.v := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  unfold topQ midQ top mid bot Base.X Base.num
  push_cast
  refine ⟨?_,?_,?_⟩ <;> field_simp <;> ring

theorem shifted (P : Base) : P.X+30000=(P.mass:ℚ)/P.v := by
  have p : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  unfold Base.X Base.num Base.mass
  push_cast
  field_simp

theorem lighter {P U V : Base} (p : y^2=cubic P.X) (e : P.X ≠ 41290)
    (r : U.X=step P.X y 41290 6136320) (s : V.X=step P.X y 41290 (-6136320)) :
    U.mass ≤ 2000000000*P.mass ∨ V.mass ≤ 2000000000*P.mass := by
  obtain ⟨v,w⟩ := both p e
  rw [← r,← s] at v w
  obtain ⟨a,b,c⟩ := clearing P
  have t : (bot P.u P.v:ℚ)*(U.X+30000)*(V.X+30000)=top P.u P.v := by
    rw [← a,← c]
    linear_combination (P.v:ℚ)^2*v
  have t' : (bot P.u P.v:ℚ)*(U.X+30000+(V.X+30000))=mid P.u P.v := by
    rw [← a,← b]
    linear_combination (P.v:ℚ)^2*w
  have u : (U.v:ℚ) ≠ 0 := by exact_mod_cast U.vp.ne'
  have z : (V.v:ℚ) ≠ 0 := by exact_mod_cast V.vp.ne'
  rw [shifted,shifted] at t t'
  field_simp at t t'
  refine small ?_ ?_ ?_
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    linear_combination t
  · apply (Int.cast_injective (α:=ℚ))
    push_cast
    linear_combination t'
  intro g
  apply e
  rw [Base.X,Base.num,g]
  have pv : (P.v:ℚ) ≠ 0 := by exact_mod_cast P.vp.ne'
  push_cast
  field_simp

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.expand
#print axioms A366724.Cedar.MW.both
#print axioms A366724.Cedar.MW.clearing
#print axioms A366724.Cedar.MW.lighter
end

/- CedarFall -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def K : ℤ := 128*scale*2000000000

theorem K_pos : 1 ≤ K := by unfold K scale;decide

def Within (N : ℤ) (R : W.Point) := R=0 ∨ ∃ P : Base, P.X=coord R ∧ P.mass ≤ N

theorem bound {N : ℤ} (k : K ≤ N) (u : P.mass ≤ N)
    (b : Q.mass^4 ≤ K*P.mass) : Q.mass ≤ N := by
  have kp := K_pos
  have w := P.mp
  have a : Q.mass^4 ≤ N^2 := b.trans (by rw [_root_.sq];exact mul_le_mul k u w.le (by omega))
  have n : 1 ≤ N := kp.trans k
  have d : N^2 ≤ N^4 := pow_le_pow_right₀ n (by decide)
  by_contra! e
  exact (pow_lt_pow_left₀ e (by omega) (by decide : 4 ≠ 0)).not_ge (a.trans d)

theorem base_of (h : R ≠ 0) : ∃ P : Base, P.X=coord R := by
  obtain ⟨x,y,f,rfl⟩ := affine h
  obtain ⟨P,t,_,_⟩ := model f
  exact ⟨P,t⟩

theorem halve_shift {N : ℤ} {T : W.Point}
    (k : K ≤ N) (u : P.mass ≤ N) (v : Q.mass ≤ 2000000000*P.mass)
    (e : Q.X=coord T) (t : EvenPt T) : ∃ S, Within N S ∧ T=S+S := by
  obtain ⟨S,rfl⟩ := t
  refine ⟨S,?_,rfl⟩
  by_cases z : S=0
  · exact .inl z
  obtain ⟨x,y,p,rfl⟩ := affine z
  obtain ⟨L,rfl,_,_⟩ := model p
  have f := twice p
  rw [← e] at f
  have raw := shrinks (P:=Q) (Q:=L) (clear_dup f)
  have q : L.mass^4 ≤ K*P.mass := by
    have m : 0 < 128*scale := by unfold scale;positivity
    unfold K
    rw [mul_assoc]
    exact raw.trans (mul_le_mul_of_nonneg_left v m.le)
  exact .inr ⟨L,rfl,bound k u q⟩

theorem shift_pair (p : y^2=cubic P.X) (n : P.X ≠ 41290) :
    ∃ U V : Base, U.X=coord (pt p+A) ∧ V.X=coord (pt p-A) ∧
      (U.mass ≤ 2000000000*P.mass ∨ V.mass ≤ 2000000000*P.mass) := by
  have t : (-6136320:ℚ)^2=cubic 41290 := by rw [neg_sq];exact fixed
  have g : pt p-A=pt p+pt t := by rw [sub_eq_add_neg,A,negate]
  obtain ⟨U,a⟩ := base_of (different_X p fixed n)
  obtain ⟨V,b⟩ := base_of (different_X p t n)
  refine ⟨U,V,a,by rw [g];exact b,?_⟩
  exact lighter p n (a.trans (addition p fixed n)) (b.trans (addition p t n))

theorem lower {N : ℤ} (k : K ≤ N) (h : Within N R) :
    ∃ S : W.Point, ∃ j : ℤ, Within N S ∧ R=S+S+j • A := by
  rcases h with rfl|⟨P,e,u⟩
  · exact ⟨0,0,.inl rfl,by simp⟩
  have z : R ≠ 0 := by
    rintro rfl
    have t : P.X=0 := e
    have l : P.u=0 := by
      have r := (div_eq_zero_iff.mp (show (P.u:ℚ)/P.v=0 from t)).resolve_right
        (by exact_mod_cast P.vp.ne')
      exact_mod_cast r
    have v := P.mod4 (by rw [l];decide)
    have q := den_one (P:=P) (by rw [l];decide)
    omega
  obtain ⟨x,y,f,rfl⟩ := affine z
  change P.X=x at e
  subst x
  by_cases v : P.X=41290
  · rcases same (A:=pt f) (B:=A) v with r|r
    · exact ⟨0,1,.inl rfl,by simpa using r⟩
    exact ⟨0,-1,.inl rfl,by simpa using r⟩
  rcases cosets (pt f) with a|⟨a,b⟩
  · have j := P.mp
    obtain ⟨S,t,w⟩ := halve_shift (Q:=P) k u (by omega) rfl a
    exact ⟨S,0,t,by simpa using w⟩
  obtain ⟨U,V,r,s,j⟩ := shift_pair f v
  rcases j with j|j
  · obtain ⟨S,t,w⟩ := halve_shift k u j r a
    exact ⟨S,-1,t,by rw [← w];simp⟩
  obtain ⟨S,t,w⟩ := halve_shift k u j s b
  exact ⟨S,1,t,by rw [← w];simp⟩

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.bound
#print axioms A366724.Cedar.MW.halve_shift
#print axioms A366724.Cedar.MW.shift_pair
#print axioms A366724.Cedar.MW.lower
end

/- CedarDependence -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def parcel (a : ℤ × ℤ) : ℚ := (a.1:ℚ)/a.2

theorem finite_positions (N : ℤ) : {x | ∃ T, Within N T ∧ coord T=x}.Finite := by
  have l := ((Set.finite_Icc (-30000*N) N).prod
    (Set.finite_Icc (1:ℤ) N)).image parcel
  apply (l.insert (0:ℚ)).subset
  rintro x ⟨T,h,rfl⟩
  rcases h with rfl|⟨P,e,v⟩
  · exact .inl rfl
  right
  have m := P.mp
  have d := P.tall
  have p := P.vp
  unfold Base.mass at m d v
  exact ⟨(P.u,P.v),⟨⟨by dsimp;omega,by dsimp;omega⟩,⟨p,by dsimp;omega⟩⟩,e⟩

theorem powers {N : ℤ} (k : K ≤ N) (h : Within N R) (n : ℕ) :
    ∃ T : W.Point, Within N T ∧ ∃ j : ℤ, R=(2:ℤ)^n • T+j • A := by
  induction n with
  | zero => exact ⟨R,h,0,by simp⟩
  | succ n ih =>
    obtain ⟨U,w,j,r⟩ := ih
    obtain ⟨T,v,b,p⟩ := lower k w
    refine ⟨T,b,2^n*v+j,?_⟩
    rw [r,p,pow_succ,mul_zsmul,add_zsmul,mul_zsmul,zsmul_add,zsmul_add,two_zsmul,zsmul_add]
    abel

theorem repeat_point (R : W.Point) :
    ∃ i j : ℕ, i < j ∧ ∃ U V : W.Point, coord U=coord V ∧ ∃ a b : ℤ,
      R=(2:ℤ)^i • U+a • A ∧ R=(2:ℤ)^j • V+b • A := by
  obtain ⟨N,k,h⟩ : ∃ N : ℤ, K ≤ N ∧ Within N R := by
    by_cases p : R=0
    · exact ⟨K,le_rfl,.inl p⟩
    obtain ⟨P,e⟩ := base_of p
    exact ⟨max K P.mass,le_max_left _ _,.inr ⟨P,e,le_max_right _ _⟩⟩
  choose T g y f using powers k h
  have own (n : ℕ) : coord (T n) ∈ {x | ∃ D, Within N D ∧ coord D=x} := ⟨T n,g n,rfl⟩
  obtain ⟨i,j,l,m⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem
    (f:=fun n : ℕ ↦ coord (T n)) own (finite_positions N)
  exact ⟨i,j,l,T i,T j,m,y i,y j,f i,f j⟩

theorem dependence (R : W.Point) :
    ∃ m n : ℤ, 0 < m ∧ m • R=n • A := by
  obtain ⟨i,j,l,U,V,e,a,b,u,v⟩ := repeat_point R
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
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.finite_positions
#print axioms A366724.Cedar.MW.powers
#print axioms A366724.Cedar.MW.repeat_point
#print axioms A366724.Cedar.MW.dependence
end

/- CedarThird -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def Third (R : W.Point) := ∃ U, R=U+(U+U)
def Alternatives (R : W.Point) := Third A ∨ Third R ∨ Third (R+A) ∨ Third (R-A)

theorem opposite (h : Third (-R)) : Third R := by
  obtain ⟨U,u⟩ := h
  refine ⟨-U,?_⟩
  rw [← neg_add,← neg_add,← u,neg_neg]

theorem thirds (m : ℤ) : ∃ a i : ℤ, m=3*a+i ∧ (i=0 ∨ i=1 ∨ i= -1) := by
  exact ⟨(m+1)/3,m-3*((m+1)/3),by omega,by omega⟩

theorem piece {m n a b i j : ℤ} (v : m • R=n • A) (f : m=3*a+i) (g : n=3*b+j) :
    i • R-j • A=(b • A-a • R)+((b • A-a • R)+(b • A-a • R)) := by
  rw [f,g,add_zsmul,add_zsmul,mul_zsmul,mul_zsmul,
    show (3:ℤ)=1+(1+1) by decide] at v
  simp only [add_zsmul,one_zsmul] at v
  rw [show i • R=(b • A+(b • A+b • A)+j • A)-(a • R+(a • R+a • R)) by
    rw [← v];abel]
  abel

theorem choose_case {m n : ℤ} (p : 0 < m) (h : m • R=n • A) :
    Alternatives R := by
  obtain ⟨a,i,x,t⟩ := thirds m
  obtain ⟨b,j,y,k⟩ := thirds n
  have e := piece h x y
  have z : Third (i • R-j • A) := ⟨_,e⟩
  rcases t with rfl|rfl|rfl <;> rcases k with rfl|rfl|rfl
  · simp only [zero_zsmul,sub_self] at e
    have s := sub_eq_zero.mp (no_three e.symm)
    exact choose_case (by omega : 0<a) s.symm
  · left;apply opposite;simpa using z
  · left;simpa using z
  · exact .inr (.inl (by simpa using z))
  · exact .inr (.inr (.inr (by simpa using z)))
  · exact .inr (.inr (.inl (by simpa using z)))
  · exact .inr (.inl (opposite (by simpa using z)))
  · right;right;left;apply opposite
    simpa [sub_eq_add_neg,add_comm] using z
  right;right;right;apply opposite
  simpa [sub_eq_add_neg,add_comm] using z
termination_by m.toNat
decreasing_by omega

theorem divide (R : W.Point) : Alternatives R := by
  obtain ⟨_,_,l,v⟩ := dependence R
  exact choose_case l v

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.piece
#print axioms A366724.Cedar.MW.choose_case
#print axioms A366724.Cedar.MW.divide
end
