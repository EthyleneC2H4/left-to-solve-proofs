import PinRun
import NetPath
namespace A366724.Pin
open A366724.Inner Local Quartic
variable {K v A k r x m w : ℕ} {u : ℕ → ℕ}

def space (K r : ℕ) := (P (K+1)-P (K-r)).toNat
def anti (K v : ℕ) := 4*((v+1)*(K-v))*((K-v-1)*(K+1+2*v))

def blocks (K r w : ℕ) :=
  let b := (space K r-1)/(w+1)-1
  decide (b < K ∧ (2*b < K+4 ∨ space K r ≤ anti K b))

def stepHi (k : ℕ) := level k+14*k^2
def stepLo (k : ℕ) := level k-4*k^2

def leftEnd (K r : ℕ) := max 82 (K-r+4)
def width (K r : ℕ) := stepHi (K-4) - stepLo (leftEnd K r)

def trips (K : ℕ) :=
  if 510 ≤ K then 7 else if 400 ≤ K then 6 else if 230 ≤ K then 5
  else if 150 ≤ K then 4 else 3

def limitM (K : ℕ) :=
  if 510 ≤ K then 8*K^3/342
  else if 400 ≤ K then 8*K^3/294
  else if 230 ≤ K then 64*K^3/1962
  else if 150 ≤ K then 8*K^3/198
  else 32*K^3/606

def ready (K : ℕ) : Bool :=
  blocks K 11 (24*(234*(K-1)^2/100)) &&
  blocks K 12 (width K 12) &&
  blocks K 14 (width K 13) &&
  blocks K 19 (width K 15) &&
  blocks K 31 (width K 20) &&
  blocks K 36 (width K 32) &&
  decide (24*limitM K ≤ width K 37 ∧ trips K*(24*limitM K) ≤ stepHi (K-4))

set_option maxRecDepth 20000 in
set_option maxHeartbeats 20000000 in
theorem ready_all : all (fun i ↦ ready (100+i)) 500=true := by decide +kernel

theorem decreasing (lo : K+4 ≤ 2*v) (vw : v ≤ w) (hi : w < K) :
    anti K w ≤ anti K v := by
  have a : (w+1)*(K-w) ≤ (v+1)*(K-v) := by
    have z := mul_nonneg (show 0 ≤ (w:ℤ)-v by omega) (show 0 ≤ (w:ℤ)+v+1-K by omega)
    apply Int.ofNat_le.mp
    push_cast [Nat.cast_sub hi.le,Nat.cast_sub (vw.trans hi.le)]
    linarith only [z]
  have b : (K-w-1)*(K+1+2*w) ≤ (K-v-1)*(K+1+2*v) := by
    have z := mul_nonneg (show 0 ≤ (w:ℤ)-v by omega) (show 0 ≤ 2*(w:ℤ)+2*v+3-K by omega)
    apply Int.ofNat_le.mp
    push_cast [Nat.cast_sub (by omega : 1 ≤ K-w),Nat.cast_sub (by omega : 1 ≤ K-v),
      Nat.cast_sub hi.le,Nat.cast_sub (vw.trans hi.le)]
    linarith only [z]
  exact Nat.mul_le_mul (Nat.mul_le_mul_left 4 a) b

theorem bar_limit (f : Run K v x m) (hm : 1 ≤ m) (l : 100 ≤ K)
    (h : K < 600) (v0 : K+4 ≤ 2*v) : m ≤ limitM K := by
  unfold limitM
  split
  · have := cap510 f hm (by omega) h v0
    omega
  split
  · have := cap400 f hm (by omega) (by omega) v0
    omega
  split
  · have := cap230 f hm (by omega) (by omega) v0
    omega
  split
  · have := cap150 f hm (by omega) (by omega) v0
    omega
  have := cap100 f hm l (by omega) v0
  omega
end A366724.Pin
#print axioms A366724.Pin.ready_all
#print axioms A366724.Pin.decreasing
#print axioms A366724.Pin.bar_limit
