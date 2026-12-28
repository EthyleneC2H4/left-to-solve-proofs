import Tall
namespace A366724.Dates
open Local Depot
variable {v x y k j r t : ℕ}

def phase (y : ℕ) := (24*y).sqrt.sqrt
def triangle (j : ℕ) := j*(j-1)/2
def group (s : ℕ) := ((8*s+1).sqrt+1)/2
def col (j r : ℕ) := triangle j + r
def delay (j r : ℕ) := j*(j-1)*(j-2)/3+(j-1)*(r+1)

def index (y : ℕ) :=
  let k := phase y
  (24*y-floor24 k+(24*k-1))/(24*k)
def ordinary (y : ℕ) : ℕ :=
  let k := phase y
  let j := group (index y)
  let r := index y-triangle j
  if 2 ≤ k ∧ 1 ≤ j ∧ r < j ∧
    24*(y+delay j r)=floor24 k+24*k*col j r then j else 0

def rank (y : ℕ) : ℕ :=
  if y ≤ 1 then 1 else if y=4 ∨ y=5 ∨ y=12 then 2 else ordinary y

theorem twice (j : ℕ) : 2*triangle j=j*(j-1) := by
  have t := Nat.descFactorial_eq_factorial_mul_choose j 2
  rw [Nat.choose_two_right] at t
  unfold triangle
  simpa [Nat.descFactorial,Nat.factorial,mul_comm] using t.symm

theorem thrice (j r : ℕ) :
    3*delay j r=j*(j-1)*(j-2)+3*(j-1)*(r+1) := by
  have t := Nat.descFactorial_eq_factorial_mul_choose j 3
  have z : j*(j-1)*(j-2)=6*j.choose 3 := by
    simpa [Nat.descFactorial,Nat.factorial,mul_comm,mul_left_comm,mul_assoc] using t
  unfold delay
  rw [Nat.mul_add,z]
  have e : 3*(6*j.choose 3/3)=6*j.choose 3 := by omega
  rw [e];ring

theorem pay (hj : 1 ≤ j) (rj : r < j) :
    3*delay j r < j^3 := by
  have z := Int.ofNat_inj.mpr (thrice j r)
  have w := Nat.mul_le_mul_left (3*(j-1)) (show r+1 ≤ j by omega)
  rcases eq_or_lt_of_le hj with f|f
  · subst j;norm_num [delay]
  have t := Int.ofNat_le.mpr w
  push_cast [Nat.cast_sub hj,Nat.cast_sub (by omega : 2 ≤ j)] at z t
  exact_mod_cast (show 3*(delay j r:ℤ) < (j:ℤ)^3 by
    linarith only [z,t,show 1 ≤ (j:ℤ) by omega])

theorem decode_group (hj : 1 ≤ j) (rj : r < j) : group (col j r)=j := by
  have a : (2*j-1)^2 ≤ 8*col j r+1 := by
    have e := congrArg (fun x : ℕ ↦ x^2) (show 2*j-1+1=2*j by omega)
    have t := congrArg (fun x : ℕ ↦ x*j) (Nat.sub_add_cancel hj)
    unfold col
    linarith only [twice j,e,t,
      show 2*j-1+1=2*j by omega,Nat.zero_le r]
  have b : 8*col j r+1 < (2*j+1)^2 := by
    have t := congrArg (fun x : ℕ ↦ x*j) (Nat.sub_add_cancel hj)
    unfold col
    linarith only [twice j,t,rj]
  have h := Nat.le_sqrt'.mpr a
  have u := Nat.sqrt_lt'.mpr b
  unfold group
  omega

theorem read_phase (a : k^4 ≤ 24*y) (b : 24*y < (k+1)^4) : phase y=k := by
  rw [show k^4=(k^2)^2 by ring] at a
  rw [show (k+1)^4=((k+1)^2)^2 by ring] at b
  have t := Nat.le_sqrt'.mpr (Nat.le_sqrt'.mpr a)
  have u := Nat.sqrt_lt'.mpr (Nat.sqrt_lt'.mpr b)
  unfold phase
  omega

end A366724.Dates
#print axioms A366724.Dates.decode_group
#print axioms A366724.Dates.read_phase
