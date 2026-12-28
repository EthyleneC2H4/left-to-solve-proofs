import MirrorLocal
namespace A366724.Mirror
open A366724.Fiber
variable {b c m t n : ℕ}

def left (m : ℤ) := m^3-m^2-57*m-2247
def right (m : ℤ) := m^3+54*m^2-232*m-1152
def overlap1 (m t : ℕ) := Nat.gcd (m+1) t
def overlap6 (m t : ℕ) := Nat.gcd (m+6) (t+5)
def piece1 (m t : ℕ) := t/overlap1 m t
def piece6 (m t : ℕ) := (t+5)/overlap6 m t

theorem unpack (l : 10^9989 < m) (e : fast m=false) :
    Candidate (start m) (start m+m) ∧ cross m (endpoint m) := by
  have k : cross m (endpoint m) := by
    by_contra z
    have := fast_iff.mpr z
    rw [e] at this
    contradiction
  have w := enters ((by decide +kernel : (10:ℕ)^40 ≤ 10^9989).trans l.le)
  have a := window_iff.mp w
  have p : hits (start m) (start m+m) := by
    rw [← exact_cross a,show near (start m) (start m+m)=m by unfold near;omega,
      show far (start m) (start m+m)=endpoint m by unfold far endpoint;omega]
    exact k
  have u := (exact_hit a).mp p
  have q := forced_root a u
  have h : 10 ≤ start m := (by decide : (10:ℕ) ≤ 10^40).trans w.1
  have r := candidate h (by omega) (by rwa [q,show (2*(start m+m)+1)/2=start m+m by omega])
  rw [q,show (2*(start m+m)+1)/2=start m+m by omega] at r
  exact ⟨r,k⟩

theorem second_line (h : Candidate b (b+m)) (r : t = m+2*b+1) :
    ((t+5:ℕ):ℤ) ∣ ((m:ℤ)+6)*right m := by
  have e := h.zero
  unfold Equation rhs at e
  push_cast at e
  rw [r]
  push_cast
  refine ⟨-((m+2*(b:ℤ)+1)^3 + (-12*(m:ℤ)-5)*(m+2*(b:ℤ)+1)^2+
    (6*(m:ℤ)^2+60*m-33)*(m+2*(b:ℤ)+1)-12*(m:ℤ)^3-30*(m:ℤ)^2+48*m+933),?_⟩
  unfold right
  linear_combination -16*e

theorem extract (w : 0 < m) {x : ℤ} (a : (t:ℤ) ∣ m*x) :
    ((t/(m.gcd t):ℕ):ℤ) ∣ x := by
  have p := Nat.gcd_pos_of_pos_left t w
  have k : t ∣ m*x.natAbs := by
    have u := Int.natAbs_dvd_natAbs.mpr a
    simpa only [Int.natAbs_mul,Int.natAbs_natCast] using u
  have v : t/(m.gcd t) ∣ (m/(m.gcd t))*x.natAbs := by
    apply (Nat.mul_dvd_mul_iff_left p).mp
    rwa [Nat.mul_div_cancel' (Nat.gcd_dvd_right _ _),← mul_assoc,
      Nat.mul_div_cancel' (Nat.gcd_dvd_left _ _)]
  exact Int.dvd_natAbs.mp (Int.ofNat_dvd.mpr
    ((Nat.coprime_div_gcd_div_gcd p).symm.dvd_of_dvd_mul_left v))

theorem split (h : Candidate b (b+m)) (r : t=m+2*b+1) (k : cross m t) :
    (piece1 m t:ℤ) ∣ left m ∧ (piece6 m t:ℤ) ∣ right m := by
  have d := (dvd_pow_self _ (by decide : 2≠0)).trans k.2
  have e : (t:ℤ) ∣ longPoly m := (dvd_sub_left (dvd_mul_right _ _)).mp d
  constructor
  · apply extract (m:=m+1) (by omega)
    rw [Nat.cast_add,Nat.cast_one]
    exact e
  apply extract (m:=m+6) (by omega)
  rw [Nat.cast_add,Nat.cast_ofNat]
  exact second_line h r

end A366724.Mirror
#print axioms A366724.Mirror.unpack
#print axioms A366724.Mirror.split
