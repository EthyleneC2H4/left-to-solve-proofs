import NettleSquareCore
import Mathlib.Algebra.Field.ZMod
import Mathlib.Tactic.FinCases

/- SorrelNode -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

def along (r : ZMod p) (x : ℚ) :=
  (x.num:ZMod p)=r*(x.den:ZMod p)

def singular (r : ZMod p) (R : (W d).Point) := R ≠ 0 ∧ along r (coord R)

structure Node (d : ℤ) (r : ZMod p) : Prop where
  one : (a d : ℤ) = (-3:ZMod p)*r^2
  two : (b d : ℤ) = (2:ZMod p)*r^3

theorem quadratic (h : P.X≠Q.X)
    (y₀ : y^2=rhs (d:ℚ) P.X) (t₀ : t^2=rhs (d:ℚ) Q.X)
    (k : U.X=step P.X y Q.X t) :
    bot P Q * U.u^2 - mid P Q * U.u * U.v + Yarrow.top P Q * U.v^2=0 := by
  obtain ⟨g,l⟩ := double_sign y₀ t₀ h
  rw [← k] at g l
  obtain ⟨i,j,v⟩ := Yarrow.clear P Q
  have s : (bot P Q:ℚ)*U.X^2 - (mid P Q:ℚ)*U.X + Yarrow.top P Q=0 := by
    rw [← i,← j,← v]
    linear_combination -((P.v:ℚ)^2*Q.v^2)*g+U.X*(P.v:ℚ)^2*Q.v^2*l
  apply Int.cast_injective (α:=ℚ)
  have z : (U.v:ℚ) ≠ 0 := by exact_mod_cast U.vp.ne'
  unfold Base.X at s
  push_cast
  field_simp at s
  linear_combination s

end
end A366724.Sorrel
#print axioms A366724.Sorrel.quadratic
end

/- SorrelSum -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem coord_nonzero {a b : ℤ} (c : IsCoprime a b)
    (h : (a:ZMod p)=r*b) : (b:ZMod p)≠0 := by
  obtain ⟨i,j,t⟩ := c
  have l := congrArg (Int.cast (R:=ZMod p)) t
  push_cast at l
  intro y
  rw [h,y] at l
  simp at l

theorem Node.force (e : Node d r) (f : (P.u:ZMod p)=r*P.v)
    (m : (Q.u:ZMod p)≠ r*Q.v)
    (h : bot P Q * U.u^2 - mid P Q * U.u * U.v + Yarrow.top P Q * U.v^2=0) :
    (U.u:ZMod p)=r*U.v := by
  have v := coord_nonzero P.cop f
  have z := congrArg (Int.cast (R:=ZMod p)) h
  unfold bot mid Yarrow.top at z
  push_cast at z
  rw [e.one,e.two,f] at z
  have w : (P.v:ZMod p)^2*((Q.u:ZMod p)-r*Q.v)^2*((U.u:ZMod p)-r*U.v)^2=0 := by
    linear_combination z
  have a₀ := mul_ne_zero (pow_ne_zero 2 v) (pow_ne_zero 2 (sub_ne_zero.mpr m))
  have y := (mul_eq_zero.mp w).resolve_left a₀
  exact sub_eq_zero.mp (eq_zero_of_pow_eq_zero y)

theorem Node.sum (e : Node d r) (g : 480<d)
    (f : singular r R) (m : ¬singular r S) : singular r (R+S) := by
  by_cases z : S=0
  · simpa [z] using f
  obtain ⟨x,y,h,rfl⟩ := real_affine g f.1
  obtain ⟨u,t,b,rfl⟩ := real_affine g z
  have k : x≠u := by
    have v : along r x := f.2
    intro j
    apply m
    exact ⟨z,show along r u by rwa [← j]⟩
  have l := real_different_X g h b k
  obtain ⟨P,px,pu,pv⟩ := recover g f.1
  obtain ⟨Q,qx,qu,qv⟩ := recover g z
  obtain ⟨U,ux,uu,uv⟩ := recover g l
  change P.X=x at px
  change Q.X=u at qx
  rw [real_addition g h b k] at ux
  refine ⟨l,?_⟩
  unfold along
  rw [← uu,← Int.cast_natCast,← uv] 
  apply e.force (P:=P) (Q:=Q)
  · rw [pu,pv,Int.cast_natCast];exact f.2
  · rw [qu,qv,Int.cast_natCast]
    exact fun a ↦ m ⟨z,a⟩
  apply quadratic (y:=y) (t:=t)
  · rwa [px,qx]
  · rwa [px]
  · rwa [qx]
  rwa [px,qx]

end
end A366724.Sorrel
#print axioms A366724.Sorrel.coord_nonzero
#print axioms A366724.Sorrel.Node.force
#print axioms A366724.Sorrel.Node.sum
end

/- SorrelGroup -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

omit [Fact p.Prime] in
theorem away_neg (a : ¬singular r R) : ¬singular r (-R) := by
  intro e
  obtain ⟨n,h⟩ := e
  rw [coord_neg] at h
  exact a ⟨neg_ne_zero.mp n,h⟩

theorem Node.away (e : Node d r) (g : 480<d) (a : ¬singular r R)
    (b : ¬singular r S) : ¬singular r (R+S) := by
  intro h
  have i := e.sum g h (away_neg b)
  rw [add_neg_cancel_right] at i
  exact a i

def Node.group (e : Node d r) (g : 480<d) : AddSubgroup (W d).Point where
  carrier := {R | ¬ singular r R}
  zero_mem' := fun t ↦ t.1 rfl
  add_mem' := e.away g
  neg_mem' := away_neg

theorem Node.mul_away (e : Node d r) (g : 480<d) (a : ¬singular r R)
    (i : ℤ) : ¬singular r (i • R) :=
  (e.group g).zsmul_mem (x:=R) a i

theorem Node.odd (e : Node d r) (g : 480<d) (a : singular r S)
    (c : ¬singular r (S+S)) (j : ℤ) : singular r ((j+j+1) • S) := by
  have f := e.sum g a (e.mul_away g c j)
  rw [zsmul_add,add_comm S] at f
  rwa [add_zsmul,add_zsmul,one_zsmul]

theorem Node.separate (e : Node d r) (g : 480<d) (x₀ : coord R<0)
    (a : ¬singular r R) (b : singular r S) (c : ¬singular r (S+S))
    (m n : ℤ) (h : m • R=n • S) : m=0 ∧ n=0 := by
  suffices y : ∀ k : ℕ, ∀ i j : ℤ, i.natAbs+j.natAbs≤k → i • R=j • S → i=0 ∧ j=0 from
    y _ m n le_rfl h
  intro k
  induction k with
  | zero => intro i j u _;omega
  | succ k ih =>
    intro i j v t
    obtain ⟨u,rfl|rfl⟩ := parity j
    · obtain ⟨l,rfl|rfl⟩ := parity i
      · rw [add_zsmul,add_zsmul] at t
        have w : l • R-u • S=0 := real_no_two g (by
          rw [show l • R-u • S+(l • R-u • S)=(l • R+l • R)-(u • S+u • S) by abel,
            t,sub_self])
        obtain ⟨f,h⟩ := ih l u (by omega) (sub_eq_zero.mp w)
        omega
      rw [add_zsmul,add_zsmul,one_zsmul,add_zsmul] at t
      apply (x₀.not_ge (right_side g ?_)).elim
      refine ⟨u • S-l • R,?_⟩
      rw [show u • S-l • R+(u • S-l • R)=(u • S+u • S)-(l • R+l • R) by abel,← t]
      abel
    exact (e.mul_away g a i (t.symm ▸ e.odd g b c u)).elim

theorem Node.free (e : Node d r) (g : 480<d) (x₀ : coord R<0)
    (a : ¬singular r R) (b : singular r S) (c : ¬singular r (S+S)) :
    LinearIndependent ℤ ![R,S] := by
  apply LinearIndependent.pair_iff.mpr
  intro i j t
  have y := e.separate g x₀ a b c i (-j) (by
    rw [neg_zsmul];exact eq_neg_of_add_eq_zero_left t)
  exact ⟨y.1,neg_eq_zero.mp y.2⟩

end
end A366724.Sorrel
#print axioms A366724.Sorrel.away_neg
#print axioms A366724.Sorrel.Node.away
#print axioms A366724.Sorrel.Node.mul_away
#print axioms A366724.Sorrel.Node.odd
#print axioms A366724.Sorrel.Node.separate
#print axioms A366724.Sorrel.Node.free
end

/- SorrelMarked -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

def mark (d : ℤ) :=
  51076*d^6 - 5308740*d^4 - 8398080*d^3 + 177182721*d^2 + 219189888*d + 17670846276

omit [Fact p.Prime] in
theorem slope (g : 480<d) (h : Yarrow.dup d x (tx d)) :
    (↑(36*(28*d^2-783)^2:ℤ):ℚ)*(x-29)=(mark d:ℚ) := by
  have q : (d:ℚ)≠0 := by exact_mod_cast (show d≠0 by omega)
  apply mul_left_cancel₀ (pow_ne_zero 2 q)
  unfold Yarrow.dup tx rhs a b at h
  unfold mark
  push_cast at h ⊢
  linear_combination 6561*h

omit [Fact p.Prime] in
theorem reduced (h : (u:ℚ)*(x-29)=j) :
    u*(x.num-29*(x.den:ℤ))=j*(x.den:ℤ) := by
  have n : (x.den:ℚ) ≠ 0 := by exact_mod_cast x.den_nz
  have k := (div_eq_iff n).mp x.num_div_den
  apply Int.cast_injective (α:=ℚ)
  push_cast
  rw [k]
  linear_combination (x.den:ℚ)*h

theorem modular (h : (u:ℚ)*(x-29)=j) :
    (u:ZMod p)*(x.num-29*(x.den:ZMod p))=(j:ZMod p)*x.den := by
  have q := congrArg (Int.cast (R:=ZMod p)) (reduced h)
  push_cast at q
  exact q

theorem marked (h : (u:ℚ)*(x-29)=j) (e : along (29:ZMod p) x) : (j:ZMod p)=0 := by
  have q := modular (p:=p) h
  have s := coord_nonzero (prim x) (r:=(29:ZMod p)) (by rw [Int.cast_natCast];exact e)
  rw [Int.cast_natCast] at s
  unfold along at e
  rw [e,sub_self,mul_zero] at q
  exact (mul_eq_zero.mp q.symm).resolve_right s

theorem mark_at (h : (d:ZMod p)=0) (k : (2693316:ZMod p) ≠ 0) :
    (mark d:ZMod p) ≠ 0 := by
  have n : (3:ZMod p) ≠ 0 := fun e ↦ k (by
    rw [show (2693316:ZMod p)=3*897772 by ring,e,zero_mul])
  have g : (mark d:ZMod p)=2693316*3^8 := by
    unfold mark
    push_cast
    rw [h]
    ring
  rw [g]
  exact mul_ne_zero k (pow_ne_zero _ n)

end
end A366724.Sorrel
#print axioms A366724.Sorrel.slope
#print axioms A366724.Sorrel.reduced
#print axioms A366724.Sorrel.modular
#print axioms A366724.Sorrel.marked
#print axioms A366724.Sorrel.mark_at
end

/- SorrelTwo -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

theorem node29 (e : (d:ZMod p)=0) : Node d (29:ZMod p) := by
  constructor <;> simp only [Hinge.a,Hinge.b] <;> push_cast <;> rw [e] <;> ring

theorem fixed_singular (g : 480<d) (e : (d:ZMod p)=0) (k : (2693316:ZMod p)≠0) :
    singular (29:ZMod p) (real_pt g (fixed_on d)) := by
  refine ⟨Point.some_ne_zero _,?_⟩
  change along (29:ZMod p) (tx d)
  have n : (3:ZMod p) ≠ 0 := fun y ↦ k (by
    rw [show (2693316:ZMod p)=3*897772 by ring,y,zero_mul])
  have j : ((9:ℤ):ZMod p) ≠ 0 := by
    rw [Int.cast_ofNat,show (9:ZMod p)=3^2 by ring]
    exact pow_ne_zero 2 n
  have b : ((9:ℤ):ℚ)*(tx d-29)=↑(-8*d^2:ℤ) := by
    unfold tx
    push_cast
    ring
  have w := modular (p:=p) b
  rw [Int.cast_mul,Int.cast_pow,e,zero_pow (by decide),mul_zero,zero_mul] at w
  exact sub_eq_zero.mp ((mul_eq_zero.mp w).resolve_left j)

theorem fixed_even (g : 480<d) (e : (d:ZMod p)=0) (k : (2693316:ZMod p)≠0) :
    ¬singular (29:ZMod p) (real_pt g (fixed_on d)+real_pt g (fixed_on d)) := by
  intro h
  exact mark_at e k (marked (slope g (real_twice g (fixed_on d))) h.2)

theorem moving {v : ℤ} (e : (d:ZMod p)=0) (k : (2693316:ZMod p)≠0)
    (w : (u:ZMod p)≠0) (t : coord R=(moved d u v:ℚ)) :
    ¬singular (29:ZMod p) R := by
  have a : (6:ZMod p)≠0 := fun y ↦ k (by
    rw [show (2693316:ZMod p)=6*448886 by ring,y,zero_mul])
  intro h
  have f := h.2
  rw [t] at f
  rw [along,Rat.num_intCast,Rat.den_intCast,Nat.cast_one,mul_one] at f
  unfold moved Sable.shift Fork.M Fork.Z at f
  push_cast at f
  rw [e] at f
  apply (mul_ne_zero a (pow_ne_zero 2 w))
  linear_combination -f

end
end A366724.Sorrel
#print axioms A366724.Sorrel.node29
#print axioms A366724.Sorrel.fixed_singular
#print axioms A366724.Sorrel.fixed_even
#print axioms A366724.Sorrel.moving
end

/- SorrelTwin -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}
variable [Fact p.Prime]

/- The affine coordinates and two height bounds follow Nettle.based. -/
theorem forced {a : ℤ} (g : 480<d) (i : 0<u) (f : Fork.AP a u d 1)
    (hd : (d:ZMod p)=0) (hk : (2693316:ZMod p)≠0) (hu : (u:ZMod p)≠0) :
    Twin d := by
  have d₀ : 0<d := by omega
  have m := Sable.equation f
  obtain ⟨z,b⟩ := Sable.div_d m
  obtain ⟨j,t⟩ := Hinge.surface m b d₀
  have v := positive_index (by omega) (by unfold Fork.M;positivity) m
  rw [t] at v
  let x := moved d u a
  have p : (z:ℚ)^2=rhs (d:ℚ) (x:ℚ) := by
    change z^2=rhs d x at j
    unfold rhs Hinge.a Hinge.b at j ⊢
    exact_mod_cast j
  let P := real_pt g p
  let T := real_pt g (fixed_on d)
  have n : P≠0 := Point.some_ne_zero _
  have q : T≠0 := Point.some_ne_zero _
  have e : 9*x<261-8*d^2 := by unfold J at v;unfold x moved;linarith only [v]
  have l : coord P < coord T := by
    change (x:ℚ) < ((261-8*d^2:ℤ):ℚ)/9
    rw [lt_div_iff₀ (by norm_num),mul_comm];exact_mod_cast e
  have w : coord T < 0 := by
    change ((261-8*d^2:ℤ):ℚ)/9 < 0
    rw [div_lt_iff₀ (by norm_num),zero_mul]
    exact_mod_cast (show 261-8*d^2<0 by linarith only [pow_le_pow_left₀ (by decide) g.le 2])
  have k : ht P < 3*d^2 := by
    have t := bounded g n (i:=x) (j:=1) (by decide) (by norm_num;rfl)
    linarith only [t,e,pow_le_pow_left₀ (by decide) g.le 2]
  have h : ht T ≤ 261+19*d^2 := by
    have t := bounded g q (i:=261-8*d^2) (j:=9) (by decide) (by
      rw [show ((9:ℤ):ℚ)=9 by norm_num];rfl)
    linarith only [t]
  refine ⟨P,T,rfl,⟨x,rfl,e⟩,k,h,?_⟩
  exact (node29 hd).free g (l.trans w) (moving (v:=a) hd hk hu rfl)
    (fixed_singular g hd hk) (fixed_even g hd hk)

end
end A366724.Sorrel
#print axioms A366724.Sorrel.forced
end

/- SorrelSupport -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

def Support (v g : ℤ) := ∀ p : ℕ, p.Prime → (p:ℤ)∣v → (p:ℤ)∣2693316*g

theorem prime_factor {a v g : ℤ} (i : 0<u) (k : 0<g) (h : 480<g*v)
    (c : IsCoprime u v) (f : Fork.AP a u v g) (r : p.Prime) (l : (p:ℤ)∣v)
    (g₀ : ¬(p:ℤ)∣2693316*g) : Twin (g*v) := by
  have w : (v:ZMod p)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr l
  have y : ((2693316*g:ℤ):ZMod p)≠0 :=
    mt (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp g₀
  rw [Int.cast_mul,Int.cast_ofNat] at y
  have u₀ : (u:ZMod p)≠0 := by
    intro z
    obtain ⟨x,s,h⟩ := c
    have b := congrArg (Int.cast (R:=ZMod p)) h
    push_cast at b
    rw [z,w,mul_zero,mul_zero,add_zero] at b
    exact r.one_lt.not_ge (Nat.le_of_dvd (by decide)
      ((ZMod.natCast_eq_zero_iff 1 p).mp (by rw [Nat.cast_one,b])))
  have : Fact p.Prime := ⟨r⟩
  exact forced (p:=p) h (mul_pos k i) (Sable.rescale f)
    (by rw [Int.cast_mul,w,mul_zero]) (left_ne_zero_of_mul y)
      (by rw [Int.cast_mul];exact mul_ne_zero (right_ne_zero_of_mul y) u₀)

def condition (a u v g : ℤ) := Twin (g*v) ∨
    (Heavy (g*v) ∧ allowed (g*v) a (g*u) ∧ Preimage (g*v) (chord (g*v) (g*u) a) ∧
      factorable (g*v) g ∧ Support v g)

theorem combined {a v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (c : IsCoprime u v) (e : Fork.AP a u v g) :
    480 < g*v ∧ condition a u v g := by
  obtain ⟨q,x⟩ := Nettle.combined f i j k l c e
  refine ⟨q,?_⟩
  by_cases t : Twin (g*v)
  · exact .inl t
  obtain ⟨z,w,y,b⟩ := x.resolve_left t
  exact .inr ⟨z,w,y,b,fun _ r h ↦ Classical.byContradiction fun m ↦ t (prime_factor i k q c e r h m)⟩

end
end A366724.Sorrel
#print axioms A366724.Sorrel.prime_factor
#print axioms A366724.Sorrel.combined
end
