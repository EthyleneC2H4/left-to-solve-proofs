import AmpleWitness
import Mathlib.Tactic.NormNum.Prime

/- SpruceNorm -/
section
namespace A366724.Spruce
open Finset 
noncomputable section

open Ample
variable {x y m z q t u v d h b c : ℤ} {p n : ℕ}

def pass (q m : ℤ) := ∀ p : ℕ, p.Prime → (p:ℤ) ∣ m → jacobiSym q p ≠ -1

theorem norm (r : m ∣ d*(u^2-q*v^2))
    (g : ∀ p : ℕ, p.Prime → (p:ℤ) ∣ d*v → jacobiSym q p ≠ -1) : pass q m := by
  intro p a e j
  let : Fact p.Prime := ⟨a⟩
  have k := Nat.prime_iff_prime_int.mp a
  rcases k.dvd_or_dvd (e.trans r) with l|l
  · exact g p a (dvd_mul_of_dvd_left l _) j
  have y : (v:ZMod p) ≠ 0 := fun h ↦ g p a
    (dvd_mul_of_dvd_right ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h) _) j
  have w := (ZMod.intCast_zmod_eq_zero_iff_dvd _ p).mpr l
  push_cast at w
  apply ZMod.nonsquare_of_jacobiSym_eq_neg_one j
  refine ⟨(u:ZMod p)/(v:ZMod p),?_⟩
  rw [← sq,div_pow,eq_div_iff (pow_ne_zero 2 y)]
  exact (sub_eq_zero.mp w).symm

theorem subtest (w : pass q x) (a : 0 < x)
    (e : x=d*m) (p : 0 < d) : jacobiSym q m.toNat ≠ -1 := by
  intro g
  have r : 0 < m := pos_of_mul_pos_right (e ▸ a) p.le
  obtain ⟨l,s,t,v⟩ := jacobiSym.eq_neg_one_at_prime_divisor_of_eq_neg_one g
  have k := Int.ofNat_dvd.mpr t
  rw [Int.toNat_of_nonneg r.le] at k
  exact w _ s (e.symm ▸ dvd_mul_of_dvd_right k _) v

end
end A366724.Spruce
#print axioms A366724.Spruce.norm
#print axioms A366724.Spruce.subtest
end

/- SpruceSigns -/
section
namespace A366724.Spruce
open Finset 
noncomputable section

open Ample
variable {x y m z q t u v d h b c : ℤ} {p n : ℕ}

def bad (q t : ℤ) : Bool :=
  if q=6 then decide (t=7 ∨ t=11 ∨ t=13 ∨ t=17)
  else decide (t=13 ∨ t=17 ∨ t=19 ∨ t=23)

theorem negative (l : q=6 ∨ q= -6) (w : 0 < m) (r : bad q (m%24)=true) :
    jacobiSym q m.toNat= -1 := by
  rcases l with rfl|rfl
  · simp [bad] at r
    have t : Odd m.toNat := Nat.odd_iff.mpr (by omega)
    rw [jacobiSym.mod_right _ t,show 4*Int.natAbs 6=24 by decide]
    have e : m.toNat%24=7 ∨ m.toNat%24=11 ∨ m.toNat%24=13 ∨ m.toNat%24=17 := by omega
    rcases e with j|j|j|j <;> rw [j] <;> norm_num
  simp only [bad,if_neg (by decide : (-6:ℤ) ≠ 6),decide_eq_true_eq] at r
  have t : Odd m.toNat := Nat.odd_iff.mpr (by omega)
  rw [jacobiSym.mod_right _ t,show 4*Int.natAbs (-6)=24 by decide]
  have e : m.toNat%24=13 ∨ m.toNat%24=17 ∨ m.toNat%24=19 ∨ m.toNat%24=23 := by omega
  rcases e with j|j|j|j <;> rw [j] <;> norm_num

def parts : List ℤ := [1,2,3,4,6,8,12,24]

def probe (q n : ℤ) : Bool :=
  parts.any fun d ↦ decide (n%d=0) && bad q ((n/d)%24)

theorem block (s : q=6 ∨ q= -6) (w : pass q x) (a : 0 < x)
    (h : x ≡ y [ZMOD 576]) : probe q y=false := by
  by_contra! z
  have k := List.any_eq_true.mp (Bool.eq_true_of_not_eq_false z)
  obtain ⟨d,f,v⟩ := k
  obtain ⟨r,b⟩ := Bool.and_eq_true_iff.mp v
  have j : d ∣ y := Int.dvd_of_emod_eq_zero (of_decide_eq_true r)
  have u : 0 < d ∧ d ∣ 24 := by
    simp only [parts,List.mem_cons,List.not_mem_nil,or_false] at f
    rcases f with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> decide
  obtain ⟨m,g⟩ := u.2
  obtain ⟨k,t⟩ := h.symm.dvd
  let z := y/d+24*(m*k)
  have e : x=d*z := by
    unfold z
    rw [mul_add,Int.mul_ediv_cancel' j]
    linear_combination t + 24*k*g
  apply subtest w a e u.1
  apply negative s (pos_of_mul_pos_right (e ▸ a) u.1.le)
  rwa [show z%24=(y/d)%24 by unfold z;omega]

end
end A366724.Spruce
#print axioms A366724.Spruce.negative
#print axioms A366724.Spruce.block
end

/- SpruceTwice -/
section
namespace A366724.Spruce
open Finset 
noncomputable section

open Ample
variable {x y m z q t u v d h b c : ℤ} {p n : ℕ}

set_option maxRecDepth 3800 in
set_option maxHeartbeats 1250000 in
theorem table : ∀ i : Fin 576,
    let x := (i.val:ℤ)
    R x%576=0 ∨ R x%576=72 ∨ R x%576=288 →
    probe (-6) (x+6) || probe 6 (13*x-72) := by decide +kernel

theorem remainders (z : ℤ) : (72*z^2)%576=0 ∨ (72*z^2)%576=72 ∨ (72*z^2)%576=288 := by
  have b : z^2%8=0 ∨ z^2%8=1 ∨ z^2%8=4 := by
    rcases Int.even_or_odd z with ⟨a,rfl⟩|⟨a,rfl⟩ <;>
      rcases Int.even_or_odd a with ⟨v,rfl⟩|⟨v,rfl⟩ <;> ring_nf <;> omega
  omega

theorem combined (b : 6 ≤ x) (e : R x=72*z^2)
    (f : pass (-6) (x+6)) (g : pass 6 (13*x-72)) : False := by
  let i : Fin 576 := ⟨(x%576).toNat,by omega⟩
  have h : x ≡ i.val [ZMOD 576] := by
    change x%576=(i.val:ℤ)%576
    unfold i
    simp only
    omega
  have m : R x ≡ R (i.val:ℤ) [ZMOD 576] :=
    ((((h.pow 4).add ((Int.ModEq.refl 2).mul (h.pow 3))).sub
      ((Int.ModEq.refl 13).mul (h.pow 2))).add ((Int.ModEq.refl 82).mul h)).sub (Int.ModEq.refl 96)
  have v := table i
  dsimp only at v
  rw [← show R x%576=R (i.val:ℤ)%576 from m,e] at v
  have r := v (remainders z)
  rw [block (Or.inr rfl) f (by omega) (h.add (Int.ModEq.refl 6)),
    block (Or.inl rfl) g (by omega) (((Int.ModEq.refl 13).mul h).sub (Int.ModEq.refl 72))] at r
  contradiction

end
end A366724.Spruce
#print axioms A366724.Spruce.table
#print axioms A366724.Spruce.remainders
#print axioms A366724.Spruce.combined
end

/- SpruceDeny -/
section
namespace A366724.Spruce
open Finset 
noncomputable section

open Ample
variable {x y m z q t u v d h b c : ℤ} {p n : ℕ}

theorem main (l : 6 ≤ x) : R x ≠ 72*z^2 := by
  intro e
  apply combined l e
  · apply norm (d:=8) (u:=3*z) (v:=2)
    · exact ⟨x^3-4*x^2+11*x+16,by unfold R at e;linear_combination -e⟩
    intro p h v
    have k : p ∣ 2^4 := by
      rw [show 2^4=(16:ℕ) by decide]
      have : (p:ℤ) ∣ 16 := v
      exact_mod_cast this
    rw [(Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow k)]
    norm_num
  apply norm (d:=8) (u:=507*z) (v:=859)
  · exact ⟨2197*x^3+16562*x^2+63167*x+530002,by unfold R at e;linear_combination -28561*e⟩
  intro p h v
  have k : p ∣ 2^3*859 := by
    rw [show 2^3*859=(6872:ℕ) by decide]
    have : (p:ℤ) ∣ 6872 := v
    exact_mod_cast this
  rcases h.dvd_or_dvd k with y|y
  · rw [(Nat.prime_dvd_prime_iff_eq h (by decide)).mp (h.dvd_of_dvd_pow y)]
    norm_num
  rw [(Nat.prime_dvd_prime_iff_eq h (by norm_num)).mp y]
  norm_num

theorem twice (l : 1 ≤ x) : R x ≠ 2*z^2 := by
  intro e
  have d : 24 ∣ R x := by
    have p : ∀ t : ZMod 24, R t=0 := by decide +kernel
    apply (ZMod.intCast_zmod_eq_zero_iff_dvd _ 24).mp
    unfold R
    push_cast
    exact p _
  rw [e] at d
  have v : 6 ∣ z := by
    have u := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 24).mpr d
    push_cast at u
    have q : ∀ t : ZMod 24, 2*t^2=0 → 4*t=0 := by decide +kernel
    have t : 24 ∣ 4*z := (ZMod.intCast_zmod_eq_zero_iff_dvd _ 24).mp
      (by push_cast;exact q _ u)
    omega
  obtain ⟨k,rfl⟩ := v
  have y : R x=72*k^2 := by rw [e];ring
  rcases lt_or_ge x 6 with h|h
  · have a : k^2 ≤ 9 ∨ 16 ≤ k^2 := by
      rcases le_or_gt k (-4) with u|u
      · right;nlinarith
      rcases le_or_gt 4 k with t|t
      · right;nlinarith
      left
      nlinarith [show -3 ≤ k by omega,show k ≤ 3 by omega]
    interval_cases x <;> norm_num [R] at y <;> omega
  exact main h y

end
end A366724.Spruce
#print axioms A366724.Spruce.main
#print axioms A366724.Spruce.twice
end
