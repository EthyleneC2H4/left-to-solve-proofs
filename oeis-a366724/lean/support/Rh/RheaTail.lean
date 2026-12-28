import RheaCore

/- RheaHigh -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x d e f : ℕ} {a b c t : ℤ} {U V : Piece}

def full (v : ℕ) := 64*(v+1)^6
def level (v : ℕ) := 2228224*((v:ℤ)+1)^25

theorem size_slot (h : 5 ≤ v) (u : U ∈ items v) : U.mass ≤ full v := by
  obtain ⟨j,y,g⟩ := List.mem_flatMap.mp u
  obtain ⟨i,k,rfl⟩ := List.mem_map.mp g
  rw [List.mem_range] at k y
  let T : ℤ := j+1
  let w : ℤ := (v:ℤ)-T
  have w₀ : 0≤w := by unfold w T;omega
  have w₁ : w ≤ v := by unfold w T;omega
  have j₀ : 1 ≤ T := by unfold T;omega
  have j₁ : T ≤ v := by unfold T;omega
  have i₀ : (i:ℤ)<T := by unfold T;omega
  have m := slot (by omega : 2 ≤ v) j₀ j₁ (Int.natCast_nonneg i) i₀ w₀ w₁
  have L : (5:ℤ) ≤ v := by omega
  have y₀ := m.tight
  unfold fee at y₀
  have j₂ := mul_nonneg (show 0 ≤ T by omega) (show 0 ≤ T-1 by omega)
  have i₁ := mul_nonneg (Int.natCast_nonneg i) (show 0 ≤ T-1 by omega)
  have l : 0≤T*(T-1)*(T-2) := by
    rcases eq_or_lt_of_le j₀ with e|e
    · rw [← e];norm_num
    exact mul_nonneg j₂ (by omega)
  have q := pow_le_pow_left₀ (show 0≤T by omega) j₁ 3
  have z : |offset T i w| ≤ 8*((v:ℤ)+1)^3 := by
    rw [abs_le]
    unfold offset
    have t := mul_le_mul_of_nonneg_right i₀.le (show 0 ≤ T-1 by omega)
    have g := Int.natCast_nonneg v
    constructor <;> linarith only [t,q,L,j₀,w₀,w₁,l,i₁,m.positive,y₀,
      pow_nonneg g 3,pow_le_pow_left₀ (by decide) L 2]
  have d : 29*gain T i^2 ≤ 64*((v:ℤ)+1)^6 := by
    have e := pow_le_pow_left₀ m.positive.le y₀ 2
    have b := mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (by decide)
      (by omega : (6:ℤ) ≤ v+1) 2) (by positivity : 0 ≤ ((v:ℤ)+1)^4)
    linarith only [e,b,show 0≤((v:ℤ)+1)^4 by positivity]
  have a := pow_le_pow_left₀ (abs_nonneg _) z 2
  rw [sq_abs] at a
  have u : |offset T i w^2-29*gain T i^2| ≤ 64*((v:ℤ)+1)^6 := by
    rw [abs_le]
    constructor <;> linarith only [a,d,sq_nonneg (offset T i w),sq_nonneg (gain T i)]
  change (offset T i w^2-29*gain T i^2).natAbs ≤ full v
  unfold full
  rw [← Int.ofNat_le,Int.natCast_natAbs]
  push_cast
  exact u

theorem next (t : 180 ≤ v) :
    ((v:ℤ)+1+1)^50 ≤ 5*((v:ℤ)+1)^50 := by
  have h : 181*((v:ℤ)+1+1) ≤ 182*((v:ℤ)+1) := by omega
  have m := pow_le_pow_left₀ (by positivity) h 50
  rw [mul_pow,mul_pow] at m
  apply le_of_mul_le_mul_left _ (show 0 < (181:ℤ)^50 by decide)
  refine m.trans ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (by decide +kernel) (by positivity)

set_option maxRecDepth 5000 in
theorem powers (t : 180 ≤ v) : level v^2 < (5:ℤ)^v := by
  induction v,t using Nat.le_induction with
  | base => decide +kernel
  | succ v t ih =>
    rw [pow_succ 5 v]
    rw [level,mul_pow,← pow_mul] at ih ⊢
    rw [Nat.cast_succ]
    have q := mul_le_mul_of_nonneg_left (next t) (sq_nonneg (2228224:ℤ))
    change 2228224^2*((v:ℤ)+1)^50 < (5:ℤ)^v at ih
    change 2228224^2*((v:ℤ)+1+1)^50 < (5:ℤ)^v*5
    exact q.trans_lt (by linarith only [ih])

theorem enough (h : 179 ≤ v) : level v < start v := by
  rcases eq_or_lt_of_le h with h|h
  · subst v;decide +kernel
  have g := powers (show 180 ≤ v by omega)
  have z : 5^v ≤ start v^2 := by
    have k : 5^v ≤ (5^((v+1)/2))^2 := by
      rw [← pow_mul]
      exact pow_le_pow_right₀ (by decide) (by omega)
    exact k.trans (Nat.pow_le_pow_left (le_max_right _ _) _)
  have t := g.trans_le (by exact_mod_cast z : (5:ℤ)^v ≤ (start v:ℤ)^2)
  exact lt_of_not_ge (fun f ↦ t.not_ge (pow_le_pow_left₀ (Int.natCast_nonneg (start v)) f 2))

end
end A366724.Rhea
#print axioms A366724.Rhea.size_slot
#print axioms A366724.Rhea.next
#print axioms A366724.Rhea.powers
#print axioms A366724.Rhea.enough
end

/- RheaAbove -/
section
namespace A366724.Rhea
open Finset 
noncomputable section

open Dell Linn
variable {p v r s i j x d e f : ℕ} {a b c t : ℤ} {U V : Piece}

theorem off (v₀ : 179 ≤ v) : dense v (full v)=false := by
  apply decide_eq_false
  have g : maxA v ≤ 6*((v:ℤ)+1)^2 := by
    unfold maxA
    linarith only [show (179:ℤ) ≤ v by omega]
  have n : 0 ≤ maxA v := by unfold maxA;positivity
  have m : 0 ≤ fee3 v := by unfold fee3;positivity
  have y := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ n g 2)
    (by positivity : 0 ≤ 2*fee3 v*(full v:ℤ)^3)
  apply not_le_of_gt
  apply lt_of_le_of_lt y
  rw [show 2*fee3 v*(full v:ℤ)^3*(6*((v:ℤ)+1)^2)^2=144*level v by
    unfold fee3 full level
    push_cast
    generalize (v:ℤ)+1=z
    ring]
  exact mul_lt_mul_of_pos_left (enough v₀) (by decide)

theorem none (v₀ : 179 ≤ v) {U : Piece} (h : Wanted v 0 v U r) : False := by
  have p : U ∈ items v := by
    simpa only [slots,zero_add,items] using spec h
  have g := (Nat.le_of_dvd (Nat.pos_of_ne_zero h.2.1) h.2.2.1).trans
    (size_slot (by omega) p)
  have e := more h.2.2.2 g
  rw [off v₀] at e
  contradiction

theorem above (h : 179 ≤ v) : Done v := by
  let g : Grid := ⟨1,full v+1,1,1,0⟩
  have w : g.fit v := by
    change 0<1 ∧ (2*((1:ℕ):ℤ)+1)*fee3 v ≤ start v ∧ 0<full v+1 ∧ dense v (full v+1-1)=false
    refine ⟨by decide,?_,by omega,off h⟩
    push_cast
    unfold fee3
    linarith only [start_enough v,show 0 < ((v:ℤ)+1)^3 by positivity]
  exact ⟨g,0,w,⟨fun e ↦ (none h e).elim,fun a ↦ (none h a).elim⟩⟩

end
end A366724.Rhea
#print axioms A366724.Rhea.off
#print axioms A366724.Rhea.none
#print axioms A366724.Rhea.above
end
