import MoveEdge

namespace A366724.Moving
namespace Short

variable {a b c h l n : ℕ}

theorem quartic (ha : 2 ≤ a) : (a:ℤ)^4 < P a ∧ P a < ((a:ℤ)+1)^4 := by
  have e : (2:ℤ) ≤ a := by omega
  let z : ℤ := (a:ℤ)-2
  have hz : 0 ≤ z := by unfold z;omega
  unfold P
  rw [show (a:ℤ)=z+2 by unfold z;ring]
  have t : 0 ≤ z*(2*z^2-1*z+50) :=
    mul_nonneg hz (by nlinarith only [sq_nonneg (2*z-1)])
  constructor
  · linarith only [t,hz]
  · linarith only [hz,sq_nonneg z,pow_nonneg hz 3]

def absent (q : ℤ) : Bool :=
  decide (q ≠ 0) && decide (P (Nat.sqrt (Nat.sqrt q.toNat)) ≠ q)

theorem reject (ha : 1 ≤ a) : absent (P a) = false := by
  rcases eq_or_lt_of_le ha with h|h
  · subst a;decide +kernel
  have e := quartic (a:=a) h
  have pos : 0 ≤ P a := (by positivity : (0:ℤ) ≤ (a:ℤ)^4).trans e.1.le
  have t : Nat.sqrt (Nat.sqrt (P a).toNat)=a := by
    apply le_antisymm
    · apply Nat.le_of_lt_succ
      rw [Nat.sqrt_lt',Nat.sqrt_lt',← pow_mul]
      apply Int.ofNat_lt.mp
      rw [Int.toNat_of_nonneg pos]
      exact_mod_cast e.2
    · rw [Nat.le_sqrt',Nat.le_sqrt',← pow_mul]
      apply Int.ofNat_le.mp
      rw [Int.toNat_of_nonneg pos]
      exact_mod_cast e.1.le
  simp [absent,t]

def descend (b : ℕ) (q r : ℤ) : ℕ → Bool
  | 0 => true
  | j+1 =>
    if j+1 ≤ b then true
    else
      let v := q-P (j+1)
      if r < v then true else absent v && descend b q r j

theorem mono {x y : ℕ} (h : x≤y) : P x ≤ P y := Quartic.p_strict.monotone h

theorem descent {j : ℕ} (ha : 1 ≤ a) (bc : b < c) (an : a ≤ n) (cj : c ≤ j)
    (eq : P a + P c = 2*P b) :
    descend b (2*P b) (P n) j = false := by
  induction j with
  | zero => omega
  | succ j ih =>
    rw [descend,if_neg (show ¬ j+1 ≤ b by omega)]
    have s := mono an
    have t := mono cj
    dsimp only
    rw [if_neg (by omega : ¬ P n < 2*P b-P (j+1))]
    rcases eq_or_lt_of_le cj with he|hl
    · subst c
      rw [show 2*P b-P (j+1)=P a by omega,reject ha,Bool.false_and]
    · rw [ih (by omega),Bool.and_false]

def cap (b : ℕ) := (118921*b+10000)/100000
def trial (n b : ℕ) : Bool :=
  decide (2*P b < P (cap b+1)) && descend b (2*P b) (P n) (cap b)
def row (n b : ℕ) : ℕ → Bool
  | 0 => true
  | k+1 => trial n b && row n (b+1) k

theorem row_ok {b₀ len : ℕ} (low : b₀ ≤ b) (high : b < b₀+len)
    (ok : row n b₀ len) : trial n b := by
  induction len generalizing b₀ with
  | zero => omega
  | succ len ih =>
    rw [row,Bool.and_eq_true] at ok
    rcases eq_or_lt_of_le low with he|hl
    · rw [← he];exact ok.1
    exact ih (by omega) (by omega) ok.2

theorem check (ha : 1 ≤ a) (bc : b < c) (an : a ≤ n) (ok : trial n b) :
    P a + P c ≠ 2*P b := by
  intro eq
  rw [trial,Bool.and_eq_true,decide_eq_true_eq] at ok
  have cj : c ≤ cap b := by
    by_contra! bad
    have p := mono (show cap b+1 ≤ c by omega)
    have v : 0 ≤ P a := (show 0 = P 1 by rfl).trans_le (mono ha)
    omega
  exact Bool.false_ne_true ((descent ha bc an cj eq).symm.trans ok.2)

end Short
end A366724.Moving
#print axioms A366724.Moving.Short.check
