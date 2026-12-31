import MulberryAll

/- SweetgumSum -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def ceiling (t m : ℕ) := Nat.sqrt (t^43/m)

theorem ceiling_mul (t m : ℕ) : ceiling t m ^ 2*m ≤ t^43 := by
  unfold ceiling
  rw [sq]
  exact (Nat.mul_le_mul_right _ (Nat.sqrt_le _)).trans (Nat.div_mul_le_self _ _)

theorem above {b : ℕ} (h : 0<b) (p : b≤t^5) (d₀ : d≤t^23)
    (q : t^19 < y) (a : Hinge.G (d:ℤ)=(b:ℤ)*(y:ℤ)^7) (u : 480<d) : y≤ceiling t b := by
  have f := (size_QG u).2.2
  rw [a] at f
  have s : b*y^7≤d^6 := by exact_mod_cast f
  have e := s.trans (Nat.pow_le_pow_left d₀ 6)
  unfold ceiling
  apply Nat.le_sqrt.mpr
  apply (Nat.le_div_iff_mul_le h).mpr
  apply Nat.le_of_mul_le_mul_right _ (show 0<(t^19)^5 by
    have z : 0<t := by by_contra! k;rw [show t=0 by omega] at p;norm_num at p;omega
    positivity)
  have j := Nat.mul_le_mul_left (y^2*b) (Nat.pow_le_pow_left q.le 5)
  linarith only [e,j]

theorem accumulate {P M y : ℕ} (h : P^2≤4*n*M) (a : y^2*(n+1)≤M) :
    (P+y)^2 ≤ 4*(n+1)*M := by
  have u := mul_le_mul_of_nonneg_right h (show 0 ≤ 2*(n:ℕ)+3 by omega)
  have v := mul_le_mul_of_nonneg_right a (show 0 ≤ 4*n+6 by omega)
  apply Nat.le_of_mul_le_mul_right _ (show 0 < 2*(n+1) by omega)
  have s := sq_nonneg ((P:ℤ)-2*((n:ℤ)+1)*y)
  zify at u v ⊢
  linarith only [s,u,v]

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.ceiling_mul
#print axioms A366724.Sweetgum.above
#print axioms A366724.Sweetgum.accumulate
end

/- SweetgumTall -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem square_sum (n t : ℕ) : (∑ b ∈ Icc 1 n, ceiling t b)^2 ≤ 4*n*t^43 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_Icc_succ_top (by omega : 1≤n+1)]
    exact accumulate ih (ceiling_mul _ _)

theorem sum_all (t : ℕ) : (∑ b ∈ Icc 1 (t^5), ceiling t b) ≤ 2*t^24 := by
  apply (Nat.pow_le_pow_iff_left (show (2:ℕ)≠0 by decide)).mp
  exact (square_sum _ _).trans_eq (by ring)

def curve_rows (t b : ℕ) : Finset ℕ := by
  classical
  exact (Icc 481 (t^23)).filter (fun d ↦ ∃ y : ℕ, t^19 < y ∧ Hinge.G (d:ℤ)=(b:ℤ)*(y:ℤ)^7)

theorem in_rows (d t b : ℕ) : d∈curve_rows t b ↔
    (481≤d ∧ d≤t^23) ∧ ∃ y : ℕ, t^19 < y ∧ Hinge.G (d:ℤ)=(b:ℤ)*(y:ℤ)^7 := by
  classical
  simp only [curve_rows,mem_filter,mem_Icc]

theorem row_limit {b : ℕ} (i : b∈Icc 1 (t^5)) :
    (curve_rows t b).card*t^14 ≤ t^14+2*t^28+t^9*ceiling t b := by
  obtain ⟨x,y⟩ := mem_Icc.mp i
  have j (d : ℕ) (k : d∈curve_rows t b) :
      480≤d ∧ d≤t^23 ∧ ∃ p : ℕ, p≤ceiling t b ∧ arc d=(b:ℝ)^((7:ℝ)⁻¹)*p := by
    obtain ⟨⟨u,v⟩,p,h,e⟩ := (in_rows _ _ _).mp k
    exact ⟨by omega,v,p,above x y v h e u,fits_arc e⟩
  have w := interpolation (Real.rpow_pos_of_pos (by exact_mod_cast x : (0:ℝ) < b) _) _ j (t^9) (t^5)
  have h₀ := Nat.mul_le_mul_right (t^14) (show (curve_rows t b).card≤(curve_rows t b).card-1+1 by omega)
  linarith only [w,h₀]

def tall (t : ℕ) := (Icc 1 (t^5)).biUnion (curve_rows t)

theorem card_tall (h : 0<t) : (tall t).card ≤ 5*t^19 := by
  have v := Finset.card_biUnion_le (s:=Icc 1 (t^5)) (t:=curve_rows t)
  have l := Finset.sum_le_sum (fun b (i : b∈Icc 1 (t^5)) ↦ row_limit i)
  rw [← Finset.sum_mul,Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,
    Nat.card_Icc,Nat.add_sub_cancel,← Finset.mul_sum] at l
  unfold tall
  apply v.trans
  apply Nat.le_of_mul_le_mul_right _ (show 0<t^14 by positivity)
  linarith only [l,Nat.mul_le_mul_left (t^9) (sum_all t),
    Nat.pow_le_pow_right h (by decide : 19≤33)]

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.square_sum
#print axioms A366724.Sweetgum.sum_all
#print axioms A366724.Sweetgum.in_rows
#print axioms A366724.Sweetgum.row_limit
#print axioms A366724.Sweetgum.card_tall
end

/- SweetgumSelect -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

def sectionBox (t m : ℕ) := (Icc 1 (t^23)).filter (fun d : ℕ ↦ (m:ℤ)^7∣Clover.form d)

theorem sectionBox_sub (t m : ℕ) : sectionBox t m ⊆ bucket (t^4) m := by
  intro d h
  obtain ⟨e,w⟩ := mem_filter.mp h
  obtain ⟨a,b⟩ := mem_Icc.mp e
  apply mem_filter.mpr
  refine ⟨mem_Icc.mpr ⟨a,b.trans ?_⟩,w⟩
  rw [← pow_mul]
  have i := Nat.pos_of_ne_zero (show t≠0 from by
    intro c;rw [c,zero_pow (by decide)] at b;omega)
  exact Nat.pow_le_pow_right i (by decide)

theorem sectionBox_count (h : 0<t) (u : t^19 ≤ m^7) (q : m≤t^7) :
    (sectionBox t m).card ≤ 2*modulus^2*t^11 := by
  have v := modulus_positive
  have w : 0 < m := by
    by_contra! z
    rw [show m=0 by omega,zero_pow (by decide)] at u
    exact (not_lt_of_ge u) (by positivity)
  have l : (sectionBox t m).card ≤ ((range (modulus*m)) ×ˢ (range (modulus*t^4+1))).card := by
    apply Finset.card_le_card_of_injOn (address m)
    · intro x a
      have c := (mem_Icc.mp (mem_filter.mp a).1).2
      have z : modulus*x ≤ m^7*(modulus*t^4) := by
        have b := Nat.mul_le_mul_right (modulus*t^4) u
        linarith only [b,Nat.mul_le_mul_left modulus c]
      exact mem_product.mpr ⟨mem_range.mpr (Nat.mod_lt _ (by positivity)),
        mem_range.mpr (Nat.lt_succ_of_le (Nat.div_le_of_le_mul z))⟩
    intro x a y b e
    exact injective_address (sectionBox_sub t m a) (sectionBox_sub t m b) e
  rw [card_product,card_range,card_range] at l
  have i : modulus*t^4+1 ≤ 2*(modulus*t^4) := by
    have v : 0 < modulus*t^4 := by positivity
    omega
  refine l.trans ?_
  have y := Nat.mul_le_mul (Nat.mul_le_mul_left modulus q) i
  linarith only [y]


theorem enough (v : threshold ≤ t) (e : t^19 < d) (h : Ironwood.Necessary d) :
    t^19 ≤ Ironwood.root7 (Ironwood.size d)^7 := by
  let H := Ironwood.root7 (Ironwood.size d)
  let C : ℕ := 16384*21332104302730035^6
  have p : C^7≤t^19 := (show C^7≤threshold^19 by decide +kernel).trans (Nat.pow_le_pow_left v 19)
  by_contra! q
  have b := Nat.pow_le_pow_left (maximum h) 7
  change (d^2)^7 ≤ (C*H^13)^7 at b
  rw [mul_pow,← pow_mul,← pow_mul,mul_comm 13,pow_mul H] at b
  have u := b.trans (Nat.mul_le_mul p (Nat.pow_le_pow_left q.le 13))
  have w : (t^19)^14 < d^14 := Nat.pow_lt_pow_left e (by decide)
  exact w.not_ge (by rw [show (t^19)^14=t^19*(t^19)^13 by ring];exact u)

theorem select (f : 2≤t) (y : 0<k) (l : t^19≤k^7) :
    (∃ p : ℕ, p.Prime ∧ t^4≤p ∧ p∣k) ∨
    ∃ m : ℕ, 1 ≤ m ∧ m≤t^7 ∧ t^19 ≤ m^7 ∧ m∣k := by
  by_cases p : ∃ p : ℕ, p.Prime ∧ t^4≤p ∧ p∣k
  · exact .inl p
  right
  have g : ∃ m : ℕ, t^19 ≤ m^7 ∧ m∣k := ⟨k,l,dvd_rfl⟩
  let m := Nat.find g
  obtain ⟨b,h⟩ := Nat.find_spec g
  change t^19 ≤ m^7 at b
  change m∣k at h
  have a := Nat.pos_of_dvd_of_pos h y
  refine ⟨m,a,?_,b,h⟩
  by_contra! i
  have l₀ : t≤t^7 := Nat.le_self_pow (by decide) _
  obtain ⟨q,w,r⟩ := Nat.exists_prime_and_dvd (show m≠1 by omega)
  have j : q<t^4 := lt_of_not_ge (fun e ↦ p ⟨q,w,e,r.trans h⟩)
  have u := Nat.div_lt_self a w.one_lt
  have s : m/q≤t^3 := by
    by_contra! x
    apply Nat.find_min g u
    refine ⟨?_,(Nat.div_dvd_of_dvd r).trans h⟩
    apply le_trans _ (Nat.pow_le_pow_left x.le 7)
    rw [← pow_mul]
    exact Nat.pow_le_pow_right (by omega) (by decide)
  have t₀ := Nat.mul_le_mul s j.le
  rw [Nat.div_mul_cancel r,← pow_add] at t₀
  exact i.not_ge t₀

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.sectionBox_sub
#print axioms A366724.Sweetgum.sectionBox_count
#print axioms A366724.Sweetgum.enough
#print axioms A366724.Sweetgum.select
end

/- SweetgumOptions -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem over (l : threshold≤t) (b : 480<d) (v : d≤t^23)
    (f : p.Prime) (g : t^19 < p) (c : (p:ℤ)^7∣Clover.form d) :
    ∃ m : ℕ, 1 ≤ m ∧ m≤t^5 ∧ d∈curve_rows t m := by
  obtain ⟨s,r⟩ := very_large l
  have w := Nat.pow_lt_pow_left g (by decide : (7:ℕ)≠0)
  rw [← pow_mul] at w
  have u := size_QG b
  have q : modulus < p := lt_trans s (lt_of_le_of_lt (Nat.le_self_pow (by decide) _) g)
  rcases split_value f q c with a|a
  · have h := (Int.le_of_dvd u.1.1 a).trans (upper_Q b)
    have j : p^7 ≤ 16*d^4 := by exact_mod_cast h
    have k := j.trans (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left v 4))
    have o : 16≤t^41 := (show 16≤t by omega).trans (Nat.le_self_pow (by decide) _)
    have y := k.trans (Nat.mul_le_mul_right _ o)
    rw [← pow_mul,← pow_add] at y
    exact (not_lt_of_ge y w).elim
  obtain ⟨m,i⟩ := a
  have t₀ : 0 < p := f.pos
  have z : 0 < m := pos_of_mul_pos_right (i ▸ u.2.1 : 0<(p:ℤ)^7*m) (by positivity)
  have h : m≤(t:ℤ)^5 := by
    apply le_of_mul_le_mul_left _ (show 0<(p:ℤ)^7 by positivity)
    rw [← i]
    have v₀ : (d:ℤ)^6≤((t:ℤ)^23)^6 := by exact_mod_cast Nat.pow_le_pow_left v 6
    have y : (t:ℤ)^133≤(p:ℤ)^7 := by exact_mod_cast w.le
    linarith only [u.2.2,v₀,mul_le_mul_of_nonneg_right y (show 0≤(t:ℤ)^5 by positivity)]
  refine ⟨m.toNat,by omega,?_,(in_rows _ _ _).mpr ⟨⟨b,v⟩,p,g,?_⟩⟩
  · have s₀ : m≤↑(t^5:ℕ) := by rwa [Nat.cast_pow]
    omega
  rw [Int.toNat_of_nonneg z.le,mul_comm,i]

def inner (t : ℕ) := (Icc (t^4) (t^19) |>.filter Nat.Prime).biUnion (sectionBox t)
def outer (t : ℕ) := ((Icc 1 (t^7)).filter (fun m ↦ t^19 ≤ m^7)).biUnion (sectionBox t)
def options (t : ℕ) := Icc 1 (t^19) ∪ (outer t ∪ (inner t ∪ tall t))

theorem allowed (h : threshold≤t) (b : t^19 < d) (a : d≤t^23)
    (c : Ironwood.Necessary d) : d∈options t := by
  obtain ⟨g,l⟩ := very_large h
  have x : 480<d := lt_of_le_of_lt (l.le.trans (Nat.le_self_pow (by decide) t)) b
  have y := enough h b c
  have r (k : ℕ) (c₀ : k∣Ironwood.root7 (Ironwood.size d)) :
      (k:ℤ)^7∣Clover.form d := by
    rw [← Nat.cast_pow,Int.natCast_dvd]
    exact (pow_dvd_pow_of_dvd c₀ 7).trans c.divisor7
  have f (k : ℕ) (e : k∣Ironwood.root7 (Ironwood.size d)) :
      d∈sectionBox t k := mem_filter.mpr ⟨mem_Icc.mpr ⟨by omega,a⟩,r k e⟩
  have q : 0 < Ironwood.root7 (Ironwood.size d) := lt_of_lt_of_le (by decide) c.factor7
  apply mem_union_right
  rcases select (by omega : 2≤t) q y with ⟨p,m,j,k⟩|⟨p,i,j,w,k⟩
  · apply mem_union_right
    rcases le_or_gt p (t^19) with e|e
    · exact mem_union_left _ (mem_biUnion.mpr ⟨p,mem_filter.mpr ⟨mem_Icc.mpr ⟨j,e⟩,m⟩,f p k⟩)
    obtain ⟨u,w,z,v⟩ := over h x a m e (r p k)
    exact mem_union_right _ (mem_biUnion.mpr ⟨u,mem_Icc.mpr ⟨w,z⟩,v⟩)
  exact mem_union_left _ (mem_biUnion.mpr ⟨p,mem_filter.mpr ⟨mem_Icc.mpr ⟨i,j⟩,w⟩,f p k⟩)

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.over
#print axioms A366724.Sweetgum.allowed
end

/- SweetgumBounds -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem inner_card (h : threshold≤t) : (inner t).card ≤ 10*t^19 := by
  let S := (Icc (t^4) (t^19)).filter Nat.Prime
  obtain ⟨s,p⟩ := very_large h
  have y : S.card ≤ t^19 := by
    apply (Finset.card_filter_le _ _).trans
    rw [Nat.card_Icc]
    have x : 0<t^4 := by positivity
    omega
  have f (u : ℕ) (k : u∈S) : (sectionBox t u).card ≤ 10 := by
    obtain ⟨r,q⟩ := mem_filter.mp k
    have a := (mem_Icc.mp r).1
    have j := s.trans_le ((Nat.le_self_pow (by decide : (4:ℕ)≠0) t).trans a)
    exact (Finset.card_le_card (sectionBox_sub _ _)).trans (prime_count q j a)
  rw [mul_comm]
  exact (sum_count S _ 10 f).trans (Nat.mul_le_mul_right _ y)


theorem outer_card (h : threshold≤t) : (outer t).card ≤ t^19 := by
  have p := (very_large h).2
  have v : 0<t := by omega
  let V := (Icc 1 (t^7)).filter (fun m ↦ t^19 ≤ m^7)
  have b : V.card ≤ t^7 := by
    apply (Finset.card_filter_le _ _).trans
    rw [Nat.card_Icc];omega
  have x := sum_count V (sectionBox t) (2*modulus^2*t^11)
    (fun _ i ↦ sectionBox_count v (mem_filter.mp i).2 (mem_Icc.mp (mem_filter.mp i).1).2)
  apply (x.trans (Nat.mul_le_mul_right _ b)).trans
  unfold threshold at h
  linarith only [Nat.mul_le_mul_right (t^18) h]

theorem card_options (h : threshold≤t) : (options t).card ≤ 17*t^19 := by
  unfold options
  apply (Finset.card_union_le _ _).trans
  rw [Nat.card_Icc,Nat.add_sub_cancel]
  have x := card_tall (show 0<t from lt_trans (by decide) (very_large h).2)
  have y := inner_card h
  have z := outer_card h
  have i := Finset.card_union_le (outer t) (inner t ∪ tall t)
  have j := Finset.card_union_le (inner t) (tall t)
  omega

theorem include_options (h : threshold≤t) (a : n≤t^23) :
    exceptional n ⊆ options t := by
  intro d j
  obtain ⟨⟨f,l⟩,v,x,y,p,q,m,e⟩ := (appears _ _).mp j
  rcases le_or_gt d (t^19) with b|b
  · exact mem_union_left _ (mem_Icc.mpr ⟨f,b⟩)
  rcases Ironwood.physical p q (by omega : (0:ℤ)<d) m e with w|w
  · exact (v w).elim
  exact allowed h b (l.trans a) w

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.inner_card
#print axioms A366724.Sweetgum.outer_card
#print axioms A366724.Sweetgum.card_options
#print axioms A366724.Sweetgum.include_options
end

/- SweetgumFinal -/
section
namespace A366724.Sweetgum
open Finset Hinge Yarrow Mulberry
noncomputable section

variable {x y d k g t m n p u v w l z : ℕ}

theorem enlarge (h : 480<t) : 17*t^19≤18*(t-1)^19 := by
  have z : (17:ℤ)*(t:ℤ)^19 ≤ 18*((t:ℤ)-1)^19 := by
    obtain ⟨x,s,e⟩ := exists_nonneg_add_of_le (show (480:ℤ)≤t by omega)
    rw [← e]
    apply sub_nonneg.mp
    ring_nf
    positivity
  have y : (17:ℤ)*(t:ℤ)^19≤18*(↑(t-1:ℕ):ℤ)^19 := by rw [Nat.cast_sub (by omega),Nat.cast_one];exact z
  exact_mod_cast y

def ceil23 (n : ℕ) := Nat.find (show ∃ t : ℕ, n≤t^23 from ⟨n,Nat.le_self_pow (by decide) _⟩)

theorem ceil23_bounds (x : threshold^23≤n) :
    threshold ≤ ceil23 n ∧ n≤(ceil23 n)^23 ∧ (ceil23 n-1)^23<n := by
  have v : 480 < threshold := (very_large (t:=threshold) le_rfl).2
  have m : ∃ t : ℕ, n≤t^23 := ⟨n,Nat.le_self_pow (by decide) _⟩
  have y : n≤(ceil23 n)^23 := Nat.find_spec m
  have i : threshold ≤ ceil23 n := (Nat.pow_le_pow_iff_left (by decide : (23:ℕ)≠0)).mp (x.trans y)
  exact ⟨i,y,lt_of_not_ge (Nat.find_min m (show ceil23 n-1 < ceil23 n by omega))⟩


theorem count23 (h : threshold≤t) (a : n≤t^23) : (exceptional n).card ≤ 17*t^19 :=
  (card_le_card (include_options h a)).trans (card_options h)

theorem power23 (x : threshold^23≤n) :
    (exceptional n).card^23 ≤ 18^23*n^19 := by
  obtain ⟨h,v,b⟩ := ceil23_bounds x
  have y := (count23 h v).trans (enlarge (very_large h).2)
  apply (Nat.pow_le_pow_left y 23).trans
  rw [mul_pow,← pow_mul,show (19:ℕ)*23=23*19 by decide,pow_mul]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left b.le 19)

def sparse_region (d : ℕ) := ∀ t : ℕ, threshold≤t → d≤t^23 → d∈options t

theorem either (h : 0<d) {a u : ℤ} (f : 0<a) (w : 0<u)
    (p : 1000000 < 2*u+d) (e : Fork.AP a u d 1) : Twin d ∨ sparse_region d := by
  by_cases y : Twin d
  · exact .inl y
  right
  intro t k i
  have b : d∈exceptional d := (appears _ _).mpr ⟨⟨h,le_rfl⟩,y,a,u,f,w,p,e⟩
  exact include_options k i b

theorem sparse_bound (n : ℕ) (h : threshold^23≤n) (U : Finset ℕ)
    (q : ∀ d∈U, d≤n ∧ sparse_region d) : U.card^23≤18^23*n^19 := by
  obtain ⟨p,a,b⟩ := ceil23_bounds h
  have v : U ⊆ options (ceil23 n) := by
    intro x w
    exact (q x w).2 _ p ((q x w).1.trans a)
  have y := ((card_le_card v).trans (card_options p)).trans (enlarge (very_large p).2)
  apply (Nat.pow_le_pow_left y 23).trans
  rw [mul_pow,← pow_mul,show (19:ℕ)*23=23*19 by decide,pow_mul]
  exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left b.le 19)

theorem count_ap (n : ℕ) (h : threshold^23≤n) (U : Finset ℕ)
    (q : ∀ d∈U, 0<d ∧ d≤n ∧ (¬Two d) ∧ ∃ a u : ℤ, 0<a ∧ 0<u ∧
      1000000<2*u+d ∧ Stone.P a+Stone.P (a+2*u+d)=2*Stone.P (a+u+d)) :
    U.card^23≤18^23*n^19 := by
  apply sparse_bound _ h
  intro d j
  obtain ⟨a,b,c,x,u,f,w,p,e⟩ := q d j
  have t : Fork.AP x u d 1 := by
    unfold Fork.AP
    rw [show x+1*(u+d)+1*u=x+2*u+d by ring,show x+1*(u+d)=x+u+d by ring]
    exact e
  exact ⟨b,(either a f w p t).resolve_left (fun y ↦ c y.two)⟩

end
end A366724.Sweetgum
#print axioms A366724.Sweetgum.enlarge
#print axioms A366724.Sweetgum.ceil23_bounds
#print axioms A366724.Sweetgum.count23
#print axioms A366724.Sweetgum.power23
#print axioms A366724.Sweetgum.either
#print axioms A366724.Sweetgum.sparse_bound
#print axioms A366724.Sweetgum.count_ap
end
