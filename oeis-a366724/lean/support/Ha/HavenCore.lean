import FjordCore

/- HavenSigns -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem anchor_factors : ∀ r ∈ list, F r.a r.s ∣ (6:ℤ)^16 := by decide +kernel

theorem clean (o : Odd d) (p : d%3≠0) : Nat.Coprime 6 d := by
  rw [Nat.odd_iff] at o
  exact (Nat.prime_two.coprime_iff_not_dvd.mpr (by omega)).mul_left
    (Nat.prime_three.coprime_iff_not_dvd.mpr (by omega))

theorem nonzero {x : ℤ} {v : Row} (hv : v ∈ list)
    (o : Odd d) (p : d%3≠0) (u : (d:ℤ) ∣ R x) :
    jacobiSym (v.s*x-v.a) d ≠ 0 := by
  apply jacobiSym.ne_zero
  let t := (v.s*x-v.a).gcd d
  have r : t ∣ d := Int.ofNat_dvd.mp (Int.gcd_dvd_right _ _)
  have f : (t:ℤ) ∣ F v.a v.s := by
    have h := (Int.gcd_dvd_left (v.s*x-v.a) d).trans (diff v.s v.a x)
    have y : (t:ℤ) ∣ v.s^4*R x := dvd_mul_of_dvd_right ((Int.ofNat_dvd.mpr r).trans u) _
    have z := dvd_sub y h
    rwa [sub_sub_cancel] at z
  have a : t ∣ 6^16 := by exact_mod_cast f.trans (anchor_factors v hv)
  exact (((clean o p).pow_left 16).of_dvd_left a).eq_one_of_dvd r

theorem agree {x y : ℤ} {v : Row} (o : Odd d) (h : k ∈ ks) (p : 10 ≤ x)
    (e : R x=24*k*d*y^2) (u : x ≡ i [ZMOD 576]) (hv : v ∈ list) :
    need (d%24) k i v * jacobiSym (v.s*x-v.a) d ≠ -1 := by
  by_cases g : need (d%24) k i v=0
  · rw [g,zero_mul];decide
  have a := correct _ hv _ h
  have l : 0 < v.s*x-v.a := by
    linarith only [a.2.2.2.1,mul_le_mul_of_nonneg_left p a.2.2.2.2.le]
  obtain ⟨n,t,r,j,m,z⟩ := local_law o a.2.2.1 l ((u.mul_left v.s).sub_right v.a) g
  have f := permitted (by exact_mod_cast r : (0:ℤ) < n) (by exact_mod_cast j)
    (by exact_mod_cast m) (t.trans (anchor e a)) a.2.1
  rw [Int.toNat_natCast,z] at f
  exact f

end
end A366724.Haven
#print axioms A366724.Haven.anchor_factors
#print axioms A366724.Haven.clean
#print axioms A366724.Haven.nonzero
#print axioms A366724.Haven.agree
end

/- HavenShared -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem conflict {x y u : ℤ} (h : u=1 ∨ u= -1)
    (a : x*u ≠ -1) (b : y*u ≠ -1) : x*y ≠ -1 := by
  intro q
  rcases Int.eq_one_or_neg_one_of_mul_eq_neg_one q with rfl|rfl <;>
    rcases h with rfl|rfl <;> simp_all

theorem can (e : R (b:ℤ)=24*k*d*z^2) :
    choices (d%24) k (b%576)=true := by
  rw [choice_mod]
  have w := check_choices (d:=1) (k:=k*d) (x:=b) (y:=z) (n:=b%576)
    (by rw [Nat.cast_one,mul_one];exact cm b 576) (by push_cast;rw [e];ring)
  simpa only [choices,mul_one,mul_assoc] using w

theorem shared (l : 10 ≤ b) (f : Jade.hit b c w) (e : w=z^2*(k*d))
    (u : k ∈ units) (o : Odd d) (p : d%3≠0) (a : d ∣ c-b) :
    slot (d%24) k (b%576) &&& slot (d%24) (2*k) (c%576) ≠ 0 := by
  have bc := f.2.1
  have t : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have s : (b:ℤ) ≡ c [ZMOD d] := Int.modEq_iff_dvd.mpr (by
    rw [← Nat.cast_sub bc.le];exact Int.ofNat_dvd.mpr a)
  have x : R (b:ℤ)=24*k*d*z^2 := by rw [f.2.2.1,e];push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*z^2 := by rw [f.2.2.2,e];push_cast;ring
  have h (r : Row) (v : r ∈ list) :
      need (d%24) k (b%576) r*need (d%24) (2*k) (c%576) r ≠ -1 := by
    have i := agree o t.1 (by exact_mod_cast l : (10:ℤ) ≤ b) x (cm b 576) v
    have j := agree o t.2 (by omega : (10:ℤ) ≤ c) y (cm c 576) v
    have m : jacobiSym (r.s*(b:ℤ)-r.a) d=jacobiSym (r.s*(c:ℤ)-r.a) d := by
      rw [jacobiSym.mod_left,jacobiSym.mod_left (r.s*(c:ℤ)-r.a)]
      exact congrArg (fun t ↦ jacobiSym t d) ((s.mul_left r.s).sub_right r.a)
    rw [← m] at j
    have n := nonzero (x:=b) v o p (by rw [x];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
    exact conflict ((jacobiSym.trichotomy _ _).resolve_left n) i j
  obtain ⟨j,jb,jc⟩ := overlap _ _ h
  intro r
  have q : (slot (d%24) k (b%576) &&& slot (d%24) (2*k) (c%576)).testBit j=true := by
    rw [Nat.testBit_and,slot,slot,can x,can y,if_pos rfl,if_pos rfl,jb,jc];rfl
  rw [r] at q
  simp at q

end
end A366724.Haven
#print axioms A366724.Haven.conflict
#print axioms A366724.Haven.can
#print axioms A366724.Haven.shared
end

/- HavenScale -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

theorem remove_sq (u : Squarefree n) (e : a^2*w=n*b^2) (pa : 0 < a) :
    ∃ x, w=x^2*n := by
  by_cases p : w=0
  · exact ⟨0,by simp [p]⟩
  have pn : n*b^2 ≠ 0 := by rw [← e];exact mul_ne_zero (pow_ne_zero _ pa.ne') p
  have nb := right_ne_zero_of_mul pn
  have nn := left_ne_zero_of_mul pn
  have pb : b ≠ 0 := by rintro rfl;exact nb rfl
  have l : a^2 ∣ n*b^2 := by rw [← e];exact dvd_mul_right _ _
  have j := (Nat.factorization_le_iff_dvd (pow_ne_zero _ pa.ne') pn).mpr l
  have y : a ∣ b := by
    apply (Nat.factorization_le_iff_dvd pa.ne' pb).mp
    intro i
    specialize j i
    rw [Nat.factorization_mul nn nb,Nat.factorization_pow,Nat.factorization_pow] at j
    simp only [Finsupp.smul_apply,Finsupp.add_apply,smul_eq_mul] at j
    have := u.natFactorization_le_one i
    omega
  obtain ⟨x,rfl⟩ := y
  exact ⟨x,Nat.eq_of_mul_eq_mul_left (show 0 < a^2 by positivity) (by rw [e];ring)⟩

def idx (h e : ℕ) := (if 4 ∣ 3*e*h then 2 else 1)*(if 9 ∣ 3*e*h then 3 else 1)
def scale (h e : ℕ) := 3*e*h/(idx h e)^2

theorem indices : ∀ h ∈ units, ∀ e ∈ units, scale h e ∈ units ∧
    3*e*h=scale h e*(idx h e)^2 := by decide +kernel

theorem product_eq (f : Jade.hit b c w) (y : (g:ℤ)=arc b c) : (c-b)*g=48*w := by
  obtain ⟨g',yk,_,A,B,U,V,t,_,l,r,_,a⟩ := extract f
  have s : g=g' := by omega
  rw [s,l,r,mul_mul_mul_comm A U B V,t,a];ring

theorem shape {e : ℕ} (f : Jade.hit b c w) (u : h ∈ units) (a : e ∈ units)
    (o : Odd d) (p : d%3≠0) (s : Squarefree d)
    (y : arc b c=(↑(h*j^2:ℕ):ℤ)) (m : c-b=e*d*i^2) :
    ∃ t, w=t^2*(scale h e*d) := by
  have l := product_eq f y.symm
  rw [m] at l
  obtain ⟨v,r⟩ := indices h u e a
  have k : scale h e ∣ 6 ∧ Squarefree (scale h e) := by
    have z : ∀ x ∈ units, x ∣ 6 ∧ Squarefree x := by decide +kernel
    exact z _ v
  have sf := Nat.squarefree_mul_iff.mpr ⟨(clean o p).of_dvd_left k.1,k.2,s⟩
  apply remove_sq (a:=12) (b:=idx h e*i*j) sf _ (by decide)
  calc
    _ = 3*(e*d*i^2*(h*j^2)) := by rw [l];ring
    _ = (3*e*h)*d*i^2*j^2 := by ring
    _ = _ := by rw [r];ring

end
end A366724.Haven
#print axioms A366724.Haven.remove_sq
#print axioms A366724.Haven.indices
#print axioms A366724.Haven.product_eq
#print axioms A366724.Haven.shape
end

/- HavenResidues -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

def boxes (n : ℕ) : List ℕ :=
  if n=24 then [0,1,4,9,12,16] else
  if n=128 then [0,1,4,9,16,17,25,33,36,41,49,57,64,65,68,73,81,89,97,100,105,113,121] else
  [0,1,4,9,16,25,36,49,64,73,81,97,100,121,144,145,153,169,193,196,208,217,225,241,256,265,289,292,297,313,324,337,361,369,385,388,400,409,433,441,448,457,481,484,505,513,529,553]

set_option maxRecDepth 12000 in
set_option maxHeartbeats 2000000 in
theorem classified : ∀ n ∈ [24,128,576], ∀ i : Fin n, i.val^2%n ∈ boxes n := by decide +kernel

def roll (n r : ℕ) (x : ℤ) :=
  (boxes n).any fun t ↦ (r*t)%n == (x%n).toNat

theorem roll_pass {x : ℤ} (h : n ∈ [24,128,576])
    (e : x ≡ (r:ℤ)*i^2 [ZMOD n]) : roll n r x=true := by
  have p : 0 < n := by simp at h;omega
  apply List.any_eq_true.mpr
  refine ⟨_,classified n h ⟨i%n,Nat.mod_lt i p⟩,beq_iff_eq.mpr ?_⟩
  change r*((i%n)^2%n)%n=(x%n).toNat
  have t : (i%n)^2%n=i^2%n := (Int.natCast_modEq_iff.mp (cm i n).symm).pow 2
  have a := (cm (i^2) n).symm
  rw [Nat.cast_pow] at a
  have u := ((Int.ModEq.refl (r:ℤ)).mul a).eq
  rw [t,e.eq,← u,← Nat.cast_mul,← Int.natCast_mod,Int.toNat_natCast]

set_option maxRecDepth 12000 in
set_option maxHeartbeats 1500000 in
theorem ratios : ∀ d : Fin 128, ∀ n : Fin 8,
    d.val%2=1 → d.val%8=n.val → ∃ u : Fin 64, d.val=n.val*u.val^2%128 := by decide +kernel

theorem limit128 (o : Odd d) : ∃ i : ℕ, (d:ℤ) ≡ (↑(d%8:ℕ):ℤ)*i^2 [ZMOD (128:ℕ)] := by
  have a : d%128%2=1 := by rw [Nat.mod_mod_of_dvd d (by decide),← Nat.odd_iff];exact o
  obtain ⟨i,y⟩ := ratios ⟨d%128,Nat.mod_lt _ (by decide)⟩ ⟨d%8,Nat.mod_lt _ (by decide)⟩ a
    (Nat.mod_mod_of_dvd d (by decide))
  refine ⟨i.val,?_⟩
  rw [← Nat.cast_pow,← Nat.cast_mul,Int.natCast_modEq_iff]
  exact y

end
end A366724.Haven
#print axioms A366724.Haven.classified
#print axioms A366724.Haven.roll_pass
#print axioms A366724.Haven.ratios
#print axioms A366724.Haven.limit128
end

/- HavenExtra -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

variable {x y q : ℤ}

def shorten (j : ℕ) := if j ∣ 24 then j else if 9 ∣ j then j/9 else j/4

theorem shorten_spec (p : j ∣ 48 ∨ j ∣ 216) :
    shorten j ∣ 24 ∧ (j=shorten j ∨ j=4*shorten j ∨ j=9*shorten j) := by
  have h : j ≤ 216 := by
    rcases p with l|l
    · exact (Nat.le_of_dvd (by decide) l).trans (by decide)
    exact Nat.le_of_dvd (by decide) l
  have s : ∀ v : Fin 217, v.val ∣ 48 ∨ v.val ∣ 216 →
      shorten v.val ∣ 24 ∧ (v.val=shorten v.val ∨ v.val=4*shorten v.val ∨
      v.val=9*shorten v.val) := by decide +kernel
  exact s ⟨j,by omega⟩ p

theorem shorten_symbol (o : Odd d) (t : d%3≠0) (p : j ∣ 48 ∨ j ∣ 216) :
    jacobiSym (j:ℤ) d=jacobiSym (shorten j) d := by
  have a : jacobiSym 9 d=1 := by
    have k : jacobiSym 3 d ≠ 0 := jacobiSym.ne_zero (by
      have y := Nat.prime_three.coprime_iff_not_dvd.mpr (show ¬3 ∣ d by omega)
      exact Int.gcd_natCast_natCast 3 d |>.trans y)
    rw [show (9:ℤ)=3*3 by decide,jacobiSym.mul_left]
    rcases (jacobiSym.trichotomy 3 d).resolve_left k with y|y <;> rw [y] <;> decide
  rcases (shorten_spec p).2 with r|r|r
  · exact congrArg (fun v : ℕ ↦ jacobiSym v d) r
  · calc
      _ = jacobiSym (↑(4*shorten j:ℕ)) d := congrArg (fun v : ℕ ↦ jacobiSym v d) r
      _ = _ := by rw [Nat.cast_mul,Nat.cast_ofNat,jacobiSym.mul_left,jacobiSym.at_four o,one_mul]
  calc
    _ = jacobiSym (↑(9*shorten j:ℕ)) d := congrArg (fun v : ℕ ↦ jacobiSym v d) r
    _ = _ := by rw [Nat.cast_mul,Nat.cast_ofNat,jacobiSym.mul_left,a,one_mul]

def tag (B d : ℕ) (q x : ℤ) : ℤ :=
  let a := (x%(24*B:ℕ)).toNat
  let j := a.gcd B
  code d (a/j) (shorten j) q

end
end A366724.Haven
#print axioms A366724.Haven.shorten_spec
#print axioms A366724.Haven.shorten_symbol
end

/- HavenLaw -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

variable {x y q : ℤ} {B : ℕ}

theorem extension (P : B=48 ∨ B=216) (o : Odd d) (p : d%3≠0)
    (t : q.natAbs ∣ 6) (l : 0 < x) (h : x ≡ y [ZMOD (24*B:ℕ)])
    (b : tag B (d%24) q y ≠ 0) :
    ∃ n : ℕ, (n:ℤ) ∣ x ∧ 0 < n ∧ n%2=1 ∧ n%3≠0 ∧
    jacobiSym (q*d) n=tag B (d%24) q y*jacobiSym x d := by
  let a := (y%(24*B:ℕ)).toNat
  let j := a.gcd B
  have z : j ∣ B := Nat.gcd_dvd_right _ _
  have j₀ : j ∣ 48 ∨ j ∣ 216 := by rcases P with rfl|rfl;exact .inl z;exact .inr z
  have v : x.toNat%(24*B)=a := by
    unfold a
    rw [← h.eq,← Int.toNat_natCast (x.toNat%(24*B)),Int.natCast_mod,Int.toNat_of_nonneg l.le]
  have g : x.toNat=a+24*B*(x.toNat/(24*B)) := by rw [← v,Nat.mod_add_div]
  obtain ⟨u,t₀⟩ := z
  let n := a/j+24*(u*(x.toNat/(24*B)))
  have w : x.toNat=j*n := by
    have s : j*(a/j)=a := Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)
    unfold n
    rw [mul_add,s,show j*(24*(u*(x.toNat/(24*B))))=24*(j*u)*(x.toNat/(24*B)) by ring]
    rw [show j*u=B from t₀.symm]
    exact g
  have e : x=j*(n:ℤ) := by rw [← Nat.cast_mul,← w,Int.toNat_of_nonneg l.le]
  refine ⟨n,by rw [e];exact dvd_mul_left _ _,Nat.pos_of_ne_zero (by intro y;rw [y,Nat.cast_zero,mul_zero] at e;omega),?_⟩
  have z := sound_code o (x:=(shorten j:ℤ)*n) rfl t (shorten_spec j₀).1
    (show n%24=a/j%24 by unfold n;omega) b
  have r : jacobiSym ((shorten j:ℤ)*n) d=jacobiSym x d := by
    rw [e,jacobiSym.mul_left,jacobiSym.mul_left (j:ℤ),shorten_symbol o p j₀]
  rw [r] at z
  exact z

def moreTag (B d k i : ℕ) (v : Row) :=
  tag B d (Glyph.part (k*v.q)) (v.s*i-v.a)

theorem concord {v : Row} (P : B=48 ∨ B=216) (o : Odd d) (w : d%3≠0)
    (h : k ∈ ks) (p : 10 ≤ x) (e : R x=24*k*d*y^2)
    (u : x ≡ i [ZMOD (24*B:ℕ)]) (hv : v ∈ list) :
    moreTag B (d%24) k i v * jacobiSym (v.s*x-v.a) d ≠ -1 := by
  by_cases g : moreTag B (d%24) k i v=0
  · rw [g,zero_mul];decide
  have a := correct _ hv _ h
  have l : 0 < v.s*x-v.a := by
    linarith only [a.2.2.2.1,mul_le_mul_of_nonneg_left p a.2.2.2.2.le]
  obtain ⟨n,t,r,j,m,z⟩ := extension P o w a.2.2.1 l ((u.mul_left v.s).sub_right v.a) g
  have f := permitted (by exact_mod_cast r : (0:ℤ) < n) (by exact_mod_cast j)
    (by exact_mod_cast m) (t.trans (anchor e a)) a.2.1
  rw [Int.toNat_natCast,z] at f
  exact f

end
end A366724.Haven
#print axioms A366724.Haven.extension
#print axioms A366724.Haven.concord
end

/- HavenCommon -/
section
namespace A366724.Haven
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn Fjord
variable {a b c d g h i j k m n r s t z w : ℕ}

def together (B d k i j : ℕ) : Bool :=
  Glyph.list.all fun v ↦ moreTag B d k i v * moreTag B d (2*k) j v != -1

theorem high {B i j : ℕ} (P : B=48 ∨ B=216) (l : 10 ≤ b) (f : Jade.hit b c w) (e : w=z^2*(k*d))
    (u : k ∈ units) (o : Odd d) (p : d%3≠0) (a : d ∣ c-b)
    (bb : (b:ℤ) ≡ i [ZMOD (24*B:ℕ)]) (cc : (c:ℤ) ≡ j [ZMOD (24*B:ℕ)]) :
    together B (d%24) k i j=true := by
  have bc := f.2.1
  have t : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have s : (b:ℤ) ≡ c [ZMOD d] := Int.modEq_iff_dvd.mpr (by
    rw [← Nat.cast_sub bc.le];exact Int.ofNat_dvd.mpr a)
  have x : R (b:ℤ)=24*k*d*z^2 := by rw [f.2.2.1,e];push_cast;ring
  have y : R (c:ℤ)=24*(↑(2*k:ℕ))*d*z^2 := by rw [f.2.2.2,e];push_cast;ring
  apply List.all_eq_true.mpr
  intro r v
  apply bne_iff_ne.mpr
  have i := concord P o p t.1 (by exact_mod_cast l : (10:ℤ) ≤ b) x bb v
  have j := concord P o p t.2 (by omega : (10:ℤ) ≤ c) y cc v
  have m : jacobiSym (r.s*(b:ℤ)-r.a) d=jacobiSym (r.s*(c:ℤ)-r.a) d := by
    rw [jacobiSym.mod_left,jacobiSym.mod_left (r.s*(c:ℤ)-r.a)]
    exact congrArg (fun t ↦ jacobiSym t d) ((s.mul_left r.s).sub_right r.a)
  rw [← m] at j
  have n := nonzero (x:=b) v o p (by rw [x];exact dvd_mul_of_dvd_left (dvd_mul_left _ _) _)
  exact conflict ((jacobiSym.trichotomy _ _).resolve_left n) i j

end
end A366724.Haven
#print axioms A366724.Haven.high
end
