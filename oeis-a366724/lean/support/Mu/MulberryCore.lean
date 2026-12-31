import HickoryAll

/- MulberryBezout -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {a b c d f h j k l m x y : ℤ} {p : ℕ}

def modulus : ℕ := 7658881336740083586982995444522491408813168309806172922323693539616536939657370880000

def alpha (x : ℤ) :=
  -25869900408891940161277592113927416011639786138361263387364242265680*x^8
    + 36310950927108393972214952867251277515544592641104406548223793070080*x^7
    + 4502541113130886597476506674135319252607677415305677485105050431951840*x^6
    - 53862471061400968742227646509874470899142942216269738432728366719448832*x^5
    - 191220775140515056567695853773912771121256315994165063530965097190609402*x^4
    + 3423640003711178540005847352112333501525230349402957712153271778812156672*x^3
    - 1103718835079288061455815078889512801449452080962539490043406113737569964*x^2
    - 60739826854608594224379523993842894141980933688230590066236971745884014080*x
    + 265963645224316488588328141021437913973161163514637707137181793287158188032

def beta (x : ℤ) :=
  2586990040889194016127759211392741601163978613836126338736424226568*x^9
    - 3631095092710839397221495286725127751554459264110440654822379307008*x^8
    - 562788178091768599449208193109116184911400811232439244245539497050892*x^7
    + 7555843198468455654942845258738986016172022969734749852759053650379008*x^6
    + 33600150256471710864571336903302096050452429517275933396692397535651151*x^5
    - 661057436942346939783538319154348138672560839141540064768535018697744128*x^4
    + 31229457097885463993786951366476587668043106833079257598306744637164251*x^3
    + 19055425219622029647878632121238705974008602544189462170598687181553810432*x^2
    - 96414679634814909661144758140378290130300244054418949546443931891487930018*x
    + 1354393896870651634193305910814964940382964221211865349929620784736757679616

def slope (x y : ℤ) := secQ x y*Hinge.G x+Hinge.Q y*secG x y

theorem modulus_positive : 0 < modulus := by decide

set_option maxHeartbeats 2200000 in
theorem bezout (x : ℤ) : alpha x*Clover.form x + beta x*slope x x = (modulus:ℤ) := by
  unfold alpha beta Clover.form slope secQ secG Hinge.Q Hinge.G modulus
  push_cast
  ring

theorem difference (x y : ℤ) : slope x y*(x-y)=Clover.form x-Clover.form y := by
  unfold slope secQ secG Clover.form Hinge.Q Hinge.G
  ring

theorem shift (s : m∣x-y) : m∣slope x x-slope x y := by
  apply Myrtle.Curve.v_dvd
  have t : (x:ZMod m.natAbs)=(y:ZMod m.natAbs) := by
    have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (x-y) m.natAbs).mpr (Int.natAbs_dvd.mpr s)
    rwa [Int.cast_sub,sub_eq_zero] at h
  unfold slope secQ secG Hinge.Q Hinge.G
  push_cast
  rw [t,sub_self]

theorem shared (a : m∣Hinge.Q d) (b : m∣Hinge.G d) : m∣(modulus:ℤ) := by
  rw [← bezout d]
  exact dvd_add (dvd_mul_of_dvd_right (dvd_mul_of_dvd_left a _) _)
    (dvd_mul_of_dvd_right (dvd_add (dvd_mul_of_dvd_right b _) (dvd_mul_of_dvd_left a _)) _)

end
end A366724.Mulberry
#print axioms A366724.Mulberry.modulus_positive
#print axioms A366724.Mulberry.bezout
#print axioms A366724.Mulberry.difference
#print axioms A366724.Mulberry.shift
#print axioms A366724.Mulberry.shared
end

/- MulberrySeparation -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {a b c d f h j k l m x y : ℤ} {p : ℕ}

theorem weighted (f : m^7∣Clover.form x) (g : m^7∣Clover.form y)
    (e : (modulus:ℤ)*m∣x-y) : m^7∣(modulus:ℤ)*(x-y) := by
  obtain ⟨t,r⟩ := shift e
  have p : IsCoprime m (1-m*beta x*t) :=
    ⟨beta x*t,1,by ring⟩
  apply p.pow_left.dvd_of_dvd_mul_left
  have j : slope x y*(x-y)=Clover.form x-Clover.form y := difference _ _
  have h : (1-m*beta x*t)*((modulus:ℤ)*(x-y))=
      alpha x*Clover.form x*(x-y)+beta x*(slope x y*(x-y)) := by
    linear_combination -(x-y)*(bezout x)+beta x*(x-y)*r
  rw [h,j]
  exact dvd_add (dvd_mul_of_dvd_left (dvd_mul_of_dvd_right f _) _)
    (dvd_mul_of_dvd_right (dvd_sub f g) _)

theorem regular (q : p.Prime) (u : modulus < p)
    (f : (p:ℤ)^7∣Clover.form x) (g : (p:ℤ)^7∣Clover.form y)
    (e : (p:ℤ)∣x-y) : (p:ℤ)^7∣x-y := by
  have w : Fact p.Prime := ⟨q⟩
  have b : ¬ (p:ℤ)∣slope x y := by
    intro t
    have a := (dvd_sub_left t).mp (shift e)
    have z : (p:ℤ)∣(modulus:ℤ) := by
      rw [← bezout x]
      exact dvd_add (dvd_mul_of_dvd_right ((dvd_pow_self _ (by decide : (7:ℕ)≠0)).trans f) _)
        (dvd_mul_of_dvd_right a _)
    exact u.not_ge (Nat.le_of_dvd modulus_positive (Int.natCast_dvd_natCast.mp z))
  exact (ip p).pow_dvd_of_dvd_mul_left 7 b (by rw [difference];exact dvd_sub f g)

theorem split_value (q : p.Prime) (u : modulus < p) (f : (p:ℤ)^7∣Clover.form d) :
    (p:ℤ)^7 ∣ Hinge.Q d ∨ (p:ℤ)^7 ∣ Hinge.G d := by
  have : Fact p.Prime := ⟨q⟩
  by_cases a : (p:ℤ)∣Hinge.Q d
  · have b : ¬(p:ℤ)∣Hinge.G d := fun h ↦
      u.not_ge (Nat.le_of_dvd modulus_positive (Int.natCast_dvd_natCast.mp (shared a h)))
    exact .inl ((ip p).pow_dvd_of_dvd_mul_right _ b f)
  exact .inr ((ip p).pow_dvd_of_dvd_mul_left _ a f)

end
end A366724.Mulberry
#print axioms A366724.Mulberry.weighted
#print axioms A366724.Mulberry.regular
#print axioms A366724.Mulberry.split_value
end

/- MulberryRoots -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

open Polynomial

def equation (p : ℕ) : Polynomial (ZMod p) := Hinge.Q X*Hinge.G X

theorem evaluate (p x : ℕ) :
    (equation p).eval (x:ZMod p)=(↑(Clover.form x):ZMod p) := by
  unfold equation Clover.form Hinge.Q Hinge.G
  simp only [eval_mul,eval_sub,eval_add,eval_pow,eval_X,eval_ofNat]
  push_cast
  rfl

variable [Fact p.Prime]

theorem eq_ne (h : modulus < p) : equation p≠0 := by
  have y : ¬p ∣ 22707*224443 := fun m ↦
    (show 22707*224443 < p from lt_trans (by unfold modulus;decide) h).not_ge (Nat.le_of_dvd (by decide) m)
  intro e
  have q := evaluate p 0
  rw [e,eval_zero] at q
  apply y
  rw [← ZMod.natCast_eq_zero_iff]
  have n : Clover.form ((0:ℕ):ℤ) = ↑(22707*224443:ℕ) := by unfold Clover.form Hinge.Q Hinge.G;decide
  rw [n,Int.cast_natCast] at q
  exact q.symm

theorem degree_le (p : ℕ) [Fact p.Prime] : (equation p).natDegree ≤ 10 := by
  unfold equation Hinge.Q Hinge.G
  compute_degree!

theorem roots_at (h : modulus < p) (x : ℕ) (m : (p:ℤ)^7 ∣ Clover.form x) :
    (x:ZMod p)∈(equation p).roots.toFinset := by
  rw [Multiset.mem_toFinset,Polynomial.mem_roots (eq_ne h),IsRoot.def,evaluate,
    ZMod.intCast_zmod_eq_zero_iff_dvd]
  exact (dvd_pow_self _ (by decide : (7:ℕ)≠0)).trans m

end
end A366724.Mulberry
#print axioms A366724.Mulberry.evaluate
#print axioms A366724.Mulberry.eq_ne
#print axioms A366724.Mulberry.degree_le
#print axioms A366724.Mulberry.roots_at
end

/- MulberryPrime -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def bucket (t m : ℕ) := (Icc 1 (t^7)).filter fun d : ℕ ↦ (m:ℤ)^7∣Clover.form d

theorem bucket_member (a : d∈bucket t m) :
    (1≤d ∧ d≤t^7) ∧ (m:ℤ)^7∣Clover.form d := by
  simpa only [bucket,mem_filter,mem_Icc] using a

theorem spaced {m t x y : ℕ} (z : t ≤ m) (a : x∈bucket t m)
    (b : y∈bucket t m) (f : (m:ℤ)^7 ∣ (x:ℤ)-y) : x≤y := by
  by_contra! e
  have l := (bucket_member a).1.2
  have v := (bucket_member b).1.1
  have k := Int.le_of_dvd (by omega) f
  have j : (t:ℤ)^7≤(m:ℤ)^7 := pow_le_pow_left₀ (by positivity) (by omega) 7
  have g : (x:ℤ)≤(t:ℤ)^7 := by exact_mod_cast l
  omega

theorem prime_count (q : p.Prime) (r : modulus < p) (y : t≤p) :
    (bucket t p).card ≤ 10 := by
  have : Fact p.Prime := ⟨q⟩
  have h := Multiset.toFinset_card_le (equation p).roots
  have k := (Polynomial.card_roots' (equation p)).trans (degree_le p)
  apply le_trans _ (h.trans k)
  apply Finset.card_le_card_of_injOn (fun d : ℕ ↦ (d:ZMod p))
  · intro x a
    exact roots_at r x (bucket_member a).2
  intro x a w b e
  have l := regular q r (bucket_member a).2 (bucket_member b).2
    ((ZMod.natCast_eq_natCast_iff w x p).mp e.symm).dvd
  exact le_antisymm (spaced y a b l) (spaced y b a (by rw [← neg_sub];exact dvd_neg.mpr l))

theorem size_QG (h : 480 < d) :
    (0<Hinge.Q (d:ℤ) ∧ Hinge.Q (d:ℤ)≤(d:ℤ)^6) ∧
    (0<Hinge.G (d:ℤ) ∧ Hinge.G (d:ℤ)≤(d:ℤ)^6) := by
  obtain ⟨k,i,r⟩ := exists_nonneg_add_of_le (show (480:ℤ)≤d by omega)
  unfold Hinge.Q Hinge.G
  rw [← r]
  refine ⟨⟨?_,?_⟩,?_,?_⟩ <;> first | apply sub_nonneg.mp;ring_nf;positivity | ring_nf;positivity

theorem prime_size (q : p.Prime) (r : modulus < p) (h : 480<d) (l : d≤t^7)
    (a : (p:ℤ)^7 ∣ Clover.form d) : p≤t^6 := by
  obtain ⟨⟨x,y⟩,u,v⟩ := size_QG h
  have s : (p:ℤ)^7≤(d:ℤ)^6 := by
    rcases split_value q r a with m|m
    · exact (Int.le_of_dvd x m).trans y
    exact (Int.le_of_dvd u m).trans v
  apply (Nat.pow_le_pow_iff_left (show (7:ℕ)≠0 by decide)).mp
  have w : p^7≤d^6 := by exact_mod_cast s
  apply w.trans
  rw [← pow_mul,mul_comm,pow_mul]
  exact Nat.pow_le_pow_left l _

end
end A366724.Mulberry
#print axioms A366724.Mulberry.bucket_member
#print axioms A366724.Mulberry.spaced
#print axioms A366724.Mulberry.prime_count
#print axioms A366724.Mulberry.size_QG
#print axioms A366724.Mulberry.prime_size
end

/- MulberryGrid -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def address (m x : ℕ) := (x%(modulus*m),modulus*x/m^7)

theorem injective_address (a : x∈bucket t m) (b : y∈bucket t m)
    (k : address m x = address m y) : x=y := by
  obtain ⟨r,q⟩ := Prod.mk.inj k
  have h : ↑(modulus*m:ℕ) ∣ (y:ℤ)-x := (Nat.modEq_iff_dvd.mp r)
  rw [Nat.cast_mul] at h
  have i := weighted (bucket_member b).2 (bucket_member a).2 h
  have z : modulus*x%(m^7)=modulus*y%(m^7) := by
    apply Nat.modEq_iff_dvd.mpr
    rw [Nat.cast_pow,Nat.cast_mul,Nat.cast_mul,← mul_sub]
    exact i
  apply Nat.eq_of_mul_eq_mul_left modulus_positive
  have w := Nat.mod_add_div (modulus*x) (m^7)
  rw [z,q,Nat.mod_add_div] at w
  exact w.symm

theorem bucket_count (s : 0<t) (p : 1 ≤ m) (h : t^6 ≤ m^7) (z : m≤t^2) :
    (bucket t m).card ≤ 2*modulus^2*t^3 := by
  have q := modulus_positive
  have l : (bucket t m).card ≤ ((range (modulus*m)) ×ˢ (range (modulus*t+1))).card := by
    apply Finset.card_le_card_of_injOn (address m)
    · intro x a
      have c := (bucket_member a).1.2
      have v : modulus*x ≤ m^7*(modulus*t) := by
        have w := Nat.mul_le_mul_right (modulus*t) h
        linarith only [w,Nat.mul_le_mul_left modulus c]
      exact mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ (by positivity)),
        mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_of_le_mul v))⟩
    intro x a y b e
    exact injective_address a b e
  rw [card_product,card_range,card_range] at l
  have i : modulus*t+1 ≤ 2*(modulus*t) := by
    have v : 0 < modulus*t := by positivity
    omega
  refine l.trans ?_
  have y := Nat.mul_le_mul (Nat.mul_le_mul_left modulus z) i
  linarith only [y]

end
end A366724.Mulberry
#print axioms A366724.Mulberry.injective_address
#print axioms A366724.Mulberry.bucket_count
end

/- MulberryDivisor -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def threshold := 2*modulus^2

theorem very_large (v : threshold ≤ t) : modulus < t ∧ 480<t := by
  have a : modulus < threshold ∧ 480 < threshold := by decide +kernel
  omega

theorem outside_bound (h : (d:ℤ)%4=2) : Ironwood.outside d≤21332104302730035 := by
  unfold Ironwood.outside cap Dogwood.extra
  rw [if_neg (show ¬(d:ℤ)%2=1 by omega)]
  split_ifs <;> decide

theorem maximum (c : Ironwood.Necessary d) :
    d^2 ≤ 16384*21332104302730035^6*Ironwood.root7 (Ironwood.size d)^13 := by
  have k : d^2≤16384*Ironwood.body (Ironwood.outside d) (Ironwood.size d) := by
    exact_mod_cast c.large
  have a := (Ironwood.outside_pos d)
  have f := c.factor7
  have e := c.cover.trans (mul_dvd_mul_left _ c.supported)
  have l : 0 < Ironwood.root7 (Ironwood.size d) := by omega
  have u := Nat.le_of_dvd (by positivity) e
  rw [mul_assoc 16384]
  exact k.trans (Nat.mul_le_mul_left 16384
    (u.trans (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (outside_bound c.parity) _))))

theorem lower_seven (v : threshold ≤ t) (e : t^6 < d) (h : Ironwood.Necessary d) :
    t^6 ≤ Ironwood.root7 (Ironwood.size d)^7 := by
  let H := Ironwood.root7 (Ironwood.size d)
  let C : ℕ := 16384*21332104302730035^6
  have p : C^7≤t^6 := (show C^7≤threshold^6 by decide +kernel).trans (Nat.pow_le_pow_left v 6)
  by_contra! q
  have b := Nat.pow_le_pow_left (maximum h) 7
  change (d^2)^7 ≤ (C*H^13)^7 at b
  rw [mul_pow,← pow_mul,← pow_mul,mul_comm 13,pow_mul H] at b
  have u := b.trans (Nat.mul_le_mul p (Nat.pow_le_pow_left q.le 13))
  have w : (t^6)^14 < d^14 := Nat.pow_lt_pow_left e (by decide)
  exact w.not_ge (by rw [show (t^6)^14=t^6*(t^6)^13 by ring];exact u)

theorem split_divisor (f : 2≤t) (y : 0<k) (l : t^6≤k^7) :
    (∃ p : ℕ, p.Prime ∧ t≤p ∧ p∣k) ∨
    ∃ m : ℕ, 1 ≤ m ∧ m≤t^2 ∧ t^6 ≤ m^7 ∧ m∣k := by
  by_cases p : ∃ p : ℕ, p.Prime ∧ t≤p ∧ p∣k
  · exact .inl p
  right
  have g : ∃ m : ℕ, t^6 ≤ m^7 ∧ m∣k := ⟨k,l,dvd_rfl⟩
  let m := Nat.find g
  obtain ⟨b,h⟩ := Nat.find_spec g
  change t^6 ≤ m^7 at b
  change m∣k at h
  have a := Nat.pos_of_dvd_of_pos h y
  refine ⟨m,a,?_,b,h⟩
  by_contra! i
  obtain ⟨q,w,r⟩ := Nat.exists_prime_and_dvd (show m≠1 by nlinarith)
  have j : q<t := lt_of_not_ge (fun e ↦ p ⟨q,w,e,r.trans h⟩)
  have u := Nat.div_lt_self a w.one_lt
  have s : m/q≤t := by
    by_contra! x
    apply Nat.find_min g u
    exact ⟨(Nat.pow_le_pow_right (show 0<t by omega) (by decide : 6≤7)).trans (Nat.pow_le_pow_left x.le _),
      (Nat.div_dvd_of_dvd r).trans h⟩
  have t₀ := Nat.mul_le_mul s j.le
  rw [Nat.div_mul_cancel r,← sq] at t₀
  omega

end
end A366724.Mulberry
#print axioms A366724.Mulberry.very_large
#print axioms A366724.Mulberry.outside_bound
#print axioms A366724.Mulberry.maximum
#print axioms A366724.Mulberry.lower_seven
#print axioms A366724.Mulberry.split_divisor
end

/- MulberryPossible -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def primeSet (t : ℕ) := (Icc t (t^6)).filter Nat.Prime
def midSet (t : ℕ) := (Icc 1 (t^2)).filter fun m ↦ t^6 ≤ m^7

def possible (t : ℕ) := Icc 1 (t^6) ∪
  ((primeSet t).biUnion (bucket t) ∪ (midSet t).biUnion (bucket t))

theorem include_large (v : threshold≤t) (e : t^6 < d) (a : d≤t^7) (b : Ironwood.Necessary d) :
    d∈possible t := by
  obtain ⟨g,h⟩ := very_large v
  have x : 480<d := lt_of_le_of_lt (h.le.trans (Nat.le_self_pow (by decide) t)) e
  have w := lower_seven v e b
  have q : 0 < Ironwood.root7 (Ironwood.size d) := lt_of_lt_of_le (by decide) b.factor7
  have r (k : ℕ) (c : k∣Ironwood.root7 (Ironwood.size d)) :
      (k:ℤ)^7∣Clover.form d := by
    rw [← Nat.cast_pow,Int.natCast_dvd]
    exact (pow_dvd_pow_of_dvd c 7).trans b.divisor7
  apply mem_union_right
  rcases split_divisor (by omega : 2≤t) q w with ⟨p,l,m,c⟩|⟨k,u,z,n,c⟩
  · have n := prime_size l (lt_of_lt_of_le g m) x a (r _ c)
    exact mem_union_left _ (mem_biUnion.mpr ⟨p,mem_filter.mpr ⟨mem_Icc.mpr ⟨m,n⟩,l⟩,
      mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega,a⟩,r _ c⟩⟩)
  exact mem_union_right _ (mem_biUnion.mpr ⟨k,mem_filter.mpr ⟨mem_Icc.mpr ⟨u,z⟩,n⟩,
    mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega,a⟩,r _ c⟩⟩)

theorem sum_count (f : Finset ℕ) (g : ℕ → Finset ℕ) (b : ℕ)
    (h : ∀ i ∈ f, (g i).card≤b) : (f.biUnion g).card ≤ f.card*b := by
  apply Finset.card_biUnion_le.trans
  exact (Finset.sum_le_sum h).trans (by simp)

theorem bound (v : threshold≤t) : (possible t).card ≤ 12*t^6 := by
  obtain ⟨g,h⟩ := very_large v
  have f : ((primeSet t).biUnion (bucket t)).card≤t^6*10 := by
    have l : (primeSet t).card≤t^6 := by
      apply (Finset.card_filter_le _ _).trans
      rw [Nat.card_Icc];omega
    apply le_trans _ (Nat.mul_le_mul_right _ l)
    apply sum_count
    intro p a
    obtain ⟨e,r⟩ := mem_filter.mp a
    exact prime_count r (lt_of_lt_of_le g (mem_Icc.mp e).1) (mem_Icc.mp e).1
  have b : ((midSet t).biUnion (bucket t)).card≤t^6 := by
    have l : (midSet t).card≤t^2 := by
      apply (Finset.card_filter_le _ _).trans
      rw [Nat.card_Icc];omega
    have z : t^2*(2*modulus^2*t^3) ≤ t^6 := by
      unfold threshold at v
      linarith only [Nat.mul_le_mul_right (t^5) v]
    apply le_trans _ ((Nat.mul_le_mul_right _ l).trans z)
    apply sum_count
    intro p a
    obtain ⟨e,r⟩ := mem_filter.mp a
    exact bucket_count (by omega) (mem_Icc.mp e).1 r (mem_Icc.mp e).2
  unfold possible
  apply (Finset.card_union_le _ _).trans
  rw [Nat.card_Icc]
  have k := Finset.card_union_le ((primeSet t).biUnion (bucket t)) ((midSet t).biUnion (bucket t))
  omega

end
end A366724.Mulberry
#print axioms A366724.Mulberry.include_large
#print axioms A366724.Mulberry.sum_count
#print axioms A366724.Mulberry.bound
end

/- MulberryDensity -/
section
namespace A366724.Mulberry
open Finset Hinge Yarrow Nettle Sorrel Clover Velvet Cypress Redwood Chestnut Dogwood
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def candidate (d : ℕ) :=
  (¬ Twin d) ∧ ∃ a u : ℤ, 0<a ∧ 0<u ∧ 1000000<2*u+d ∧ Fork.AP a u d 1

def exceptional (n : ℕ) : Finset ℕ := by
  classical
  exact (Icc 1 n).filter candidate

theorem appears (d n : ℕ) : d∈exceptional n ↔ (1≤d ∧ d≤n) ∧ candidate d := by
  classical
  simp only [exceptional,mem_filter,mem_Icc]

theorem include_all (a : threshold≤t) (b : n≤t^7) : exceptional n ⊆ possible t := by
  intro d h
  obtain ⟨⟨i,j⟩,v,x,y,p,q,m,f⟩ := (appears _ _).mp h
  rcases le_or_gt d (t^6) with e|e
  · exact mem_union_left _ (mem_Icc.mpr ⟨i,e⟩)
  rcases Ironwood.physical p q (by omega : (0:ℤ)<d) m f with w|w
  · exact (v w).elim
  exact include_large a e (j.trans b) w

theorem count (a : threshold≤t) (b : n≤t^7) : (exceptional n).card ≤ 12*t^6 :=
  (card_le_card (include_all a b)).trans (bound a)

theorem seventh_root (x : threshold^7≤n) :
    ∃ t : ℕ, threshold≤t ∧ n≤t^7 ∧ t^7≤128*n := by
  have v : 480 < threshold := (very_large (t:=threshold) le_rfl).2
  have m : ∃ t : ℕ, n≤t^7 := ⟨n,Nat.le_self_pow (by decide) _⟩
  let t := Nat.find m
  have y : n≤t^7 := Nat.find_spec m
  have i : threshold≤t := (Nat.pow_le_pow_iff_left (by decide : (7:ℕ)≠0)).mp (x.trans y)
  have q : (t-1)^7<n := lt_of_not_ge (Nat.find_min m (show t-1<t by omega))
  refine ⟨t,i,y,?_⟩
  apply le_trans (Nat.pow_le_pow_left (show t≤2*(t-1) by omega) 7)
  rw [mul_pow]
  exact Nat.mul_le_mul_left _ q.le

theorem power_bound (x : threshold^7≤n) : (exceptional n).card^7 ≤ 768^7*n^6 := by
  obtain ⟨t,h,v,b⟩ := seventh_root x
  apply (Nat.pow_le_pow_left (count h v) 7).trans
  rw [mul_pow,← pow_mul,mul_comm 6,pow_mul]
  have j := Nat.mul_le_mul_left (12^7) (Nat.pow_le_pow_left b 6)
  linarith only [j]

theorem sparse (k : ℕ) :
    ∀ n : ℕ, max (threshold^7) ((768*k)^7) ≤ n → k*(exceptional n).card≤n := by
  intro n v
  obtain ⟨a,b⟩ := max_le_iff.mp v
  apply (Nat.pow_le_pow_iff_left (by decide : (7:ℕ)≠0)).mp
  rw [mul_pow]
  apply (Nat.mul_le_mul_left _ (power_bound a)).trans
  linarith only [Nat.mul_le_mul_right (n^6) b]

end
end A366724.Mulberry
#print axioms A366724.Mulberry.appears
#print axioms A366724.Mulberry.include_all
#print axioms A366724.Mulberry.count
#print axioms A366724.Mulberry.seventh_root
#print axioms A366724.Mulberry.power_bound
#print axioms A366724.Mulberry.sparse
end
