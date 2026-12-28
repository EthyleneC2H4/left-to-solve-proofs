import TubeSound
import TubePaceU2V1Full
import PollenFinish

namespace A366724.Pollen
open Finset 
noncomputable section

open Tube
open Vale.Beam (batch take)
variable {a x m : ℤ}

def forbid (x n : ℕ) := decide (0<n) &&
  batch (fun j ↦ decide (Tube.eval (Tube.data 2 1) j x % n ≠ 0)) n

def modulus (i : ℕ) : ℕ :=
  [17,7,7,7,13,29,13,11,7,7,7,13,11,59,11,7,7,7,11,13,17,37,7,7,7,11,17,29,17,7,7,7,13,23,11,19,7,7,7,19,11,19,13,7,7,7,31,11,29,13][i]?.getD 0

set_option maxHeartbeats 3000000 in
theorem allow : batch (fun i ↦ forbid i (modulus i)) 50=true := by decide +kernel

theorem skip {i n : ℕ} (p : forbid i n=true) (e : Tube.eval (Tube.data 2 1) x i=0) :
    False := by
  simp only [forbid,Bool.and_eq_true,decide_eq_true_eq] at p
  have g : (0:ℤ)<n := by exact_mod_cast p.1
  let j := (x%n).toNat
  have q : j<n := by have := Int.emod_lt_of_pos x g;omega
  have s : (j:ℤ) ≡ x [ZMOD n] := by
    rw [show (j:ℤ)=x%n from Int.toNat_of_nonneg (Int.emod_nonneg x g.ne')]
    exact Int.mod_modEq _ _
  have t := Tube.model_mod (Tube.data 2 1) s (Int.ModEq.refl (i:ℤ))
  rw [e] at t
  unfold Int.ModEq at t
  rw [Int.zero_emod] at t
  exact of_decide_eq_true (take p.2 q) t

theorem source (f : Fork.AP a 2 1 m) (g : 0 < m) :
    Tube.eval (Tube.data 2 1) (2*a+1) m=0 := by
  have y := Fork.on f g
  rw [Tube.realize] at y
  exact (mul_eq_zero.mp y).resolve_left (by decide)

theorem first_steps (f : Fork.AP a 2 1 m) (g : 0 < m) : 50 ≤ m := by
  by_contra! h
  have t := take (f:=fun i ↦ forbid i (modulus i)) (n:=50) allow (show m.toNat < 50 by omega)
  refine skip (i:=m.toNat) (n:=modulus m.toNat) (x:=2*a+1) t ?_
  rw [Int.toNat_of_nonneg g.le]
  exact source f g

set_option exponentiation.threshold 7300 in
set_option maxRecDepth 22000 in
theorem raised (p : 0<a) (g : 0<m) (f : Fork.AP a 2 1 m) : 2^7200 ≤ m := by
  have y := first_steps f g
  have h : Fork.Ray 2 1 m := ⟨by decide,by decide,g,by decide,by omega⟩
  rw [← show PaceU2V1.N=2^7200 by decide +kernel]
  by_contra! t
  exact t.not_ge (PaceU2V1.wide _ _ (source f g)
    (box p h f t PaceU2V1.span) PaceU2V1.span.1 g y)

theorem all_steps (w : Rowan.Classes) (e : Rowan.Hazel.Exhausted) (p : 0<a) (g : 0<m) :
    ¬Fork.AP a 2 1 m := fun f ↦ conditional w e p (raised p g f) f

theorem jumps (w : Rowan.Classes) (e : Rowan.Hazel.Exhausted) (p : 0<a) (g : 0<m) :
    Stone.P a+Stone.P (a+5*m) ≠ 2*Stone.P (a+3*m) := by
  intro z
  apply all_steps w e p g
  unfold Fork.AP
  rw [show a+m*(2+1)+m*2=a+5*m by ring,show a+m*(2+1)=a+3*m by ring]
  exact z

end
end A366724.Pollen
#print axioms A366724.Pollen.first_steps
#print axioms A366724.Pollen.raised
#print axioms A366724.Pollen.jumps
