import RushBase
import LinnApply

/- RheaBand -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {P K T X Y i j : ℤ} {e f : ℕ}

theorem gap (p : 1 ≤ P) (il : P ≤ i) (iu : i < 2*P)
    (jl : P ≤ j) (ju : j < 2*P)
    (g : P*e+i+2 ≤ P*f+j) :
    (2*P+1)*(i+1)*2^e ≤ 2*P*j*2^f := by
  have v : 0<P := by omega
  have k : (i+2)*2^e ≤ j*2^f := by
    have t : e ≤ f := by
      by_contra! r
      have b := mul_le_mul_of_nonneg_left (show (f:ℤ)+1 ≤ e by omega) v.le
      linarith
    by_cases c : e=f
    · subst f
      exact mul_le_mul_of_nonneg_right (by linarith only [g]) (by positivity)
    by_cases w : f=e+1
    · rw [w,Nat.cast_succ] at g
      rw [w,pow_succ,← mul_assoc,mul_right_comm j]
      exact mul_le_mul_of_nonneg_right (by linarith) (by positivity)
    have m : e+2 ≤ f := by omega
    have b := mul_le_mul_of_nonneg_left (pow_le_pow_right₀
      (show (1:ℤ) ≤ 2 by decide) m) (show 0 ≤ j by omega)
    rw [pow_add] at b
    apply le_trans _ b
    rw [← mul_assoc,mul_right_comm j]
    exact mul_le_mul_of_nonneg_right (by omega) (by positivity)
  calc
    _ ≤ 2*P*((i+2)*2^e) := by
      rw [← mul_assoc (2*P)]
      exact mul_le_mul_of_nonneg_right (by nlinarith only [iu]) (by positivity)
    _ ≤ _ := by rw [mul_assoc (2*P) j];gcongr

theorem spread (p : 1 ≤ P) (b : 0<T) (k : (2*P+1)*T ≤ K)
    (x : 0 ≤ X) (d : (2*P+1)*X < 2*P*Y)
    (w : K* |X-Y| ≤ T*max X Y) : False := by
  have v : 0<P := by omega
  have w₀ : X < Y := by
    by_contra! h
    linarith only [mul_le_mul_of_nonneg_left h v.le,d,x]
  rw [max_eq_right w₀.le,abs_of_nonpos (sub_nonpos.mpr w₀.le)] at w
  linarith only [mul_le_mul_of_nonneg_right k (sub_nonneg.mpr w₀.le),w,
    mul_lt_mul_of_pos_left d b]

theorem away (p : 1 ≤ P) (il : P ≤ i) (iu : i < 2*P)
    (jl : P ≤ j) (ju : j < 2*P) (g : P*e+i+2 ≤ P*f+j)
    {m n U : ℤ} (a : 0<m) (b : 0<n) (c : 0<U)
    (x : U*X < (i+1)*2^e*m*n) (y : j*2^f*m*n ≤ U*Y) :
    (2*P+1)*X < 2*P*Y := by
  have r := gap p il iu jl ju g
  apply lt_of_mul_lt_mul_left _ c.le
  linarith only [mul_lt_mul_of_pos_left x (show 0 < 2*P+1 by omega),
    mul_le_mul_of_nonneg_right r (mul_pos a b).le,
    mul_le_mul_of_nonneg_left y (show 0 ≤ 2*P by omega)]

end
end A366724.Rhea
#print axioms A366724.Rhea.gap
#print axioms A366724.Rhea.spread
#print axioms A366724.Rhea.away
end

/- RheaTag -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x d e f : ℕ} {a b c t : ℤ} {U V : Piece}

def tag (p r : ℕ) (a : ℤ) :=
  let x := (r^3) <<< 64
  let y := a.natAbs^2
  let e := (x/y).log2
  p*e+x*p/(y <<< e)

theorem valid (u : 0<p) (h : 0<d) (k : d ≤ x) :
    let e := (x/d).log2
    let i := x*p/(d <<< e)
    p ≤ i ∧ i < 2*p ∧ i*2^e*d ≤ p*x ∧ p*x < (i+1)*2^e*d := by
  intro e i
  have m : x/d ≠ 0 := (Nat.div_pos k h).ne'
  have z : 2^e*d ≤ x := (Nat.le_div_iff_mul_le h).mp (Nat.log2_self_le m)
  have w : x<2^(e+1)*d := (Nat.div_lt_iff_lt_mul h).mp Nat.lt_log2_self
  unfold i
  rw [Nat.shiftLeft_eq]
  have g : 0 < d*2^e := by positivity
  refine ⟨(Nat.le_div_iff_mul_le g).mpr ?_,(Nat.div_lt_iff_lt_mul g).mpr ?_,?_,?_⟩
  · linarith only [Nat.mul_le_mul_right p z]
  · rw [pow_succ] at w
    linarith only [Nat.mul_lt_mul_of_pos_left w u]
  · have y := Nat.div_mul_le_self (x*p) (d*2^e)
    linarith only [y]
  have y := Nat.lt_mul_div_succ (x*p) g
  linarith only [y]

theorem small (v₀ : v ≤ 196) (k : Bound v U a) : U.a.natAbs^2 ≤ 2^64 := by
  have p := k.slot.positive
  have m : (v:ℤ)≤196 := by omega
  have w : U.a ≤ 240000 := by
    have f := k.hi
    unfold maxA at f
    linarith only [f,m,pow_le_pow_left₀ (Int.natCast_nonneg v) m 2]
  exact (Nat.pow_le_pow_left (by omega : U.a.natAbs ≤ 240000) 2).trans (by decide +kernel)

theorem label (v₀ : v ≤ 196) (k : Bound v U a) (q : 0<p) (l : 0<s) :
    ∃ e i : ℕ, tag p s U.a=p*e+i ∧ p ≤ i ∧ i<2*p ∧
      (i:ℤ)*2^e*U.a^2 ≤ (p:ℤ)*2^64*s^3 ∧
      (p:ℤ)*2^64*s^3 < (i+1:ℤ)*2^e*U.a^2 := by
  have x : 0<U.a.natAbs^2 := by have := k.slot.positive;positivity
  have m : U.a.natAbs^2 ≤ s^3 <<< 64 := by
    rw [Nat.shiftLeft_eq]
    exact (small v₀ k).trans (le_mul_of_one_le_left (by decide) (one_le_pow₀ l))
  obtain ⟨g,w,h,r⟩ := valid q x m
  refine ⟨_,_,rfl,g,w,?_,?_⟩
  · rw [show (p:ℤ)*2^64*s^3=(p:ℤ)*(s^3*2^64) by ring,← sq_abs U.a,← Int.natCast_natAbs]
    simp only [Nat.shiftLeft_eq (s^3)] at h ⊢
    exact_mod_cast h
  rw [show (p:ℤ)*2^64*s^3=(p:ℤ)*(s^3*2^64) by ring,← sq_abs U.a,← Int.natCast_natAbs]
  simp only [Nat.shiftLeft_eq (s^3)] at r ⊢
  exact_mod_cast r

end
end A366724.Rhea
#print axioms A366724.Rhea.valid
#print axioms A366724.Rhea.small
#print axioms A366724.Rhea.label
end

/- RheaNear -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x d e f : ℕ} {a b c t : ℤ} {U V : Piece}

theorem different (g : v ≤ 196) (u : Bound v U a) (w : Bound v V b)
    (z : 0<p) (en : (2*(p:ℤ)+1)*fee3 v ≤ start v)
    (k : 0<s) (l : 0<r)
    (h : close v ⟨s,U.a,U.b⟩ ⟨r,V.a,V.b⟩) :
    tag p s U.a+2 > tag p r V.a := by
  by_contra! g₀
  obtain ⟨e,i,g₁,i₁,i₂,_,x⟩ := label g u z k
  obtain ⟨f,j,g₂,j₁,j₂,y,_⟩ := label g w z l
  rw [g₁,g₂] at g₀
  have a₀ := u.slot.positive
  have b₀ := w.slot.positive
  let X := (s:ℤ)^3*V.a^2
  let Y := (r:ℤ)^3*U.a^2
  have d : (2*(p:ℤ)+1)*X < 2*p*Y := by
    apply away (e:=e) (f:=f) (i:=i) (j:=j) (m:=U.a^2) (n:=V.a^2) (U:=(p:ℤ)*2^64)
      (by omega) (by omega) (by omega) (by omega) (by omega)
      (by exact_mod_cast g₀) (by positivity) (by positivity) (by positivity)
    · unfold X
      linarith only [mul_lt_mul_of_pos_right x (sq_pos_of_pos b₀)]
    unfold Y
    linarith only [mul_le_mul_of_nonneg_right y (sq_nonneg U.a)]
  apply spread (by omega : (1:ℤ) ≤ p) (by unfold fee3;positivity : 0 < fee3 v)
    en (by unfold X;positivity) d
  simp only [close,Key.num,Key.den,if_neg a₀.ne',if_neg b₀.ne'] at h
  exact h

theorem pair (g : v ≤ 196) (u : Bound v U a) (w : Bound v V b)
    (z : 0<p) (en : (2*(p:ℤ)+1)*fee3 v ≤ start v)
    (k : 0<s) (l : 0<r)
    (h : close v ⟨s,U.a,U.b⟩ ⟨r,V.a,V.b⟩) :
    tag p s U.a ≤ tag p r V.a+1 ∧ tag p r V.a ≤ tag p s U.a+1 := by
  have t := different g u w z en k l h
  have h' : close v ⟨r,V.a,V.b⟩ ⟨s,U.a,U.b⟩ := by
    unfold close
    rw [abs_sub_comm,max_comm]
    exact h
  have j := different g w u z en l k h'
  omega

end
end A366724.Rhea
#print axioms A366724.Rhea.different
#print axioms A366724.Rhea.pair
end

/- RheaDense -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x d e f : ℕ} {a b c t : ℤ} {U V : Piece}

def dense (v r : ℕ) :=
  decide (144*(start v:ℤ) ≤ 2*fee3 v*(r:ℤ)^3*maxA v^2)

theorem allows (g : dense v r=true) : eligible v r=true := by
  exact decide_eq_true ((by have := Int.natCast_nonneg (start v);omega :
    (start v:ℤ) ≤ 144*(start v)).trans (of_decide_eq_true g))

theorem more (g : dense v r=true) (q : r ≤ s) : dense v s=true := by
  have w := of_decide_eq_true g
  have t : 0 ≤ fee3 v := by unfold fee3;positivity
  apply decide_eq_true
  apply w.trans
  gcongr

theorem divisible (u : U ∈ items v) : 12 ∣ U.a := by
  obtain ⟨j,_,w⟩ := List.mem_flatMap.mp u
  obtain ⟨r,_,rfl⟩ := List.mem_map.mp w
  simp only [cell,gain]
  have d : (2:ℤ) ∣ ((j+1:ℕ):ℤ)*(((j+1:ℕ):ℤ)-1) := by
    let t : ℤ := (j+1:ℕ)
    change 2 ∣ t*(t-1)
    rcases show 2 ∣ t ∨ 2 ∣ t-1 by omega with k|k
    · exact dvd_mul_of_dvd_left k _
    exact dvd_mul_of_dvd_right k _
  obtain ⟨k,h⟩ := d
  exact ⟨4+k+r,by linear_combination 6*h⟩

theorem multiple (u : U ∈ items v) (w : V ∈ items v)
    (g : lead r s U.a V.a≠0) : 144 ≤ |(r:ℤ)^3*U.a^2-(s:ℤ)^3*V.a^2| := by
  obtain ⟨i,h⟩ := divisible u
  obtain ⟨j,k⟩ := divisible w
  apply Int.le_of_dvd (abs_pos.mpr g)
  have z : (144:ℤ) ∣ lead r s U.a V.a := by
    rw [lead,h,k]
    exact ⟨(r:ℤ)^3*i^2-(s:ℤ)^3*j^2,by ring⟩
  rw [← Int.natCast_natAbs]
  exact Int.dvd_natAbs.mpr z

theorem lower {X Y K T : ℤ} (u : 0 ≤ X) (t : 0 < T) (w : 2*T<K)
    (d : 144 ≤ |X-Y|) (f : K* |X-Y| ≤ T*max X Y) : 144*K ≤ 2*T*X := by
  have k : 0<K := by omega
  have g := mul_le_mul_of_nonneg_left d k.le
  by_cases b : Y≤2*X
  · linarith only [g,f,mul_le_mul_of_nonneg_left (max_le (show X ≤ 2*X by omega) b) t.le]
  have e : X≤Y := by omega
  rw [max_eq_right e,abs_of_nonpos (sub_nonpos.mpr e)] at f
  linarith only [f,mul_lt_mul_of_pos_right w (show 0<Y by omega),
    mul_lt_mul_of_pos_left (not_le.mp b) k]

theorem middle {X : ℤ} (g : 144 ≤ |(r:ℤ)^3*t^2-X|) (f : 0<t) (h : t ≤ maxA v)
    (w : (start v:ℤ)* |(r:ℤ)^3*t^2-X| ≤ fee3 v*max ((r:ℤ)^3*t^2) X) :
    dense v r=true := by
  have p : 0 < fee3 v := by unfold fee3;positivity
  apply decide_eq_true
  apply (lower (by positivity) p (start_fee v) g w).trans
  rw [← mul_assoc]
  gcongr

end
end A366724.Rhea
#print axioms A366724.Rhea.allows
#print axioms A366724.Rhea.more
#print axioms A366724.Rhea.divisible
#print axioms A366724.Rhea.multiple
#print axioms A366724.Rhea.lower
#print axioms A366724.Rhea.middle
end

/- RheaMask -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x y z a b t n m l e : ℕ} {U V : Piece} {P Q : Key}

structure Grid where
  scale : ℕ
  limit : ℕ
  width : ℕ
  bins : ℕ
  shift : ℕ

namespace Grid
def locate (g : Grid) (i : ℕ) := (i + (g.shift >>> ((i%g.bins)*8))%256)%g.width

def value (g : Grid) (t : Key) := tag g.scale t.r t.a

def mask (g : Grid) (t : Key) :=
  let x := g.value t
  ((1:ℕ) <<< g.locate x) ||| (1 <<< g.locate (x+1))

end Grid

def Sub (a b : ℕ) := ∀ i : ℕ, a.testBit i=true → b.testBit i=true
def Free (a b : ℕ) := ∀ i : ℕ, a.testBit i=true → b.testBit i=true → False

theorem left (a b : ℕ) : Sub a (a ||| b) := by
  intro i h
  rw [Nat.testBit_or,h,Bool.true_or]

theorem right (a b : ℕ) : Sub b (a ||| b) := by
  intro i h
  rw [Nat.testBit_or,h,Bool.or_true]

theorem clear (h : (a &&& b)=0) : Free a b := by
  intro i x y
  have k := congrArg (fun z : ℕ ↦ z.testBit i) h
  simp only [Nat.testBit_and,x,y] at k
  simp at k

theorem Free.symm (h : Free a b) : Free b a := fun i u v ↦ h i v u
theorem Free.restrict (f : Free a b) (h : Sub x a) (k : Sub y b) : Free x y :=
  fun i u v ↦ f i (h i u) (k i v)

variable {g : Grid} {L : List Key}

theorem collide (h : Free (g.mask P) (g.mask Q))
    (a : g.value P ≤ g.value Q+1) (b : g.value Q ≤ g.value P+1) : False := by
  have own (T : Key) (i : ℕ) (x : i=g.value T ∨ i=g.value T+1) :
      (g.mask T).testBit (g.locate i)=true := by
    simp only [Grid.mask,Nat.testBit_or,Nat.shiftLeft_eq,one_mul,Nat.testBit_two_pow]
    rcases x with rfl|rfl <;> simp
  exact h (g.locate (max (g.value P) (g.value Q))) (own P _ (by omega)) (own Q _ (by omega))

def collect (g : Grid) : List Key → ℕ → Option ℕ
  | [],t => some t
  | p::xs,t =>
    let w := g.mask p
    if t &&& w = 0 then collect g xs (t ||| w) else none

theorem seen (h : collect g L t=some z) :
    Sub t z ∧ ∀ P ∈ L, Sub (g.mask P) z ∧ Free t (g.mask P) := by
  induction L generalizing t with
  | nil =>
    simp only [collect,Option.some.injEq] at h
    subst t
    exact ⟨fun _ u ↦ u,by simp⟩
  | cons p l ih =>
    simp only [collect] at h
    split at h
    · rename_i u
      obtain ⟨s,k⟩ := ih h
      refine ⟨fun i v ↦ s i (left _ _ i v),?_⟩
      intro P e
      rcases List.mem_cons.mp e with rfl|m
      · exact ⟨fun i v ↦ s i (right _ _ i v),clear u⟩
      obtain ⟨a,b⟩ := k P m
      exact ⟨a,fun i v ↦ b i (left _ _ i v)⟩
    contradiction

theorem separated (h : collect g L t=some z) (p : P ∈ L) (q : Q ∈ L) (r : P.r ≠ Q.r) :
    Free (g.mask P) (g.mask Q) := by
  induction L generalizing t with
  | nil => simp at p
  | cons a xs ih =>
    simp only [collect] at h
    split at h
    · have s := (seen h).2
      rcases List.mem_cons.mp p with rfl|v <;> rcases List.mem_cons.mp q with rfl|w
      · exact (r rfl).elim
      · exact fun i u ↦ (s _ w).2 i (right _ _ i u)
      · exact Free.symm (fun i u ↦ (s _ v).2 i (right _ _ i u))
      exact ih h v w
    contradiction

end
end A366724.Rhea
#print axioms A366724.Rhea.clear
#print axioms A366724.Rhea.collide
#print axioms A366724.Rhea.seen
#print axioms A366724.Rhea.separated
end

/- RheaRows -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x y z a b t n m l e : ℕ} {U V : Piece} {P Q : Key}

variable {g : Grid} {A : List Piece} {data : List ℕ}

def Grid.fit (g : Grid) (v : ℕ) :=
  0 < g.scale ∧ (2*(g.scale:ℤ)+1)*fee3 v ≤ start v ∧
  0 < g.limit ∧ dense v (g.limit-1)=false

theorem floor (h : g.fit v) (u : dense v r=true) : g.limit ≤ r := by
  by_contra! e
  have k := more u (show r ≤ g.limit-1 by omega)
  rw [h.2.2.2] at k
  contradiction

def slots (v l n : ℕ) : List Piece :=
  (List.range n).flatMap fun i ↦ (List.range (l+i+1)).map (cell v (l+i+1))

def Wanted (v l n : ℕ) (U : Piece) (r : ℕ) :=
  (∃ j i : ℕ, l<j ∧ j ≤ l+n ∧ i<j ∧ cell v j i=U) ∧
    U.mass≠0 ∧ r ∣ U.mass ∧ dense v r=true

theorem spec (h : Wanted v l n U r) : U ∈ slots v l n := by
  obtain ⟨⟨j,i,a,b,c,rfl⟩,_⟩ := h
  have e : l+(j-l-1)+1=j := by omega
  exact List.mem_flatMap.mpr ⟨j-l-1,List.mem_range.mpr (by omega),by
    rw [e];exact List.mem_map.mpr ⟨i,List.mem_range.mpr c,rfl⟩⟩

theorem whole (i : U ∈ items v) (p : U.mass≠0)
    (q : r ∣ U.mass) (e : dense v r=true) : Wanted v 0 v U r := by
  obtain ⟨j,m,t⟩ := List.mem_flatMap.mp i
  obtain ⟨l,y,rfl⟩ := List.mem_map.mp t
  rw [List.mem_range] at m y
  exact ⟨⟨j+1,l,by omega,by omega,y,rfl⟩,p,q,e⟩

theorem cut (w : Wanted v l (n+m) U r) :
    Wanted v l n U r ∨ Wanted v (l+n) m U r := by
  obtain ⟨⟨j,i,a,b,c,t⟩,e⟩ := w
  rcases le_or_gt j (l+n) with p|p
  · exact .inl ⟨⟨j,i,a,p,c,t⟩,e⟩
  exact .inr ⟨⟨j,i,p,by omega,c,t⟩,e⟩

def group (g : Grid) (v l n : ℕ) :=
  (slots v l n).filter fun t ↦ decide (g.limit ≤ t.mass)

def list (limit : ℕ) : List Piece → List ℕ → List Key
  | t::ts,w::ws =>
    (((divs (unpack 56 w)).filter (fun j ↦ decide (limit ≤ j))).map fun j ↦
      ⟨j,t.a,t.b⟩) ++ list limit ts ws
  | _,_ => []

theorem contains (h : valid_list v A data=true) (i : U ∈ A) (z : U.mass≠0)
    (d : r ∣ U.mass) (k : dense v r=true) (w : x ≤ r) :
    Key.mk r U.a U.b ∈ list x A data := by
  induction A generalizing data with
  | nil => simp at i
  | cons t ts ih =>
    cases data with
    | nil => simp [valid_list] at h
    | cons q qs =>
      rw [valid_list,Bool.and_eq_true] at h
      rw [list,List.mem_append]
      rcases List.mem_cons.mp i with rfl|u
      · have t₁ := enough (allows k) (Nat.le_of_dvd (Nat.pos_of_ne_zero z) d)
        have b := h.1
        simp only [good,t₁,Bool.not_true,Bool.false_or] at b
        exact Or.inl (List.mem_map.mpr
          ⟨r,List.mem_filter.mpr ⟨picks b d,decide_eq_true w⟩,rfl⟩)
      exact Or.inr (ih h.2 u)

def frame (g : Grid) (v l n : ℕ) (data : List ℕ) :=
  list g.limit (group g v l n) (packed data)

def pass (g : Grid) (v l n : ℕ) (data : List ℕ) :=
  Rush.valid_list v (group g v l n) (packed data)

theorem marked (f : g.fit v) (p : pass g v l n data=true)
    (w : Wanted v l n U r) : Key.mk r U.a U.b ∈ frame g v l n data := by
  rw [pass,Rush.lists] at p
  have h := floor f w.2.2.2
  have z := Nat.le_of_dvd (Nat.pos_of_ne_zero w.2.1) w.2.2.1
  exact contains p (List.mem_filter.mpr ⟨spec w,decide_eq_true (h.trans z)⟩)
    w.2.1 w.2.2.1 w.2.2.2 h

end
end A366724.Rhea
#print axioms A366724.Rhea.floor
#print axioms A366724.Rhea.spec
#print axioms A366724.Rhea.whole
#print axioms A366724.Rhea.cut
#print axioms A366724.Rhea.contains
#print axioms A366724.Rhea.marked
end

/- RheaCover -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x y z a b t n m l e : ℕ} {U V : Piece} {P Q : Key}

variable {g : Grid} {A : List Piece} {data : List ℕ}

structure Block (g : Grid) (v l n z : ℕ) : Prop where
  into : ∀ {U r}, Wanted v l n U r → Sub (g.mask ⟨r,U.a,U.b⟩) z
  apart : ∀ {U r V s}, Wanted v l n U r → Wanted v l n V s → r ≠ s →
    Free (g.mask ⟨r,U.a,U.b⟩) (g.mask ⟨s,V.a,V.b⟩)

def run (g : Grid) (v l n : ℕ) (data : List ℕ) := collect g (frame g v l n data) 0

theorem row (f : g.fit v) (p : pass g v l n data=true)
    (h : run g v l n data=some z) : Block g v l n z := by
  unfold run at h
  refine ⟨fun w ↦ ((seen h).2 _ (marked f p w)).1,?_⟩
  intro U r V s t u d
  exact separated h (marked f p t) (marked f p u) d

theorem link (x₀ : Block g v l n x) (y₀ : Block g v (l+n) m y)
    (t : (x &&& y)=0) (e : (x ||| y)=z) : Block g v l (n+m) z := by
  subst z
  have h := clear t
  constructor
  · intro U r w i m
    rcases cut w with p|p
    · exact left _ _ i (x₀.into p i m)
    exact right _ _ i (y₀.into p i m)
  intro U r V s p q a
  rcases cut p with u|u <;> rcases cut q with t|t
  · exact x₀.apart u t a
  · exact h.restrict (x₀.into u) (y₀.into t)
  · exact h.symm.restrict (y₀.into u) (x₀.into t)
  exact y₀.apart u t a

def Done (v : ℕ) := ∃ g z, g.fit v ∧ Block g v 0 v z

theorem disjoint (ok : Done v) (bound : v ≤ 196)
    {X Y : ℤ} (u : Bound v U X) (w : Bound v V Y)
    (k : 0<s) (l : s<r)
    (c : s ∣ U.mass) (d : r ∣ V.mass) (a₀ : U.mass≠0) (b₀ : V.mass≠0)
    (ne : lead r s U.a V.a ≠ 0) (h : close v ⟨s,U.a,U.b⟩ ⟨r,V.a,V.b⟩) : False := by
  obtain ⟨g,t,f,z⟩ := ok
  obtain ⟨i,j⟩ := pair bound u w f.1 f.2.1 k (k.trans l) h
  have a := u.slot.positive
  have b := w.slot.positive
  have m := multiple u.mem w.mem ne
  simp only [close,Key.num,Key.den,if_neg a.ne',if_neg b.ne'] at h
  have es : dense v s=true := middle (by rw [abs_sub_comm];exact m) b w.hi h
  rw [abs_sub_comm,max_comm] at h
  have er : dense v r=true := middle m a u.hi h
  exact collide (z.apart (whole u.mem a₀ c es) (whole w.mem b₀ d er) l.ne) i j

end
end A366724.Rhea
#print axioms A366724.Rhea.row
#print axioms A366724.Rhea.link
#print axioms A366724.Rhea.disjoint
end
