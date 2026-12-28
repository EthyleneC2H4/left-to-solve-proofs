import ChordCheck
namespace A366724.Bias
open Chord

def high (g : Bool) : ℤ := if g then 220 else 0
def low (g : Bool) : ℤ := if g then 121 else -140
def scale (g : Bool) (a : ℤ) := high g*max 0 a+low g*min 0 a

def finalForm (g : Bool) (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) : Form :=
  ((pol q w u l).times 10).plus
    ⟨scale g u.axis,0,-120*u.axis-240*u.q*n,0,0,0⟩

def Valid (g : Bool) (q : Sector) (w : Func) (u : Dual) (n : ℤ) (l : Cells) :=
  0 < u.q ∧ tot (fun i _ ↦ w i*i) l = 0 ∧ tot (fun i _ ↦ w i*i^2) l = 0 ∧
    tot (cash w u) l = 0 ∧ tot (fun i s ↦ i*cash w u i s) l = u.axis ∧
    (finalForm g q w u n l).negOn q

variable {k d A B X Y n : ℤ} {q : Sector} {l : Cells} {w t z : Func} {u : Dual}

variable {g : Bool}

theorem axis_bound (lo : low g*k^2-120*d^2 ≤ 10*B)
    (hi : 10*B ≤ high g*k^2-120*d^2) (a : ℤ) :
    10*B*a ≤ scale g a*k^2-120*a*d^2 := by
  unfold scale
  rcases le_total 0 a with e|e
  · rw [max_eq_right e,min_eq_left e]
    linarith only [mul_le_mul_of_nonneg_right hi e]
  rw [max_eq_left e,min_eq_right e]
  linarith only [mul_le_mul_of_nonpos_right lo e]

theorem strict (p : Within q k d) (h : actual k d A B X Y t z l)
    (lo : low g*k^2-120*d^2 ≤ 10*B) (hi : 10*B ≤ high g*k^2-120*d^2)
    (ok : Valid g q w u n l) : tot (fun i _ ↦ w i*z i) l < n := by
  obtain ⟨u0,first,second,r,s,cap⟩ := ok
  have cost := total_pay p h w u
  rw [first,second,r,s] at cost
  have c := Form.neg p cap
  rw [finalForm,Form.val_plus,Form.val_times] at c
  simp only [Form.val] at c cost
  have d0 : 0 < d := by
    have a := mul_pos (show 0 < q.l by have := p.l0;omega) (show 0 < k by have := p.large;omega)
    have := p.low
    omega
  apply lt_of_mul_lt_mul_left _ (by positivity : 0 ≤ 240*d^2*u.q)
  linarith only [cost,c,axis_bound lo hi u.axis]

theorem deny (p : Within q k d) (h : actual k d A B X Y t z l)
    (lo : low g*k^2-120*d^2 ≤ 10*B) (hi : 10*B ≤ high g*k^2-120*d^2)
    {v : Dual} (a : Valid g q w u n l) (b : Valid g q (fun i ↦ -w i) v (1-n) l) : False := by
  have x := strict p h lo hi a
  have y := strict p h lo hi b
  have e (g : Cells) : tot (fun i _ ↦ -w i*z i) g= -tot (fun i _ ↦ w i*z i) g := by
    induction g with
    | nil => simp [tot]
    | cons y g ih => rcases y with ⟨j,r⟩;rw [tot,tot,ih];ring
  rw [e] at y
  omega


end A366724.Bias
#print axioms A366724.Bias.deny
