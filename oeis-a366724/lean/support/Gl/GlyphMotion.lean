import RowanSeries
import GlyphLink

/- GlyphOrbit -/
section
namespace A366724.Rowan.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW

structure Pair (R : Type) where
  a : R
  b : R
deriving DecidableEq

variable {R S : Type} [CommRing R] [CommRing S]

def Pair.byVal (u : Pair R) (r : R) : Pair R := ⟨r*u.a,r*u.b⟩
def Pair.map (u : Pair R) (f : R →+* S) : Pair S := ⟨f u.a,f u.b⟩

def bot (x y : Pair R) := (x.a*y.b-y.a*x.b)^2
def top (x y : Pair R) :=
  (x.a*y.a+52075000*x.b*y.b)^2+4*101963027924*x.b*y.b*(x.a*y.b+y.a*x.b-x.b*y.b)
def mid (x y : Pair R) :=
  2*((x.a*y.b+y.a*x.b)*(x.a*y.a-52075000*x.b*y.b)-2*x.a*y.a*x.b*y.b-
     2*101963027924*x.b^2*y.b^2)

def Law (x y z t : Pair R) :=
  bot x y*(z.a*t.a)=top x y*(z.b*t.b) ∧
  bot x y*(z.a*t.b+z.b*t.a)=mid x y*(z.b*t.b) ∧
  top x y*(z.a*t.b+z.b*t.a)=mid x y*(z.a*t.a)

variable {x y z t : Pair R}
theorem Law.reverse (h : Law x y z t) : Law x y t z := by
  unfold Law at *
  simpa only [mul_comm t.a z.a,mul_comm t.b z.b,mul_comm t.a z.b,mul_comm t.b z.a,
    add_comm (z.b*t.a)] using h

theorem Law.scale (h : Law x y z t) (u v w r : R) :
    Law (x.byVal u) (y.byVal v) (z.byVal w) (t.byVal r) := by
  have b : bot (x.byVal u) (y.byVal v)=u^2*v^2*bot x y := by
    unfold bot Pair.byVal;dsimp only;ring
  have f : top (x.byVal u) (y.byVal v)=u^2*v^2*top x y := by
    unfold top Pair.byVal;dsimp only;ring
  have g : mid (x.byVal u) (y.byVal v)=u^2*v^2*mid x y := by
    unfold mid Pair.byVal;dsimp only;ring
  rw [Law,b,f,g]
  simp only [Pair.byVal]
  refine ⟨?_,?_,?_⟩
  · linear_combination u^2*v^2*w*r*h.1
  · linear_combination u^2*v^2*w*r*h.2.1
  linear_combination u^2*v^2*w*r*h.2.2

theorem Law.reduce (h : Law x y z t) (f : R →+* S) :
    Law (x.map f) (y.map f) (z.map f) (t.map f) := by
  obtain ⟨a,b,c⟩ := h
  unfold bot top at a
  unfold bot mid at b
  unfold mid top at c
  have u := congrArg f a
  have v := congrArg f b
  have w := congrArg f c
  simp only [map_mul,map_add,map_sub,map_pow,map_ofNat] at u v w
  exact ⟨u,v,w⟩

noncomputable section
def raw : W.Point → Pair ℤ
  | .zero => ⟨1,0⟩
  | .some u _ _ => ⟨u.num,u.den⟩

def form : W.Point → Pair ℚ
  | .zero => ⟨1,0⟩
  | .some u _ _ => ⟨u,1⟩

theorem primitive (P : W.Point) : IsCoprime (raw P).a (raw P).b := by
  cases P with
  | zero => exact isCoprime_one_left
  | some u _ _ => exact prim u

theorem casts (P : W.Point) :
    ∃ l : ℚ, (raw P).map (Int.castRingHom ℚ)=(form P).byVal l := by
  cases P with
  | zero => exact ⟨1,by simp [raw,form,Pair.map,Pair.byVal]⟩
  | some u _ _ =>
    refine ⟨u.den,?_⟩
    simp [raw,form,Pair.map,Pair.byVal]

end
end A366724.Rowan.Orbit
#print axioms A366724.Rowan.Orbit.Law.scale
end

/- GlyphOrbitLaw -/
section
namespace A366724.Rowan.Orbit
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem form_neg (P : W.Point) : form (-P)=form P := by
  cases P with
  | zero => rfl
  | some x y h => rw [Point.neg_some];rfl

theorem repeated (P : W.Point) : Law (form P) (form P) (form (P+P)) (form 0) := by
  cases P with
  | zero =>
    change Law (⟨1,0⟩:Pair ℚ) ⟨1,0⟩ ⟨1,0⟩ ⟨1,0⟩
    norm_num [Law,bot,mid,top]
  | some x y f =>
    have p := (MW.on_iff _ _).mp f.1
    have n : y ≠ W.negY x y := by rw [MW.neg];exact different p
    have k := dup_val (MW.twice p)
    rw [pt,Point.add_self_of_Y_ne n,coord] at k
    rw [Point.add_self_of_Y_ne n]
    simp only [form,Law,bot,top,mid]
    unfold cubic G at k
    refine ⟨by ring,by ring,?_⟩
    linear_combination -k

theorem distinct {x y z t : ℚ} (p : y^2=cubic x) (q : t^2=cubic z) (w : x ≠ z) :
    Law (form (pt p)) (form (pt q)) (form (pt p+pt q)) (form (pt p-pt q)) := by
  have r (t : ℚ) (c : t^2=cubic z) :
      form (pt p+pt c)=⟨Chord.step x y z t,1⟩ := by
    rw [pt,pt,Point.add_of_X_ne w,form,MW.add_x,slope_of_X_ne w];rfl
  rw [sub_eq_add_neg,negate q,r,r]
  obtain ⟨u,v⟩ := Chord.double_sign p q w
  have s : Chord.pair x z*(Chord.step x y z t+Chord.step x y z (-t))=
      2*Chord.trace x z*(Chord.step x y z t*Chord.step x y z (-t)) := by
    rw [← u,← v];ring
  simp only [pt,form,Law,bot,mid,top,mul_one,one_mul,one_pow]
  exact ⟨by rwa [← mul_assoc],v,s⟩

theorem rational (P Q : W.Point) :
    Law (form P) (form Q) (form (P+Q)) (form (P-Q)) := by
  by_cases a : P=0
  · rw [a,zero_add,zero_sub,form_neg,show form 0=⟨1,0⟩ from rfl]
    simp only [Law,bot,mid,top];exact ⟨by ring,by ring,by ring⟩
  by_cases b : Q=0
  · rw [b,add_zero,sub_zero,show form 0=⟨1,0⟩ from rfl]
    simp only [Law,bot,mid,top];exact ⟨by ring,by ring,by ring⟩
  by_cases e : coord P=coord Q
  · rcases same e with rfl|s
    · rw [sub_self];exact repeated _
    rw [s,neg_add_cancel,sub_eq_add_neg,← neg_add,form_neg,form_neg]
    exact (repeated Q).reverse
  obtain ⟨x,w,p,rfl⟩ := MW.affine a
  obtain ⟨y,t,q,rfl⟩ := MW.affine b
  exact distinct p q e

theorem universal (P Q : W.Point) :
    Law (raw P) (raw Q) (raw (P+Q)) (raw (P-Q)) := by
  obtain ⟨a,u⟩ := casts P
  obtain ⟨b,v⟩ := casts Q
  obtain ⟨c,w⟩ := casts (P+Q)
  obtain ⟨d,s⟩ := casts (P-Q)
  have k := (rational P Q).scale a b c d
  rw [← u,← v,← w,← s] at k
  simp only [Law,bot,top,mid,Pair.map,Int.coe_castRingHom] at k ⊢
  exact_mod_cast k

end
end A366724.Rowan.Orbit
#print axioms A366724.Rowan.Orbit.universal
end

/- GlyphLaw -/
section
namespace A366724.Rowan.Glyph
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

def wideV (P : W.Point) := 6400/coord P

theorem normalize (P : W.Point) :
    ∃ v : ℚ, (Orbit.form P).byVal v=⟨6400,wideV P⟩ := by
  cases P with
  | zero =>
    refine ⟨6400,?_⟩
    simp [Orbit.Pair.byVal,Orbit.form,wideV,coord]
  | some x y t =>
    refine ⟨6400/x,?_⟩
    have xp := hx ((on_iff _ _).mp t.1)
    simp [Orbit.Pair.byVal,Orbit.form,wideV,coord,div_mul_cancel₀ _ xp]

def mid (x y : ℚ) := 3355443200000000*(x+y)-4265984000000000*x*y*(x+y)-
  1048576000000*x*y-2610253514854400*x^2*y^2

theorem laws (P Q : W.Point) :
    wideV (P+Q)*wideV (P-Q)*same (1:ℚ) (wideV P) (wideV Q)=6400^4*(wideV P-wideV Q)^2 ∧
    (wideV (P+Q)+wideV (P-Q))*same (1:ℚ) (wideV P) (wideV Q)=mid (wideV P) (wideV Q) := by
  obtain ⟨a,p⟩ := normalize P
  obtain ⟨b,q⟩ := normalize Q
  obtain ⟨c,r⟩ := normalize (P+Q)
  obtain ⟨d,l⟩ := normalize (P-Q)
  have h := (Orbit.rational P Q).scale a b c d
  rw [p,q,r,l] at h
  obtain ⟨u,_,v⟩ := h
  simp only [Orbit.bot,Orbit.top,Orbit.mid] at u v
  unfold same mid
  constructor
  · linear_combination -u
  linear_combination v/6400

def V (P : Bright) := wideV P

theorem null : V 0=0 := by change (6400:ℚ)/0=0;rw [div_zero]

theorem reflect (P : Bright) : V (-P)=V P := by
  unfold V wideV
  rw [AddSubgroup.coe_neg,coord_neg]

theorem sign (P : Bright) : 0 ≤ V P ∧ V P ≤ 1 := by
  have e : (P:W.Point)=0 ∨ 0<coord P := P.property
  unfold V wideV
  rcases e with a|a
  · rw [a];norm_num [coord]
  have n : (P:W.Point) ≠ 0 := by intro e;rw [e] at a;exact lt_irrefl _ a
  obtain ⟨x,y,f,k⟩ := affine n
  rw [k] at a ⊢
  change 0<x at a
  change 0 ≤ 6400/x ∧ 6400/x ≤ 1
  refine ⟨by positivity,(div_le_one a).mpr ?_⟩
  rcases (MW.interval f).2 with s|s <;> linarith

theorem law (P Q : Bright) :
    V (P+Q)*V (P-Q)*same (1:ℚ) (V P) (V Q)=6400^4*(V P-V Q)^2 ∧
    (V (P+Q)+V (P-Q))*same (1:ℚ) (V P) (V Q)=mid (V P) (V Q) := laws P Q

end
end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.sign
#print axioms A366724.Rowan.Glyph.law
end

/- GlyphAdd -/
section
namespace A366724.Rowan.Glyph
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section

theorem min_den {x y : ℚ} (a : 0 ≤ x) (b : 0 ≤ y) :
    6400^4 ≤ same (1:ℚ) x y := by
  unfold same
  have q : 0 ≤ 4265984000000000*1^2*x*y := by positivity
  have r : 0 ≤ 2711397772888304*x^2*y^2 := by positivity
  have s : 0 ≤ 2610253514854400*1*x*y*(x+y) := by positivity
  linarith only [q,r,s]

theorem subadd (P Q : Bright) : V (P+Q) ≤ 2*(V P+V Q) := by
  have h := (law P Q).2
  obtain ⟨a,_⟩ := sign P
  obtain ⟨c,_⟩ := sign Q
  have p := (sign (P+Q)).1
  have q := (sign (P-Q)).1
  have e : mid (V P) (V Q) ≤ 6400^4*(2*(V P+V Q)) := by
    unfold mid
    linarith only [a,c,mul_nonneg a c,
      show 0 ≤ V P*V Q*(V P+V Q) by positivity,
      show 0 ≤ (V P)^2*(V Q)^2 by positivity]
  have w := mul_le_mul_of_nonneg_left (min_den a c) (add_nonneg p q)
  linarith only [w,h,e,q]

theorem small (P : Bright) {i d : ℕ} (v : i ≤ 2^d) :
    V (i • P) ≤ 4^d*V P := by
  induction d generalizing i with
  | zero =>
    rw [pow_zero,one_mul]
    have z : i=0 ∨ i=1 := by norm_num at v;omega
    rcases z with rfl|rfl
    · rw [zero_nsmul,null];exact (sign P).1
    rw [one_nsmul]
  | succ d ih =>
    rw [pow_succ] at v
    let a := i/2
    let b := i-a
    have p := ih (i:=a) (by unfold a;omega)
    have q := ih (i:=b) (by unfold b a;omega)
    have e := subadd (a • P) (b • P)
    rw [← add_nsmul,show a+b=i by unfold b a;omega] at e
    rw [pow_succ]
    linarith only [e,p,q]

theorem signed (P : Bright) {i : ℤ} {d : ℕ} (z : |i| ≤ (2:ℤ)^d) :
    V (i • P) ≤ 4^d*V P := by
  have h : i.natAbs ≤ 2^d := by
    apply Int.ofNat_le.mp
    rw [Int.natCast_natAbs]
    exact_mod_cast z
  have w := small P h
  cases i with
  | ofNat n => simpa using w
  | negSucc n =>
    rw [Int.negSucc_eq,neg_zsmul,reflect,← Nat.cast_add_one,natCast_zsmul]
    simpa using w

theorem far_large {R P Q : Bright} {i j : ℤ} (a : |i| ≤ (2:ℤ)^1280)
    (b : |j| ≤ (2:ℤ)^1280)
    (u : 100*4^1280*V (times • P) < 1)
    (v : 100*4^1280*V (times • Q) < 1)
    (w : 1 < 4*V (times • R)) : R ≠ i • P+j • Q := by
  intro t
  have commute (m : ℤ) (S : Bright) : times • (m • S)=m • (times • S) := by
    rw [← natCast_zsmul,← mul_zsmul,mul_comm (times:ℤ) m,mul_zsmul,natCast_zsmul]
  rw [t,nsmul_add,commute,commute] at w
  have r := subadd (i • (times • P)) (j • (times • Q))
  have e := signed (times • P) a
  have f := signed (times • Q) b
  generalize (4:ℚ)^1280=g at *
  linarith only [u,v,w,r,e,f]

end
end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.small
#print axioms A366724.Rowan.Glyph.far_large
end

/- GlyphRun -/
section
namespace A366724.Rowan.Glyph
open WeierstrassCurve WeierstrassCurve.Affine MW
noncomputable section
variable {a b p : Bin} {P Q R : Bright}

theorem same_scale (s x y : ℚ) :
    same s (s*x) (s*y)=s^4*same 1 x y := by unfold same;ring

theorem double_scale (s x : ℚ) :
    plus s (s*x)-minus s (s*x)=s^4*mid x x := by unfold plus minus mid;ring

theorem twice (h : Has a (V P)) : Has (dub a) (V (P+P)) := by
  have z := (law P P).2
  rw [sub_self,null,add_zero] at z
  apply dub_bound h (sign _).1
  rw [same_scale,double_scale,mul_left_comm,z]

theorem add (e : 0 < p.lo) (f : Has p (V P)) (h : Has a (V Q))
    (k : Has b (V R)) (d : R-Q=P) : Has (link p a b) (V (Q+R)) := by
  have z := (law Q R).1
  rw [← neg_sub R Q,d,reflect] at z
  apply link_bound e f h k
  rw [same_scale]
  generalize (S:ℚ)=s
  linear_combination s^6*z

def At (w : Pair) (P : Bright) (n : ℕ) :=
  Has w.1 (V (n • P)) ∧ Has w.2 (V ((n+1) • P))

theorem steps (e : 0 < p.lo) (v : Has p (V P)) (k n : ℕ) (h : n < 2^k) :
    At (run p k n) P n := by
  induction k generalizing n with
  | zero =>
    have t : n=0 := by norm_num at h;omega
    rw [t,run,At,zero_nsmul,null,zero_add,one_nsmul]
    refine ⟨?_,v⟩
    change ((0:ℕ):ℚ) ≤ S*0 ∧ (S:ℚ)*0 ≤ (0:ℕ)
    rw [mul_zero,Nat.cast_zero]
    exact ⟨le_rfl,le_rfl⟩
  | succ k ih =>
    rw [pow_succ] at h
    have t := ih (n/2) (by omega)
    have g := add e v t.1 t.2 (by rw [succ_nsmul,add_sub_cancel_left])
    rw [run,hop,At]
    split
    · next x =>
      have u : n%2=1 := of_decide_eq_true x
      exact ⟨by simpa only [← add_nsmul,show n/2+(n/2+1)=n by omega] using g,
        by simpa only [← add_nsmul,show (n/2+1)+(n/2+1)=n+1 by omega] using twice t.2⟩
    next x =>
      have u : ¬n%2=1 := fun y ↦ x (decide_eq_true y)
      exact ⟨by simpa only [← add_nsmul,show n/2+n/2=n by omega] using twice t.1,
        by simpa only [← add_nsmul,show n/2+(n/2+1)=n+1 by omega] using g⟩

theorem small_time (v : Has p (V P)) (u : near p=true) :
    100*4^1280*V (times • P)<1 := by
  obtain ⟨g,t⟩ := of_decide_eq_true u
  have f : S*V (times • P) ≤ (result p).hi := (steps g v 2583 times adequate).1.2
  have e : 100*(4:ℚ)^1280*(result p).hi < (S:ℚ) := by exact_mod_cast t
  have r : (0:ℚ) ≤ 100*4^1280 := mul_nonneg (by norm_num) (pow_nonneg (by norm_num) _)
  apply lt_of_mul_lt_mul_left _ pos.le
  rw [mul_left_comm,mul_one]
  exact (mul_le_mul_of_nonneg_left f r).trans_lt e

theorem large_time (v : Has p (V P)) (u : far p=true) :
    1 < 4*V (times • P) := by
  obtain ⟨g,t⟩ := of_decide_eq_true u
  have f : ((result p).lo:ℚ) ≤ S*V (times • P) := (steps g v 2583 times adequate).1.1
  have e : (S:ℚ) < 4*((result p).lo:ℚ) := by exact_mod_cast t
  apply lt_of_mul_lt_mul_left _ pos.le
  rw [mul_one,mul_left_comm]
  exact e.trans_le (mul_le_mul_of_nonneg_left f (by norm_num))

end
end A366724.Rowan.Glyph
#print axioms A366724.Rowan.Glyph.steps
#print axioms A366724.Rowan.Glyph.small_time
#print axioms A366724.Rowan.Glyph.large_time
end
