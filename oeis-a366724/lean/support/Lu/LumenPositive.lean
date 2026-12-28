import LumenFinish
import TubeU3V2Full
import TubeSound

/- LumenEarly -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Tube
open Vale.Beam (batch take)
variable {a x m : ℤ}

def forbid (x n : ℕ) := decide (0<n) &&
  batch (fun j ↦ decide (Tube.eval (Tube.data 3 2) j x % n ≠ 0)) n

def modulus (i : ℕ) : ℕ :=
  [17,11,11,23,7,23,11,11,23,13,13,7,11,11,29,23,17,11,7,19,13,17,13,11,11,7,17,23,11,11,19,23,7,13][i]?.getD 0

set_option maxHeartbeats 3000000 in
theorem allow : batch (fun i ↦ forbid i (modulus i)) 34=true := by decide +kernel

theorem skip {i n : ℕ} (p : forbid i n=true) (e : Tube.eval (Tube.data 3 2) x i=0) :
    False := by
  simp only [forbid,Bool.and_eq_true,decide_eq_true_eq] at p
  have g : (0:ℤ)<n := by exact_mod_cast p.1
  let j := (x%n).toNat
  have q : j<n := by have := Int.emod_lt_of_pos x g;omega
  have s : (j:ℤ) ≡ x [ZMOD n] := by
    rw [show (j:ℤ)=x%n from Int.toNat_of_nonneg (Int.emod_nonneg x g.ne')]
    exact Int.mod_modEq _ _
  have t := Tube.model_mod (Tube.data 3 2) s (Int.ModEq.refl (i:ℤ))
  rw [e] at t
  unfold Int.ModEq at t
  rw [Int.zero_emod] at t
  exact of_decide_eq_true (take p.2 q) t

theorem source (f : Fork.AP a 3 2 m) (g : 0 < m) :
    Tube.eval (Tube.data 3 2) (2*a+1) m=0 := by
  have y := Fork.on f g
  rw [Tube.realize] at y
  exact (mul_eq_zero.mp y).resolve_left (by decide)

theorem first_steps (f : Fork.AP a 3 2 m) (g : 0 < m) : 34 ≤ m := by
  by_contra! h
  have t := take (f:=fun i ↦ forbid i (modulus i)) (n:=34) allow (show m.toNat < 34 by omega)
  refine skip (i:=m.toNat) (n:=modulus m.toNat) (x:=2*a+1) t ?_
  rw [Int.toNat_of_nonneg g.le]
  exact source f g

theorem early_range : test 3 2 16384 638429415569 17179869184 1 := by decide +kernel

theorem stretch : Strip (Tube.data 3 2) 1 638429415569 17179869184 34 16384 :=
  before (p:=⟨1152,31,223,6⟩)
    (rs:=[0xd05,0x70b,0x72b,0xb05,0x170b,0xd13,0x511,0x713]) (by decide +kernel)

set_option exponentiation.threshold 4200 in
theorem raised (p : 0<a) (g : 0<m) (f : Fork.AP a 3 2 m) : 2^4096 ≤ m := by
  have y := first_steps f g
  have h : Fork.Ray 3 2 m := ⟨by decide,by decide,g,by decide,by omega⟩
  have k : 16384 ≤ m := by
    by_contra! t
    exact t.not_ge (stretch _ _ (source f g) (box p h f t early_range) (by decide) g y)
  have u := raises U3V2.wide p h (by omega) f
  rw [show U3V2.N=2^4096 by decide +kernel] at u
  exact u

end
end A366724.Lumen
#print axioms A366724.Lumen.first_steps
#print axioms A366724.Lumen.stretch
#print axioms A366724.Lumen.raised
end

/- LumenAll -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}

theorem all_steps (ef : Briar.Exhausted) (p : 0<a) (g : 0<m) :
    ¬Fork.AP a 3 2 m := fun f ↦ conditional ef p (raised p g f) f

theorem jumps (ef : Briar.Exhausted) (p : 0<a) (g : 0<m) :
    Stone.P a+Stone.P (a+8*m) ≠ 2*Stone.P (a+5*m) := by
  intro e
  apply all_steps ef p g
  unfold Fork.AP
  rw [show a+m*(3+2)+m*3=a+8*m by ring,show a+m*(3+2)=a+5*m by ring]
  exact e

end
end A366724.Lumen
#print axioms A366724.Lumen.all_steps
#print axioms A366724.Lumen.jumps
end
