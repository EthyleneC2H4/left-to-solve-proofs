import FreshProduct
import FreshMod

namespace A366724.Fresh
open Contact Secant

def check (test : ℕ → Bool) (l : ℕ) : ℕ → Bool
  | 0 => true
  | n+1 => test (l+n) && check test l n

def skip (u v g : ℕ) := decide (g*(u+v) ≤ 50000) || !(allow (g*(u+v)) (g*u) Filters.list)

def divisors (u v r : ℕ) :=
  if r*(u+v) ≤ 50000 then true else
  check (fun k ↦ if r%k=0 then skip u v k && skip u v (r/k) else true) 1 r.sqrt

def screen (w f u v : ℕ) :=
  if 0 < u ∧ 0 < v ∧ 10*v < 43*u ∧ v.gcd u=1 ∧ (24*w*v)%f=0 then
    divisors u v (24*w*v/f)
  else true

def row (w f c j : ℕ) :=
  if c=0 then screen w f f j else screen w f j (f-j*c)

def span (f c : ℕ) := if c=0 then 5*f else f

def sheet (w f c start len : ℕ) := check (row w f c) start len

variable {a m d f w l n i u v g r : ℕ}

theorem each {t : ℕ → Bool} (e : check t l n=true) (s : l ≤ i) (b : i < l+n) :
    t i=true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [check,Bool.and_eq_true] at e
    by_cases h : i=l+n
    · rw [h];exact e.1
    exact ih e.2 (by omega)

theorem inside (e : divisors u v r=true) (h : 0 < g) (p : 0 < r) (j : g ∣ r) :
    skip u v g=true := by
  have t := Nat.le_of_dvd p j
  unfold divisors at e
  split at e
  next a =>
    rw [skip,decide_eq_true ((Nat.mul_le_mul_right _ t).trans a),Bool.true_or]
  obtain ⟨z,rfl⟩ := j
  have zp : 0 < z := Nat.pos_of_ne_zero (by intro x;rw [x,mul_zero] at p;omega)
  rcases le_total g z with s|s
  · have w := Nat.le_sqrt.mpr (Nat.mul_le_mul_left g s)
    have a := each e h (by omega)
    rw [if_pos (Nat.mod_eq_zero_of_dvd (dvd_mul_right g z)),Bool.and_eq_true] at a
    exact a.1
  have w := Nat.le_sqrt.mpr (mul_comm z g ▸ Nat.mul_le_mul_left z s : z*z ≤ g*z)
  have a := each e zp (by omega)
  rw [if_pos (Nat.mod_eq_zero_of_dvd (dvd_mul_left z g)),Bool.and_eq_true,
      Nat.mul_div_cancel _ zp] at a
  exact a.2

theorem banned (e : Hit a m d) (wp : 0 < w) (fp : 0 < f)
    (bad : common m d*f ∣ 24*w*V m d) :
    screen w f (U m d) (V m d) ≠ true := by
  have s := Solution.vp e
  have t := (decomp m d).2.1
  have y := (decomp m d).1
  have r : 10*V m d < 43*U m d := by
    apply Nat.lt_of_mul_lt_mul_left
    exact (show common m d*(10*V m d) < common m d*(43*U m d) by
      rw [mul_left_comm,mul_left_comm (common m d) 43,t,y];exact e.right)
  have g := (dvd_mul_left f (common m d)).trans bad
  have p := Nat.div_pos (Nat.le_of_dvd (by positivity) g) fp
  have l : common m d ∣ 24*w*V m d/f :=
    (Nat.dvd_div_iff_mul_dvd g).mpr (by rwa [mul_comm f])
  have k : common m d*(U m d+V m d)=m+d := by rw [mul_add,t,y]
  intro q
  rw [screen,if_pos ⟨e.up,s,r,e.primitive,Nat.mod_eq_zero_of_dvd g⟩] at q
  have c := inside q e.cp p l
  rw [skip,k,y,live_hit e,decide_eq_false (not_le.mpr (Filters.beyond e))] at c
  contradiction

end A366724.Fresh
#print axioms A366724.Fresh.banned
