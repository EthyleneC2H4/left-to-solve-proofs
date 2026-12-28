import SunOrder
import SunCut
namespace A366724.Sun
noncomputable section

def block (x : Signal) := left (left (decay^[4] (turn^[4] x)))
def base (x : Signal) := decay^[4] (turn^[6] x)
def pick (x : Signal) (n : ℕ) := (block^[n] x) 0
def plain (x : Signal) (n : ℕ) := (base^[n] x) 0
def signal (x : Signal) (i m : ℕ) : Signal := fun j ↦ x (i+(j+1)*m)-x (i+j*m)
def wave (x : Signal) : Signal := fun k ↦ x (k+1)-x k

def pulse : ℕ → ℝ → ℝ
  | 0, _ => 0
  | m+1, t => pulse m t+t^m

variable {p q r : ℝ → ℝ} {x y : Signal} {t : ℝ}

theorem sumpos (u : 0 ≤ t) (m : ℕ) : 0 ≤ pulse m t := by
  induction m with
  | zero => exact le_rfl
  | succ m ih =>
    rw [pulse]
    exact add_nonneg ih (pow_nonneg u _)

theorem beat (x : Signal) (s m : ℕ) :
    Along (wave x) (x (s+m)-x s) (fun t ↦ t^s*pulse m t) := by
  induction m with
  | zero =>
    have v := (monomial (wave x) 0).const_mul 0
    simpa [pulse] using v
  | succ m ih =>
    have z := ih.plus (monomial (wave x) (s+m))
    rw [show x (s+m)-x s+wave x (s+m) = x (s+(m+1))-x s by
      rw [show s+(m+1)=s+m+1 by omega];unfold wave;ring] at z
    apply z.adjust
    intro t
    rw [pulse,pow_add]
    ring

theorem sample (x : Signal) (s m : ℕ) :
    Sounds (wave x) (signal x s m) (fun t ↦ t^s*pulse m t) (fun t ↦ t^m) := by
  intro i
  unfold signal
  rw [Nat.succ_mul,← add_assoc]
  apply (beat x (s+i*m) m).adjust
  intro t
  rw [pow_add,← pow_mul,mul_comm m i]
  ring

namespace Sounds

theorem block_step (u : Sounds x y p r) :
    Sounds x (block y) (fun t ↦ p t*P (r t)) r := by
  apply u.delay.delay.delay.delay.invert.invert.invert.invert.twist.twist.rewriteLaw
  intro t
  unfold P
  ring

theorem base_step (u : Sounds x y p r) :
    Sounds x (base y) (fun t ↦ p t*Q (r t)) r := by
  apply u.delay.delay.delay.delay.delay.delay.invert.invert.invert.invert.rewriteLaw
  intro t
  unfold Q
  ring

theorem weighted (u : Sounds x y p r) (n : ℕ) :
    Sounds x (block^[n] y) (fun t ↦ p t*P (r t)^n) r := by
  induction n with
  | zero => simpa using u
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    apply ih.block_step.rewriteLaw
    intro t
    rw [pow_succ,mul_assoc]

theorem normal (u : Sounds x y p r) (n : ℕ) :
    Sounds x (base^[n] y) (fun t ↦ p t*Q (r t)^n) r := by
  induction n with
  | zero => simpa using u
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    apply ih.base_step.rewriteLaw
    intro t
    rw [pow_succ,mul_assoc]

end Sounds
end
end A366724.Sun
#print axioms A366724.Sun.sample
#print axioms A366724.Sun.Sounds.weighted
#print axioms A366724.Sun.Sounds.normal
