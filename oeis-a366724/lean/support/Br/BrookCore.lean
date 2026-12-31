import TwigApplied
import TwigFactors
import HavenFinal

/- BrookTable -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

def chosen : Lilac.Form := ⟨1,-5,10,6,1,-12,12,0,72,-42,-6,288,2,-1,48,-2,5,1⟩

theorem member : chosen∈Lilac.forms := by decide +kernel

def target (d x y : ℕ) :=
  (d=11 ∧ x%96=49 ∧ y%576=503) ∨ (d=19 ∧ x%288=17 ∧ y%192=55)

instance (d x y : ℕ) : Decidable (target d x y) := by unfold target;infer_instance

def compare (d x y : ℕ) :=
  R (y:ℤ)%576 != (2*R (x:ℤ))%576 ||
  slot d 1 x &&& slot d 2 y == 0 ||
  !(roll 24 (2*d) ((y:ℤ)-x) && roll 576 6 (arc x y)) ||
  !(Lilac.predict 24 d 1 x chosen*Lilac.predict 24 d 2 y chosen != -1) ||
  decide (target d x y)

def scan (d : ℕ) :=
  (pool d 1).all fun x ↦ (pool d 2).all (compare d x)

set_option maxRecDepth 34000 in
set_option maxHeartbeats 5500000 in
theorem first : scan 11=true := by decide +kernel

set_option maxRecDepth 34000 in
set_option maxHeartbeats 5500000 in
theorem second : scan 19=true := by decide +kernel

end
end A366724.Brook
#print axioms A366724.Brook.member
#print axioms A366724.Brook.first
#print axioms A366724.Brook.second
end

/- BrookRead -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

theorem readout (l : 100≤b) (f : Jade.hit b c w) (o : Odd d) (p : d%3≠0)
    (h : w=z^2*(1*d)) (u : arc b c=↑(6*j^2:ℕ)) (m : c-b=2*d*i^2)
    (q : scan (d%24)=true) : target (d%24) b c := by
  have g : 10≤b := by omega
  have a : (1:ℕ) ∈ units := by decide
  have V : d∣c-b := by rw [m];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _
  have e : R (b:ℤ)=24*↑(1:ℕ)*d*z^2 := by rw [f.2.2.1,h];push_cast;ring
  have t : R (c:ℤ)=24*↑(2:ℕ)*d*z^2 := by rw [f.2.2.2,h];push_cast;ring
  have chk := List.all_eq_true.mp (List.all_eq_true.mp q _ (pool_mem e)) _ (pool_mem t)
  have z₀ := place f (cm b 576) (cm c 576)
  rw [Nat.cast_ofNat] at z₀
  have z₁ := shared g f h a o p V
  have z₂ := (Bool.and_eq_true_iff.mp (finer_ok g o p a f h u m)).1
  have z₃ := (Lilac.apply_rules l f h a o p 24 (by decide)).2.2 V
  have z₄ := List.all_eq_true.mp z₃ chosen member
  change (Lilac.predict 24 d 1 (↑(b%576:ℕ)) chosen*
    Lilac.predict 24 d 2 (↑(c%576:ℕ)) chosen != -1)=true at z₄
  have y (k : ℕ) (x : ℤ) :
      Lilac.predict 24 (d%24) k x chosen=Lilac.predict 24 d k x chosen := by
    unfold Lilac.predict;rw [Nat.mod_mod]
  unfold compare at chk
  change slot (d%24) 1 (b%576) &&& slot (d%24) 2 (c%576) ≠ 0 at z₁
  rw [z₀,bne_self_eq_false,beq_eq_false_iff_ne.mpr z₁,z₂,y,y,z₄] at chk
  simp only [Bool.not_true,Bool.false_or,decide_eq_true_eq] at chk
  unfold target at chk ⊢
  omega

end
end A366724.Brook
#print axioms A366724.Brook.readout
end

/- BrookLocate -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

def case6 (b c n : ℕ) := target (n%24) b c ∧ b%32=17 ∧ c%32=23 ∧
    Nat.Coprime 6 b ∧ Nat.Coprime 6 c ∧ n%8=3 ∧ ∃ i : ℕ, c-b=2*n*i^2

theorem locate (l : 100≤b) (f : Jade.hit b c w) (u : arc b c=↑(6*j^2:ℕ))
    (e : w=z^2*n) (s : Squarefree n) : case6 b c n := by
  obtain ⟨v,i,_,_,m,sf⟩ := Nat.sq_mul_squarefree_of_pos (Nat.sub_pos_of_lt f.2.1)
  obtain ⟨k,d,q,r,sd,o,p⟩ := Cairn.part sf
  rw [r,mul_comm (i^2)] at m
  have g : 6∈units := by decide
  have a := impose Haven.complete (by omega) o p sd g q f u m.symm
  unfold profile at a
  have k₁ : k=2 := by omega
  subst k
  have b₀ : scale 6 2=1 := by decide +kernel
  rw [b₀] at a
  obtain ⟨j,h⟩ := shape f g (show 2∈units by decide) o p sd u m.symm
  rw [b₀] at h
  have y : n=d := by
    have v : 0<z := by
      by_contra! v
      have : z=0 := by omega
      rw [this,zero_pow (by decide),zero_mul] at e
      exact Jade.no_five f (by rw [e];exact dvd_zero _)
    exact unique_sf v s sd (by rw [one_mul] at h;exact e.symm.trans h)
  subst n
  have g : d%24=11 ∨ d%24=19 := by rw [Nat.odd_iff] at o;omega
  have k := readout l f o p h u m.symm
    (by rcases g with t|t;rw [t];exact first;rw [t];exact second)
  have t := k
  unfold target at t
  refine ⟨k,by omega,by omega,Haven.clean (Nat.odd_iff.mpr (by omega)) (by omega),
    Haven.clean (Nat.odd_iff.mpr (by omega)) (by omega),by omega,i,m.symm⟩

end
end A366724.Brook
#print axioms A366724.Brook.locate
end

/- BrookField -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

theorem four_values {K : Type} [Field K] (x : K) (h : R x=2*R (0:K)) :
    x= -1 ∨ x= -6 ∨ x^2-5*x+16=0 := by
  have t : (x+1)*(x+6)*(x^2-5*x+16)=0 := by unfold R at h;linear_combination h
  rw [mul_eq_zero,mul_eq_zero] at t
  rcases t with (q|q)|q
  · exact .inl (eq_neg_of_add_eq_zero_left q)
  · exact .inr (.inl (eq_neg_of_add_eq_zero_left q))
  exact .inr (.inr q)

theorem classes {K : Type} [Field K] (p : (2:K)≠0) (q : (3:K)≠0)
    (x y : K) (h : R x=2*R (0:K)) (w : chord (0+x+1) (x-0)=6*y^2) :
    IsSquare (2:K) ∨ IsSquare (3:K) ∨ (IsSquare (6:K) ∧ IsSquare (-39:K)) := by
  rcases four_values x h with t|t|t
  · subst x
    unfold chord slope at w
    left
    refine ⟨y/(2:K)^2,?_⟩
    rw [←sq,div_pow,eq_div_iff (pow_ne_zero 2 (pow_ne_zero 2 p))]
    apply mul_left_cancel₀ (show (6:K)≠0 from by rw [show (6:K)=2*3 by ring];exact mul_ne_zero p q)
    linear_combination w
  · subst x
    unfold chord slope at w
    right;left
    refine ⟨4/y,?_⟩
    have s : y≠0 := by
      intro e;rw [e] at w
      apply pow_ne_zero 5 p
      linear_combination w
    rw [←sq,div_pow,eq_div_iff (pow_ne_zero 2 s)]
    apply mul_left_cancel₀ p
    linear_combination -w
  right;right
  have s : x-1≠0 := by
    intro e
    rw [sub_eq_zero.mp e] at t
    apply mul_ne_zero (pow_ne_zero 2 p) q
    linear_combination t
  have i : (6:K)*y^2=(2*(x-1))^2 := by
    unfold chord slope at w
    linear_combination -w+2*(x+5)*t
  have z : y≠0 := by
    intro a
    apply pow_ne_zero 2 (mul_ne_zero p s)
    rw [←i,a];ring
  constructor
  · refine ⟨2*(x-1)/y,?_⟩
    rw [←sq,div_pow,eq_div_iff (pow_ne_zero 2 z)]
    exact i
  refine ⟨2*x-5,?_⟩
  linear_combination -4*t

end
end A366724.Brook
#print axioms A366724.Brook.four_values
#print axioms A366724.Brook.classes
end

/- BrookSymbol -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

def barred : List ℕ := [19,29,53,67,77,101,115,163,173,187,269,307]

set_option maxRecDepth 8000 in
theorem charter : ∀ r ∈ barred, result 2 r= -1 ∧ result 3 r= -1 ∧ result (-39) r= -1 := by
  decide +kernel

theorem lift_symbol {q : ℤ} (o : Odd p) (h : 4*q.natAbs∣312) (s : result q (p%312)= -1) :
    ¬IsSquare (q:ZMod p) := by
  have e : Odd (p%312) := Nat.odd_iff.mpr (by rw [Nat.odd_iff] at o;omega)
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one
  have u : jacobiSym q (p%312)= -1 := by rw [result_eq e (by omega : result q (p%312)≠0)] at s;exact s
  rwa [jacobiSym.mod_right q o,← Nat.mod_mod_of_dvd p h,← jacobiSym.mod_right q e]

theorem restriction (f : Jade.hit b c w) (u : arc b c=↑(6*j^2:ℕ)) (y : 3<p)
    (h : p.Prime) (g : p∣b) : p%312∉barred := by
  intro t
  let : Fact p.Prime := ⟨h⟩
  have z : (b:ZMod p)=0 := (ZMod.natCast_eq_zero_iff _ _).mpr g
  have a : R (c:ZMod p)=2*R (0:ZMod p) := by
    have l : R (c:ℤ)=2*R (b:ℤ) := by rw [f.2.2.2,f.2.2.1];ring
    have v := congrArg (Int.cast (R:=ZMod p)) l
    unfold R at v ⊢
    push_cast at v;rw [z] at v;exact v
  have i : chord (0+(c:ZMod p)+1) (c-0)=6*(j:ZMod p)^2 := by
    unfold arc at u
    have v := congrArg (Int.cast (R:=ZMod p)) u
    unfold chord slope at v ⊢
    push_cast at v;rw [z] at v;exact v
  have yn : (2:ZMod p)≠0 := by
    intro l
    have d : p∣2 := (ZMod.natCast_eq_zero_iff 2 p).mp (by simpa using l)
    have := Nat.le_of_dvd (by decide) d;omega
  have yn' : (3:ZMod p)≠0 := by
    intro l
    have d : p∣3 := (ZMod.natCast_eq_zero_iff 3 p).mp (by simpa using l)
    have := Nat.le_of_dvd (by decide) d;omega
  obtain ⟨r,s,v⟩ := charter _ t
  have o := h.odd_of_ne_two (by omega)
  have h₁ := lift_symbol o (by decide) r
  have h₂ := lift_symbol o (by decide) s
  have h₃ := lift_symbol o (by decide) v
  push_cast at h₁ h₂ h₃
  rcases classes yn yn' _ _ a i with p|p|⟨_,p⟩
  · exact h₁ p
  · exact h₂ p
  exact h₃ p

end
end A366724.Brook
#print axioms A366724.Brook.charter
#print axioms A366724.Brook.lift_symbol
#print axioms A366724.Brook.restriction
end

/- BrookPrime -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

def F (b c : ℕ) := b.gcd (c+1)
def L (b c : ℕ) := b.gcd (c+6)
def Q (b c : ℕ) := b.gcd ((c:ℤ)^2-5*c+16).natAbs

theorem toF (y : p ∣ F b c) : (c:ZMod p) = -1 := by
  have v := (ZMod.natCast_eq_zero_iff (c+1) p).mpr (y.trans (Nat.gcd_dvd_right _ _))
  rw [Nat.cast_add,Nat.cast_one] at v
  exact eq_neg_of_add_eq_zero_left v

theorem toL (y : p ∣ L b c) : (c:ZMod p) = -6 := by
  have v := (ZMod.natCast_eq_zero_iff (c+6) p).mpr (y.trans (Nat.gcd_dvd_right _ _))
  rw [Nat.cast_add,Nat.cast_ofNat] at v
  exact eq_neg_of_add_eq_zero_left v

theorem toQ (y : p ∣ Q b c) : (c:ZMod p)^2-5*c+16=0 := by
  have v : (p:ℤ)∣(c:ℤ)^2-5*c+16 := Int.natAbs_dvd_natAbs.mp (by
    rw [Int.natAbs_natCast]
    exact y.trans (Nat.gcd_dvd_right _ _))
  have t := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr v
  push_cast at t;exact t

theorem reduce (d : p∣b) (u : arc b c=↑(6*j^2:ℕ)) :
    chord (0+(c:ZMod p)+1) (c-0)=6*(j:ZMod p)^2 := by
  have z := (ZMod.natCast_eq_zero_iff _ _).mpr d
  unfold arc at u
  have v := congrArg (Int.cast (R:=ZMod p)) u
  unfold chord slope at v ⊢
  push_cast at v;rw [z] at v;exact v

theorem coprime (o : Odd b) (u : arc b c=↑(6*j^2:ℕ)) :
    (F b c).Coprime (L b c) ∧ (F b c).Coprime (Q b c) ∧
    (L b c).Coprime (Q b c) := by
  have r : ¬ 2 ∣ b := by rw [Nat.odd_iff] at o;omega
  have i (p : ℕ) (t : p.Prime) (m : p∣b) :
      ¬p∣2 := fun v ↦ r ((Nat.prime_dvd_prime_iff_eq t (by decide)).mp v ▸ m)
  refine ⟨Nat.coprime_of_dvd ?_, Nat.coprime_of_dvd ?_,Nat.coprime_of_dvd ?_⟩
  · intro p h a l
    have y : p∣5 := by
      have A := a.trans (Nat.gcd_dvd_right _ _)
      have B := l.trans (Nat.gcd_dvd_right _ _)
      change p∣c+1 at A;change p∣c+6 at B
      rw [show 5=c+6-(c+1) by omega];exact Nat.dvd_sub B A
    have z := (Nat.prime_dvd_prime_iff_eq h (by decide)).mp y
    subst p
    have t := reduce (a.trans (Nat.gcd_dvd_left _ _)) u
    rw [toF a] at t
    exact (show ∀ x : ZMod 5, chord (0+ -1+1) (-1-0)≠6*x^2 by decide +kernel) _ t
  · intro p h a l
    have m := a.trans (Nat.gcd_dvd_left _ _)
    have z := toQ l
    rw [toF a] at z
    have y : p∣22 := (ZMod.natCast_eq_zero_iff 22 p).mp (by push_cast;linear_combination z)
    have d := (h.dvd_or_dvd (show p∣2*11 from y)).resolve_left (i p h m)
    have := (Nat.prime_dvd_prime_iff_eq h (by decide)).mp d
    subst p
    have t := reduce m u
    rw [toF a] at t
    exact (show ∀ x : ZMod 11, chord (0+ -1+1) (-1-0)≠6*x^2 by decide +kernel) _ t
  intro p h a l
  have m := a.trans (Nat.gcd_dvd_left _ _)
  have z := toQ l
  rw [toL a] at z
  have y : p∣82 := (ZMod.natCast_eq_zero_iff 82 p).mp (by push_cast;linear_combination z)
  have d := (h.dvd_or_dvd (show p∣2*41 from y)).resolve_left (i p h m)
  have := (Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp d
  subst p
  have t := reduce m u
  rw [toL a] at t
  exact (show ∀ x : ZMod 41, chord (0+ -6+1) (-6-0)≠6*x^2 by decide +kernel) _ t

end
end A366724.Brook
#print axioms A366724.Brook.toF
#print axioms A366724.Brook.toL
#print axioms A366724.Brook.toQ
#print axioms A366724.Brook.reduce
#print axioms A366724.Brook.coprime
end

/- BrookExact -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

theorem product_rule (f : Jade.hit b c w) : b∣F b c*L b c*Q b c := by
  have e := f.2.2.1
  have v := f.2.2.2
  have z : (b:ℤ) ∣ ((c:ℤ)+1)*(c+6)*((c:ℤ)^2-5*c+16) := by
    unfold R at e v
    refine ⟨2*((b:ℤ)^3+2*(b:ℤ)^2-13*b+82),?_⟩
    linear_combination v-2*e
  have y : b ∣ (c+1)*(c+6)*((c:ℤ)^2-5*c+16).natAbs := by
    rw [← Nat.cast_one (R:=ℤ),← Nat.cast_add,
      ← show ((6:ℕ):ℤ)=6 by decide,← Nat.cast_add] at z
    simpa only [Int.natAbs_mul,Int.natAbs_natCast] using Int.natAbs_dvd_natAbs.mpr z
  have x := Nat.dvd_gcd (dvd_refl b) y
  exact x.trans ((gcd_mul_dvd_mul_gcd _ _ _).trans
    (mul_dvd_mul (gcd_mul_dvd_mul_gcd _ _ _) dvd_rfl))

theorem product_exact (o : Odd b) (f : Jade.hit b c w) (u : arc b c=↑(6*j^2:ℕ)) :
    b=F b c*L b c*Q b c := by
  obtain ⟨i,l,t⟩ := coprime o u
  exact Nat.dvd_antisymm (product_rule f)
    ((l.mul_left t).mul_dvd_of_dvd_of_dvd
      (i.mul_dvd_of_dvd_of_dvd (Nat.gcd_dvd_left _ _) (Nat.gcd_dvd_left _ _))
      (Nat.gcd_dvd_left _ _))

def Filter (b c n : ℕ) :=
  case6 b c n ∧ (∀ p : ℕ, p.Prime → p∣b → p%312 ∉ barred) ∧
  b=F b c*L b c*Q b c ∧ (F b c).Coprime (L b c) ∧
    (F b c).Coprime (Q b c) ∧ (L b c).Coprime (Q b c)

theorem six (l : 100 ≤ b) (f : Jade.hit b c w) (u : arc b c=↑(6*j^2:ℕ))
    (e : w=z^2*n) (s : Squarefree n) : Filter b c n := by
  have a := locate l f u e s
  have v := a.2.1
  have o : Odd b := Nat.odd_iff.mpr (by omega)
  refine ⟨a,?_,product_exact o f u,coprime o u⟩
  intro p i j
  by_cases h : 3<p
  · exact restriction f u h i j
  intro m
  have t : 19 ≤ p%312 := (show ∀ k∈barred,19≤k by decide) _ m
  omega

end
end A366724.Brook
#print axioms A366724.Brook.product_rule
#print axioms A366724.Brook.product_exact
#print axioms A366724.Brook.six
end

/- BrookBranch -/
section
namespace A366724.Brook
open Finset Ample Glyph Chart Joint Cairn Fjord Haven
noncomputable section

variable {a b c d e f g h i j k m n p q r s t u v w x y z : ℕ}

def branches (b c n : ℕ) := splits b c n ∨
   (n%4=3 ∧ (Twig.FourDivisors b ∨ Filter b c n))

theorem alternatives (l : 100 ≤ b) (f : Jade.hit b c w)
    (x : w=z^2*n) (s : Squarefree n)
    (r : ∀ j : ℤ, arc b c=3*j^2 → Twig.FourDivisors b)
    (v : ∀ j : ℤ, arc b c=2*j^2 → Twig.FourDivisors b) : branches b c n := by
  rcases Haven.alternative (by omega : 10 ≤ b) f x s with q|⟨k,h,j,a,d,i,y,g,u,_⟩
  · exact .inl q
  refine .inr ⟨k,?_⟩
  simp only [units,List.mem_cons,List.not_mem_nil,or_false] at y
  rcases y with h|h|h|h <;> subst h
  · exact (g rfl).elim
  · exact .inl (v j (by push_cast at u;exact u))
  · exact .inl (r j (by push_cast at u;exact u))
  exact .inr (six l f u x s)

theorem criterion (p₀ : 10^9990<b) (y : branches b c n)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (m₀ : 0 < m)
    (v : b∣p^i*q^j*r^k*m) (w : m^16≤b) :
    splits b c n ∨ Filter b c n := by
  rcases y with l|⟨_,f|g⟩
  · exact .inl l
  · exact (w.not_gt (f.strength p₀ hp hq hr m₀ v)).elim
  exact .inr g

theorem forced (p₀ : 10^9990<b) (y : branches b c n)
    (hp : p.Prime) (hq : q.Prime) (hr : r.Prime) (m₀ : 0 < m)
    (v : b∣p^i*q^j*r^k*m) (w : m^16≤b)
    (h : b%32≠17 ∨ c%32≠23 ∨ n%8≠3 ∨ ∃ t, Nat.Prime t ∧ t∣b ∧ t%312∈barred) :
    splits b c n := by
  rcases criterion p₀ y hp hq hr m₀ v w with x|⟨x,t,_⟩
  · exact x
  rcases h with h|h|h|⟨d,dp,u,g⟩
  · exact (h x.2.1).elim
  · exact (h x.2.2.1).elim
  · exact (h x.2.2.2.2.2.1).elim
  exact (t d dp u g).elim

end
end A366724.Brook
#print axioms A366724.Brook.alternatives
#print axioms A366724.Brook.criterion
#print axioms A366724.Brook.forced
end
