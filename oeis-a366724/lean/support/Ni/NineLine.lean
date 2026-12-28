import NineJump
namespace A366724.Nine
open Seven Seven.I

def width (k d : ℤ) := 24*d*(k-d)
def vel (b d : ℤ) := b-12*d^2
def rest0 (k d i : ℤ) := (18*k-1)*i^2+(4*k+6)*i^3+i^4-12*d*i
def rest1 (k d i t : ℤ) := (24*d+12)*i+(12*k-24*t+8)
def delta (k d i s t : ℤ) :=
  rest0 k d i-rest1 k d i t*s+(24*d-12*i-12*k)*s^2+8*s^3

variable {k i b d s t r : ℤ}

theorem linear (hit : cost (k+i) (d+s) t = cost k d r + change k b i) :
    width k d*s-vel b d*i-6*k^2*i^2 = 24*d*(t-r) + delta k d i s t := by
  unfold cost change at hit
  unfold delta rest0 rest1 vel width
  linear_combination hit

theorem height (kp : 1000000 ≤ k) (ip : |i| ≤ 4) (sp : |s| ≤ 30)
    (dc : Period k d) (c : Token (k+i) (d+s) t) : 1 ≤ t ∧ 8*t ≤ 3*k := by
  obtain ⟨_,_,a,b⟩ := c
  obtain ⟨l,u⟩ := dc
  have := abs_le.mp ip
  have := abs_le.mp sp
  omega

theorem error (kp : 1000000 ≤ k) (ip : |i| ≤ 4) (sp : |s| ≤ 30)
    (dc : Period k d) (c : Token (k+i) (d+s) t) : |delta k d i s t| ≤ 8000*k := by
  obtain ⟨t0,t1⟩ := height kp ip sp dc c
  obtain ⟨dl,du⟩ := dc
  have i0 := abs_le.mp ip
  have a := times (show |18*k-1| ≤ 18*k by rw [abs_le];omega) (Seven.I.power 2 ip)
  have h := times (show |4*k+6| ≤ 5*k by rw [abs_le];omega) (Seven.I.power 3 ip)
  have h2 := times (show |12*d| ≤ 12*k by rw [abs_le];omega) ip
  have ab : |rest0 k d i| ≤ 750*k := (minus (plus (plus a h) (Seven.I.power 4 ip)) h2).trans
    (by linarith only [kp])
  have z := times (show |24*d+12| ≤ 17*k by rw [abs_le];omega) ip
  have f : |rest1 k d i t| ≤ 82*k := (plus z
    (show |12*k-24*t+8| ≤ 13*k by rw [abs_le];omega)).trans (by omega)
  have g := times (show |24*d-12*i-12*k| ≤ 5*k by rw [abs_le];omega) (Seven.I.power 2 sp)
  have r := plus (plus (minus ab (times f sp)) g) (scale 8 (Seven.I.power 3 sp))
  push_cast at r
  exact r.trans (by linarith only [kp])

def Across (s : ℤ → ℤ) (a : ℤ) (i j : ℤ) : ℤ :=
    10000*(s i-s j)-(i-j)*a

theorem width_pos (_kp : 1000000 ≤ k) (dc : Period k d) : 5*k^2 ≤ width k d := by
  unfold width
  linarith only [(axis dc).1,sq_nonneg k]

theorem velocity (kp : 1000000 ≤ k) (dc : Period k d) (bp : 10*|b| ≤ 61*k^2) :
    -22000*width k d ≤ 10000*vel b d ∧ 10000*vel b d ≤ 2300*width k d := by
  obtain ⟨dl,du⟩ := dc
  have r := (axis (k:=k) (d:=d) ⟨dl,du⟩).1
  have c := pow_le_pow_left₀ (show 0 ≤ 64*k by omega) dl 2
  have a := pow_le_pow_left₀ (show 0 ≤ 100*d by omega) du 2
  unfold width vel
  constructor <;> linarith only [bp,neg_le_abs b,le_abs_self b,r,a,c,sq_nonneg k]

theorem accel (dc : Period k d) :
    10850*width k d ≤ 60000*k^2 ∧ 60000*k^2 ≤ 11308*width k d := by
  unfold width
  obtain ⟨l,u⟩ := axis dc
  constructor <;> linarith only [l,u,sq_nonneg k]

end A366724.Nine
#print axioms A366724.Nine.linear
#print axioms A366724.Nine.error
#print axioms A366724.Nine.accel
