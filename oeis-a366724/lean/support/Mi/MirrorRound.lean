import MirrorBeat
namespace A366724.Mirror
open A366724.Fiber
variable {b c m : ℕ}

def digit (m i : ℕ) := Nat.sqrt (Nat.sqrt (2^i*(8*m)^4))
def total (m : ℕ) := 8*m+digit m 1+digit m 2+digit m 3
def start (m : ℕ) := total m/8
def endpoint (m : ℕ) := m+2*start m+1

theorem digit_between (m i : ℕ) :
    (digit m i:ℝ) ≤ 8*m*alpha^i ∧ 8*m*alpha^i < (digit m i:ℝ)+1 := by
  have a : (digit m i)^4 ≤ 2^i*(8*m)^4 ∧ 2^i*(8*m)^4 < (digit m i+1)^4 := by
    unfold digit
    rw [show (4:ℕ)=2*2 by rfl,pow_mul,pow_mul,pow_mul,← Nat.le_sqrt',← Nat.le_sqrt',
      ← Nat.sqrt_lt',← Nat.sqrt_lt']
    exact ⟨le_rfl,Nat.lt_succ_self _⟩
  have e : (8*(m:ℝ)*alpha^i)^4=2^i*(8*m)^4 := by
    rw [mul_pow,← pow_mul alpha,Nat.mul_comm i,pow_mul,alpha_four,mul_comm]
  have ap := alpha_range.1
  constructor
  · by_contra! f
    have u := pow_lt_pow_left₀ f (by positivity) (by decide : 4 ≠ 0)
    rw [e] at u
    exact a.1.not_gt (by exact_mod_cast u)
  by_contra! f
  have u := pow_le_pow_left₀ (by positivity) f 4
  rw [e] at u
  exact a.2.not_ge (by exact_mod_cast u)

theorem rounded (m : ℕ) :
    (total m:ℝ) ≤ 8*m*beta ∧ 8*m*beta < total m+3 := by
  have u := digit_between m 1
  have v := digit_between m 2
  have w := digit_between m 3
  unfold beta total
  push_cast
  constructor <;> linarith only [u.1,u.2,v.1,v.2,w.1,w.2]

theorem at_one (a : Cone b c) (h : hits b c) (r : m=near b c) :
    start m = b := by
  let x := 2*(b:ℝ)+1
  let y := 2*(c:ℝ)+1
  let e := alpha*x-y
  have s : 0 ≤ e ∧ 100*e<1 := floor_branch a h
  obtain ⟨u,v⟩ := beta_range
  have t : 0 ≤ e*beta := mul_nonneg s.1 u
  have l : 4*(e*beta)<1 := by
    linarith only [mul_le_mul_of_nonneg_left v s.1,s.2]
  have m1 : (m:ℝ)=(c:ℝ)-b := by rw [r];exact_mod_cast (moves a).1
  have eq : 8*m*beta+4*(e*beta)=8*(b:ℝ)+4 := by
    rw [m1]
    unfold e x y
    linear_combination 4*(2*(b:ℝ)+1)*reciprocal
  have wn := rounded m
  have low : 8*b ≤ total m := by
    exact_mod_cast (show 8*(b:ℝ) ≤ total m by linarith only [eq,l,wn.2])
  have high : total m < 8*(b+1) := by
    exact_mod_cast (show (total m:ℝ) < 8*(b+1) by linarith only [eq,t,wn.1])
  unfold start
  omega

end A366724.Mirror
#print axioms A366724.Mirror.at_one
