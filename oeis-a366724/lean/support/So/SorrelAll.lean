import SorrelCore

/- SorrelThree -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

abbrev Nine := ZMod 9

theorem first9 : ∀ i j k : Nine,
    i^3-2523*i+48778=j^2 → k^2=2+2*i → i=8 := by decide +kernel

theorem second81 : ∀ j : ZMod 81, j^2 ≠ 27 := by decide +kernel

theorem nine_chord {a : ℤ} (q : 9∣d) (h : ¬3∣u) :
    (chord d u a:Nine)=2 := by
  have g : (d:Nine)=0 := (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr q
  have i : 6*(u:Nine)^2=6 := by
    have m : 3*(u:Nine) ≠ 0 := by
      intro e
      have f : 9∣3*u := (ZMod.intCast_zmod_eq_zero_iff_dvd (3*u) 9).mp
        (by push_cast;exact e)
      omega
    exact (show ∀ t : Nine, 3*t≠0 → 6*t^2=6 by decide) _ m
  unfold chord
  push_cast
  rw [g,show (36:Nine)=0 by decide,show (72:Nine)=0 by decide,
    show (42:Nine)=6 by decide,i]
  ring_nf
  decide

theorem nine_index {a v : ℤ} (q : 9∣d) (h : ¬3∣u) (f : rhs d j=k^2)
    (b : v^2=chord d u a+2*j) : 9∣j-8 := by
  have m := congrArg (Int.cast (R:=Nine)) f
  have n := congrArg (Int.cast (R:=Nine)) b
  unfold rhs Hinge.a Hinge.b at m
  push_cast at m n
  rw [nine_chord q h] at n
  rw [show (d:Nine)=0 from (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mpr q] at m
  have t := first9 j k v (by linear_combination m) n
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd (j-8) 9).mp (by push_cast;rw [t,sub_self])

theorem residue81 (q : 9∣d) (h : 9∣j-8) : (↑(rhs d j:ℤ):ZMod 81)=27 := by
  obtain ⟨x,rfl⟩ := q
  obtain ⟨y,e⟩ := h
  rw [show j=8+9*y by omega]
  unfold rhs Hinge.a Hinge.b
  push_cast
  ring_nf
  rw [show (29106:ZMod 81)=27 by decide,
    show (20979:ZMod 81)=0 by decide,
    show (139968:ZMod 81)=0 by decide,
    show (105705:ZMod 81)=0 by decide,
    show (118098:ZMod 81)=0 by decide,
    show (1944:ZMod 81)=0 by decide,
    show (729:ZMod 81)=0 by decide,
    show (326592:ZMod 81)=0 by decide,
    show (178524:ZMod 81)=0 by decide,
    show (1119744:ZMod 81)=0 by decide,
    show (275562:ZMod 81)=0 by decide]
  ring

theorem no_nine {a : ℤ} (p : 480<d) (q : 9∣d) (h : ¬3∣u) :
    ¬ Preimage d (chord d u a) := by
  rintro ⟨i,j,f,s⟩
  obtain ⟨l,b⟩ := slope_square p f s
  have t := residue81 q (nine_index q h f b)
  rw [f,Int.cast_pow] at t
  exact second81 _ t

end
end A366724.Sorrel
#print axioms A366724.Sorrel.first9
#print axioms A366724.Sorrel.second81
#print axioms A366724.Sorrel.nine_chord
#print axioms A366724.Sorrel.nine_index
#print axioms A366724.Sorrel.residue81
#print axioms A366724.Sorrel.no_nine
end

/- SorrelRestricted -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

def Restricted (v g : ℤ) :=
  ∀ a : ℕ, (a:ℤ)∣v → IsCoprime (a:ℤ) (224443*g) → a∣6

theorem divisor_six {a : ℕ} (z : ¬ 4∣a) (w : ¬9∣a)
    (x : ∀ p : ℕ, p.Prime → p ∣ a → p ∣ 12) : a∣6 := by
  let d := a.gcd 6
  have f : d ∣ a := Nat.gcd_dvd_left _ _
  have g : d ∣ 6 := Nat.gcd_dvd_right _ _
  have q : d*(a/d)=a := Nat.mul_div_cancel' f
  by_cases h : a/d=1
  · rw [h,mul_one] at q
    exact q ▸ g
  obtain ⟨p,r,i⟩ := Nat.exists_prime_and_dvd h
  have e := i.trans (Nat.div_dvd_of_dvd f)
  have k := x p r e
  have v : p ∣ 6 := by
    have u := r.dvd_mul.mp (show p∣2*6 from k)
    exact u.elim (fun c ↦ c.trans (by decide)) id
  have j : p*p∣a := by
    conv => rhs;rw [← q]
    exact mul_dvd_mul (show p∣d from Nat.dvd_gcd e v) i
  rcases r.dvd_mul.mp (show p∣2*3 from v) with t|t
  · rw [(Nat.prime_dvd_prime_iff_eq r (by decide)).mp t] at j
    exact (z j).elim
  rw [(Nat.prime_dvd_prime_iff_eq r (by decide)).mp t] at j
  exact (w j).elim

theorem restrict {a v g : ℤ} (h : 480<g*v) (c : IsCoprime u v)
    (w : Support v g) (t : allowed (g*v) a (g*u))
    (b : Preimage (g*v) (chord (g*v) (g*u) a)) : Restricted v g := by
  intro n y i
  apply divisor_six
  · intro f
    have d : (4:ℤ) ∣ g*v := dvd_mul_of_dvd_right ((show (4:ℤ) ∣ n by exact_mod_cast f).trans y) _
    unfold allowed at t
    omega
  · intro f
    have n₀ : (9:ℤ) ∣ n := by exact_mod_cast f
    have d : (9:ℤ) ∣ g*v := dvd_mul_of_dvd_right (n₀.trans y) _
    have j : (3:ℤ) ∣ n := dvd_trans (by decide : (3:ℤ) ∣ 9) n₀
    apply no_nine h d _ b
    intro k
    rcases (show Prime (3:ℤ) by norm_num).dvd_mul.mp k with s|s
    · have r := i.isUnit_of_dvd' j (dvd_mul_of_dvd_right s _)
      exact (by decide : ¬ IsUnit (3:ℤ)) r
    have r := c.isUnit_of_dvd' s (j.trans y)
    exact (by decide : ¬ IsUnit (3:ℤ)) r
  intro p k f
  have j : (p:ℤ)∣n := by exact_mod_cast f
  have s := w p k (j.trans y)
  rw [show (2693316:ℤ)*g=12*(224443*g) by ring] at s
  have e : (p:ℤ)∣12 := (i.of_isCoprime_of_dvd_left j).dvd_of_dvd_mul_right s
  exact_mod_cast e

end
end A366724.Sorrel
#print axioms A366724.Sorrel.divisor_six
#print axioms A366724.Sorrel.restrict
end

/- SorrelFinal -/
section
namespace A366724.Sorrel
open Finset Hinge Yarrow Nettle
noncomputable section

open WeierstrassCurve WeierstrassCurve.Affine
variable {d j k u e w : ℤ} {x y z t : ℚ} {R S T : (W d).Point}
variable {P Q U : Base d} {p : ℕ} {r : ZMod p}

def exceptional (a u v g : ℤ) := Heavy (g*v) ∧ allowed (g*v) a (g*u) ∧
    Preimage (g*v) (chord (g*v) (g*u) a) ∧ factorable (g*v) g ∧
    Support v g ∧ Restricted v g

def result (a u v g : ℤ) := Twin (g*v) ∨ exceptional a u v g

theorem conclusion {a v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (c : IsCoprime u v) (e : Fork.AP a u v g) :
    480 < g*v ∧ result a u v g := by
  obtain ⟨q,x⟩ := combined f i j k l c e
  refine ⟨q,?_⟩
  rcases x with t|⟨z,w,y,b,s⟩
  · exact .inl t
  exact .inr ⟨z,w,y,b,s,restrict q c s w y⟩

theorem coprime_case {a v g : ℤ} (f : 0<a) (i : 0<u) (j : 0<v) (k : 0<g)
    (l : 1000000 < g*(2*u+v)) (c : IsCoprime u v) (e : Fork.AP a u v g)
    (r : IsCoprime v (224443*g)) : Twin (g*v) ∨ v∣6 := by
  rcases (conclusion f i j k l c e).2 with t|⟨_,_,_,_,_,s⟩
  · exact .inl t
  have z := s v.toNat (by rw [Int.toNat_of_nonneg j.le]) (by rwa [Int.toNat_of_nonneg j.le])
  right
  rw [← Int.toNat_of_nonneg j.le]
  exact_mod_cast z

theorem primitive {a : ℤ} (f : 0<a) (i : 0<u) (j : 0<d)
    (l : 1000000 < 2*u+d) (c : IsCoprime u d) (e : Fork.AP a u d 1)
    (r : ¬224443∣d) : Twin d := by
  have t : IsCoprime d (224443*1) := by
    rw [mul_one]
    have s : Nat.Prime 224443 := by norm_num
    rw [Int.isCoprime_iff_gcd_eq_one,Int.gcd_eq_natAbs,Nat.gcd_comm]
    exact s.coprime_iff_not_dvd.mpr fun h ↦ r (Int.natCast_dvd.mpr h)
  have v : 1000000 < 1*(2*u+d) := by omega
  have b := (conclusion f i j (by decide) v c e).1
  rcases coprime_case f i j (by decide) v c e t with p|p
  · simpa using p
  have z := Int.le_of_dvd (by decide : (0:ℤ)<6) p
  omega

end
end A366724.Sorrel
#print axioms A366724.Sorrel.conclusion
#print axioms A366724.Sorrel.coprime_case
#print axioms A366724.Sorrel.primitive
end


