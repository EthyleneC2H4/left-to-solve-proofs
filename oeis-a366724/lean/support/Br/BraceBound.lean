import BraceGeneral

/- BraceUniform -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {N K m n v k r C h : ℕ}

theorem factor (u : 0 < h) (e : N ≤ m*h) (g : 2^v ≤ K) :
    (v+1)^N ≤ h^N*K^m := by
  have w : v+1 ≤ h*(v/h+1) := by
    have a := Nat.mod_lt v u
    have b := Nat.mod_add_div v h
    rw [Nat.mul_succ];omega
  have b := w.trans (Nat.mul_le_mul_left h (Nat.lt_two_pow_self (n:=v/h)))
  have a : (v/h)*N ≤ v*m := calc
    _ ≤ (v/h)*(m*h) := Nat.mul_le_mul_left _ e
    _ = h*(v/h)*m := by ring
    _ ≤ v*m := Nat.mul_le_mul_right m (Nat.mul_div_le _ _)
  apply (Nat.pow_le_pow_left b N).trans
  rw [mul_pow,← pow_mul]
  exact Nat.mul_le_mul_left _ ((Nat.pow_le_pow_right (by decide : 0<2) a).trans
    (by rw [pow_mul];exact Nat.pow_le_pow_left g m))

theorem exponent (a : 0 < r) (t : r < k) :
    (k-r)+(4*r-1)*k=(4*k-1)*r := by
  have i : (4*r-1)*k+k=4*r*k := by
    rw [Nat.sub_mul,one_mul,Nat.sub_add_cancel (by nlinarith)]
  have j : (4*k-1)*r+r=4*k*r := by
    rw [Nat.sub_mul,one_mul,Nat.sub_add_cancel (by nlinarith)]
  have z : 4*k*r=4*r*k := by ring
  omega

theorem lower (g : 2^v ≤ K) (a : 0 < r) (t : r < k) (h₀ : 0 < h)
    (e : 3*(k*r) ≤ (k-r)*h)
    (y : K^(4*k-1) < (C*(v+1)^3*m)^k) :
    K^(4*r-1) < (C*h^3*m)^r := by
  have s := factor h₀ e g
  apply (Nat.pow_lt_pow_iff_left (by omega : k ≠ 0)).mp
  apply Nat.lt_of_mul_lt_mul_left (a:=K^(k-r))
  rw [← pow_mul,← pow_add,exponent a t,pow_mul K (4*k-1) r]
  apply (Nat.pow_lt_pow_left y a.ne').trans_le
  calc
    _ = (v+1)^(3*(k*r))*(C*m)^(k*r) := by
      rw [← pow_mul,pow_mul _ 3,← mul_pow]
      ring
    _ ≤ (h^(3*(k*r))*K^(k-r))*(C*m)^(k*r) := Nat.mul_le_mul_right _ s
    _ = K^(k-r)*((C*h^3*m)^r)^k := by
      rw [pow_mul _ 3,mul_right_comm ((h^3)^(k*r)),← mul_pow,← pow_mul _ r k,Nat.mul_comm r k]
      ring

end
end A366724.Brace
#print axioms A366724.Brace.factor
#print axioms A366724.Brace.exponent
#print axioms A366724.Brace.lower
end

/- BraceAbsolute -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {N K m n v k r C h : ℕ}

theorem power_two (e : 5^v ≤ K^2) : 2^v ≤ K := by
  apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
  rw [← pow_mul,Nat.mul_comm,pow_mul]
  exact (Nat.pow_le_pow_left (by decide) v).trans e

theorem weaken (h : K^(4*k-1) < (C*m)^k) (t : C ≤ n) :
    K^(4*k-1) < (n*m)^k := h.trans_le (Nat.pow_le_pow_left (Nat.mul_le_mul_right m t) k)

theorem seventh (y : K^27 < (10^30*4^3*m)^7) :
    K^27 < (10^36*m)^7 := weaken (k:=7) y (by decide)

theorem drop (g : 5^v ≤ K^2) (y : K^35 < (10^6*10^24*(v+1)^3*m)^9) :
    K^27 < (10^36*m)^7 := by
  have l := lower (k:=9) (h:=95) (r:=7) (C:=10^6*10^24)
    (power_two g) (by decide) (by decide) (by decide) (by decide) y
  exact weaken (k:=7) l (by decide)

def rate : ℕ := 10^1762
def codeBase : ℕ := 2^2897

theorem upper_rate : 10^6*amount codeBase 6*3^3 ≤ rate := by decide +kernel

theorem raised_rate (y : K^27 < (10^36*m)^7) :
    K^27 < (rate*m)^7 := weaken (k:=7) y (by decide +kernel)

theorem width (e : 8 ≤ K) (b : n ≤ K)
    (g : 24*m ≤ (K+2)^4-n^4) :
    m ≤ K^3*(K+2-n) := by
  obtain ⟨d,t⟩ := Nat.exists_eq_add_of_le b
  have h : (K+2)^4 ≤ n^4+4*(K+2)^3*(K+2-n) := by
    rw [t,show n+d+2-n=d+2 by omega]
    ring_nf
    omega
  have q : (K+2)^3 ≤ 2*K^3 := by
    have i := Nat.pow_le_pow_left (by omega : 4*(K+2) ≤ 5*K) 3
    rw [mul_pow,mul_pow] at i
    omega
  have u := Nat.mul_le_mul_right (K+2-n) q
  rw [mul_assoc] at u
  rw [mul_assoc 4] at h
  omega

end
end A366724.Brace
#print axioms A366724.Brace.power_two
#print axioms A366724.Brace.seventh
#print axioms A366724.Brace.drop
#print axioms A366724.Brace.upper_rate
#print axioms A366724.Brace.raised_rate
#print axioms A366724.Brace.width
end

/- BraceGap -/
section
namespace A366724.Brace
open Finset 
noncomputable section

variable {N K m n v k r C h : ℕ}

theorem spread (v : K^27 < (C*m)^7) (g : m ≤ K^3*n) :
    K^6 < (C*n)^7 := by
  have a := v.trans_le (Nat.pow_le_pow_left (Nat.mul_le_mul_left C g) 7)
  apply Nat.lt_of_mul_lt_mul_left (a:=K^21)
  rw [← pow_add]
  rw [show C*(K^3*n)=K^3*(C*n) by ring,mul_pow,← pow_mul] at a
  exact a

theorem asymptotic (f : Full codeBase 6 7)
    (h : Lyric.Scale 3 K m (n:ℝ)) (p : 48*3*(m:ℝ)<(K:ℝ)^4 → Four n m) :
    K^27 < (rate*m)^7 := by
  have e := reject (show 1 ≤ codeBase by decide +kernel) (by decide) (by decide) f h p
  unfold Lyric.pay at e
  have t : K^27 < (10^6*amount codeBase 6*3^3*m)^7 := by exact_mod_cast e
  exact weaken (k:=7) t upper_rate

end
end A366724.Brace
#print axioms A366724.Brace.spread
#print axioms A366724.Brace.asymptotic
end
