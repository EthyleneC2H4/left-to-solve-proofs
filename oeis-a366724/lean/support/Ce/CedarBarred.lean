import CedarRank

/- CedarLocal -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

def marked (x : ZMod 23) := x=8 ∨ x=9 ∨ x=10 ∨ x=11 ∨ x=13 ∨
    x=14 ∨ x=17 ∨ x=20 ∨ x=21 ∨ x=22

instance (x : ZMod 23) : Decidable (marked x) := by unfold marked;infer_instance

def Window (x : ℚ) := ∃ u v : ℤ, (v:ℚ)*x=u ∧ (v:ZMod 23) ≠ 0 ∧
    ∃ s : ZMod 23, marked s ∧ (u:ZMod 23)=s*v

section
variable {B : Type} [CommRing B] (a b u v : B)

def relation :=
  (a-41290*b)^2*u^2-
  2*((a+41290*b)*(41290*a-836102296*b)-2*41290*a*b+2*1784953119340*b^2)*u*v+
  ((41290*a+836102296*b)^2-4*1784953119340*b*(a+41289*b))*v^2

theorem hom (r : B) : relation (r*a) r u v=r^2*relation a 1 u v := by
  unfold relation;ring

def den3 := b*(psi a b)^2
end

local instance p7 : Fact (Nat.Prime 7) := ⟨by decide⟩
local instance p23 : Fact (Nat.Prime 23) := ⟨by decide⟩

set_option maxHeartbeats 10000000 in
theorem at7 : ∀ i j : Fin 7, let a : ZMod 7 := i.val; let b : ZMod 7 := j.val;
    phi a b=41290*den3 a b → a=0 ∧ b=0 := by decide +kernel

set_option maxHeartbeats 45000000 in
set_option maxRecDepth 45000 in
theorem at23 : ∀ i j : Fin 23, let a : ZMod 23 := i.val; let b : ZMod 23 := j.val;
    ∀ k : Fin 23, let c : ZMod 23 := k.val;
    marked c → (a≠0 ∨ b≠0) →
      phi a b≠c*den3 a b ∧ relation c 1 (phi a b) (den3 a b) ≠ 0 := by decide +kernel

theorem not5 : ∀ k : Fin 23, marked k.val → (k.val:ZMod 23) ≠ 41290 := by decide +kernel

theorem separate (h : Window x) : x ≠ 41290 := by
  obtain ⟨u,v,e,w,s,o,t⟩ := h
  rintro rfl
  have j : u=v*41290 := by exact_mod_cast e.symm
  rw [j,Int.cast_mul,Int.cast_ofNat,mul_comm] at t
  have r := not5 ⟨_,s.val_lt⟩
  rw [ZMod.natCast_zmod_val] at r
  exact r o (mul_right_cancel₀ w t.symm)

theorem local23 (P : Base) {s : ZMod 23} (f : marked s) :
    phi (P.u:ZMod 23) P.v ≠ s*den3 (P.u:ZMod 23) P.v ∧
    relation s 1 (phi (P.u:ZMod 23) P.v) (den3 (P.u:ZMod 23) P.v) ≠ 0 := by
  have h := at23 ⟨_,(P.u:ZMod 23).val_lt⟩ ⟨_,(P.v:ZMod 23).val_lt⟩ ⟨_,s.val_lt⟩
  simp only [ZMod.natCast_zmod_val] at h
  apply h f
  by_cases a : (P.v:ZMod 23)=0
  · exact .inl (P.nonvanish a)
  exact .inr a

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.at7
#print axioms A366724.Cedar.MW.at23
#print axioms A366724.Cedar.MW.separate
#print axioms A366724.Cedar.MW.local23
end

/- CedarMissing -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

local instance p7' : Fact (Nat.Prime 7) := ⟨by decide⟩
local instance p23' : Fact (Nat.Prime 23) := ⟨by decide⟩
theorem represents (e : R ≠ 0) (h : Third R) :
    ∃ P : Base, (phi P.u P.v:ℤ)=(den3 P.u P.v:ℤ)*coord R := by
  obtain ⟨T,rfl⟩ := h
  have u : T ≠ 0 := by intro v;apply e;rw [v];simp
  obtain ⟨x,y,f,rfl⟩ := affine u
  obtain ⟨P,rfl,_,_⟩ := model f
  let c := coord (pt f+(pt f+pt f))
  have v : Tripled P.X c := (affine_three f).2
  have m := phi_clear P
  rw [v,mul_assoc] at m
  refine ⟨P,?_⟩
  change (↑(phi P.u P.v:ℤ):ℚ)=↑(den3 P.u P.v:ℤ)*c
  unfold den3
  rw [Int.cast_mul,Int.cast_pow,← psi_clear P,← m]
  ring

theorem missingA : ¬Third A := by
  intro h
  obtain ⟨P,r⟩ := represents (R:=A) (Point.some_ne_zero _) h
  change (↑(phi P.u P.v:ℤ):ℚ)=↑(den3 P.u P.v:ℤ)*41290 at r
  have e : phi P.u P.v=41290*den3 P.u P.v := by
    rw [mul_comm] at r
    exact_mod_cast r
  have z := congrArg (Int.castRingHom (ZMod 7)) e
  simp only [den3,phi,psi,Elm.F,der,map_mul,map_pow,map_sub,map_add,map_ofNat,Int.coe_castRingHom] at z
  have y := at7 ⟨_,(P.u:ZMod 7).val_lt⟩ ⟨_,(P.v:ZMod 7).val_lt⟩
  simp only [ZMod.natCast_zmod_val] at y
  exact P.nonvanish (p:=7) (y z).2 (y z).1

theorem missing (p : y^2=cubic x) (h : Window x) : ¬Third (pt p) := by
  intro f
  obtain ⟨P,r⟩ := represents (R:=pt p) (Point.some_ne_zero _) f
  obtain ⟨u,v,e,w,s,o,t⟩ := h
  change (↑(phi P.u P.v:ℤ):ℚ)=↑(den3 P.u P.v:ℤ)*x at r
  have m : phi P.u P.v*v=u*den3 P.u P.v := by
    apply (Int.cast_injective (α:=ℚ))
    rw [Int.cast_mul,Int.cast_mul,r,← e]
    ring
  have z := congrArg (Int.castRingHom (ZMod 23)) m
  simp only [Int.coe_castRingHom,Int.cast_mul,t] at z
  rw [mul_right_comm] at z
  have b := mul_right_cancel₀ w z
  apply (local23 P o).1
  simpa only [den3,phi,psi,Elm.F,der,Int.cast_mul,Int.cast_pow,Int.cast_sub,Int.cast_add,
    Int.cast_ofNat] using b

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.represents
#print axioms A366724.Cedar.MW.missingA
#print axioms A366724.Cedar.MW.missing
end

/- CedarBarrier -/
section
namespace A366724.Cedar.MW
noncomputable section
open WeierstrassCurve WeierstrassCurve.Affine
variable {P Q : Base} {x y z t m : ℚ} {R S : W.Point}

local instance p23b : Fact (Nat.Prime 23) := ⟨by decide⟩

theorem steps (p : y^2=cubic x) (e : x≠41290) :
    relation x 1 (step x y 41290 6136320) 1=0 ∧
    relation x 1 (step x y 41290 (-6136320)) 1=0 := by
  obtain ⟨t,f⟩ := both p e
  unfold topQ midQ at t
  unfold midQ at f
  unfold relation
  constructor
  · linear_combination (step x y 41290 6136320+30000)*f-t
  linear_combination (step x y 41290 (-6136320)+30000)*f-t

theorem deny_pair (h : Window x) (q : R ≠ 0) (k : relation x 1 (coord R) 1=0) :
    ¬Third R := by
  intro z
  obtain ⟨P,f⟩ := represents q z
  obtain ⟨u,v,e,w,s,o,t⟩ := h
  have p : relation u v (phi P.u P.v) (den3 P.u P.v)=0 := by
    apply (Int.cast_injective (α:=ℚ))
    rw [Int.cast_zero]
    have b : relation (u:ℚ) v ↑(phi P.u P.v:ℤ) ↑(den3 P.u P.v:ℤ)=0 := by
      rw [← e,f,hom]
      unfold relation at k ⊢
      linear_combination (v:ℚ)^2*(↑(den3 P.u P.v:ℤ):ℚ)^2*k
    unfold relation at b ⊢
    push_cast
    linear_combination b
  have r : relation (u:ZMod 23) v (phi (P.u:ZMod 23) P.v) (den3 (P.u:ZMod 23) P.v)=0 := by
    have m := congrArg (Int.castRingHom (ZMod 23)) p
    simp only [den3,phi,psi,Elm.F,der,relation,map_add,map_sub,map_mul,map_pow,map_ofNat,
      map_zero,Int.coe_castRingHom] at m
    exact m
  rw [t,mul_comm s,hom] at r
  exact (mul_ne_zero (pow_ne_zero 2 w) (local23 P o).2) r

theorem barrier (p : y^2=cubic x) (h : Window x) : False := by
  have e := separate h
  obtain ⟨m,n⟩ := steps p e
  rcases divide (pt p) with f|f|f|f
  · exact missingA f
  · exact missing p h f
  · exact deny_pair h (different_X p fixed e) (by rw [addition p fixed e];exact m) f
  have t : (-6136320:ℚ)^2=cubic 41290 := by rw [neg_sq];exact fixed
  rw [sub_eq_add_neg,A,negate] at f
  exact deny_pair h (different_X p t e) (by rw [addition p t e];exact n) f

end
end A366724.Cedar.MW
#print axioms A366724.Cedar.MW.steps
#print axioms A366724.Cedar.MW.deny_pair
#print axioms A366724.Cedar.MW.barrier
end
