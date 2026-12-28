import Weights
import StripSize
namespace A366724.Seven
variable {k b d r s t i z q : ℤ}

theorem floor_box {A B : ℤ} (pos : 0 < B) :
    0 ≤ A-(A/B)*B ∧ A-(A/B)*B < B := by
  have h := Int.emod_add_mul_ediv A B
  have n := Int.emod_nonneg A pos.ne'
  have m := Int.emod_lt_of_pos A pos
  rw [mul_comm B] at h
  omega

theorem small_digits (ip : |i| ≤ 3) (l : -3450 ≤ q) (h : q ≤ 250)
    (f : z ≤ 0 ∧ 0 ≤ z+1660) (v : valid q z ⟨i,s⟩) : -2 ≤ s ∧ s ≤ 17 := by
  obtain ⟨a,b⟩ := abs_le.mp ip
  interval_cases i <;> norm_num [valid,atSlope,localLevel] at v <;> omega

theorem angle (kp : 10^13 ≤ k) (ip : |i| ≤ 3)
    (dc : 25000*|3*d-2*k| ≤ k) (dp : 0 ≤ d) (dk : d ≤ k)
    (sp : |s| ≤ 50) (tok : Token (k+i) (d+s) t)
    (hit : cost (k+i) (d+s) t=cost k d r+change k b i) :
    valid (theta k b/k^2) (-(7200*d*r/k^2)-20) ⟨i,s⟩ := by
  have eq := strip_equation hit
  have u := abs_le.mp (strip_noise kp dp dk dc ip sp)
  have v := strip_cover kp dp dk dc ip sp tok
  have k0 : 0 < k := by omega
  have p : 0 < k^2 := by positivity
  have A := floor_box (A:=7200*d*r) p
  have B := floor_box (A:=theta k b) p
  have y := abs_le.mp (I.times ip
    (show |theta k b-theta k b/k^2*k^2| ≤ k^2 by rw [abs_le];omega))
  simp only [valid,atSlope]
  constructor
  · apply le_of_mul_le_mul_right _ p
    linarith only [A.1,A.2,y.1,y.2,eq,v.1,u.1,u.2,p]
  apply le_of_mul_le_mul_right _ p
  linarith only [A.1,A.2,y.1,y.2,eq,v.2,u.1,u.2,p]

theorem slope_range (kp : 10^13 ≤ k) (bp : 6*|b| ≤ 37*k^2) :
    -3450 ≤ theta k b/k^2 ∧ theta k b/k^2 ≤ 250 := by
  have k0 : 0 < k := by omega
  have p : 0 < k^2 := by positivity
  have h := floor_box (A:=theta k b) p
  have g : -3450*k^2 ≤ theta k b ∧ theta k b ≤ 250*k^2 := by
    unfold theta
    constructor <;> linarith only [bp,neg_le_abs b,le_abs_self b]
  constructor
  · by_contra! bad
    have a := mul_le_mul_of_nonneg_right (show theta k b/k^2 ≤ -3451 by omega) p.le
    linarith only [a,h.2,g.1]
  exact le_of_mul_le_mul_right (by linarith only [g.2,h.1]) p

theorem forbid_points (kp : 10^13 ≤ k) (bp : 6*|b| ≤ 37*k^2)
    (core : Token k d r) (near : 1000*|27*cost k d r-80*k^3| ≤ k^3)
    (pts : ∀ i : ℤ, |i| ≤ 3 → ∃ e t, Token (k+i) e t ∧
      cost (k+i) e t=cost k d r+change k b i) : False := by
  have dc := centered kp core near
  have dp := core.1
  have dk := core.2.1
  have pr : 0 ≤ d := by omega
  have kt : 0 < k := by omega
  have base := strip_cover (s:=0) (i:=0) (t:=r) kp pr dk dc (by decide) (by decide)
    (by simpa using core)
  simp only [add_zero] at base
  have k2 : 0 < k^2 := by positivity
  have y := floor_box (A:=7200*d*r) k2
  have up : 7200*d*r/k^2 ≤ 1604 := le_of_mul_le_mul_right (by linarith only [base.2,y.1]) k2
  have lb : 0 ≤ 7200*d*r/k^2 := Int.ediv_nonneg base.1 k2.le
  let z := -(7200*d*r/k^2)-20
  have home : z ≤ 0 ∧ 0 ≤ z+1660 := by unfold z;omega
  obtain ⟨l,h⟩ := slope_range kp bp
  have all (i : ℤ) : ∃ s t, |i| ≤ 3 → Token (k+i) (d+s) t ∧
      cost (k+i) (d+s) t = cost k d r + change k b i ∧ |s| ≤ 50 := by
    by_cases good : |i| ≤ 3
    · obtain ⟨e,t,g,q⟩ := pts i good
      have sm := displacement kp good dc bp core g q
      exact ⟨e-d,t,fun _ ↦ by rw [show d+(e-d)=e by ring];exact ⟨g,q,sm⟩⟩
    exact ⟨0,0,fun v ↦ (good v).elim⟩
  choose s t hit using all
  have domain (i : ℤ) (ix : |i| ≤ 3) :
      -2 ≤ s i ∧ s i ≤ 17 ∧ valid (theta k b/k^2) z ⟨i,s i⟩ := by
    obtain ⟨p,e,x⟩ := hit i ix
    have w := angle kp ix dc pr dk x p e
    have y := small_digits ix l h home w
    exact ⟨y.1,y.2,w⟩
  obtain ⟨w,ok⟩ := all_weights l h home domain
  refine coefficient_ban (z:=fun j ↦ t j-r) (e:=fun j ↦ tailX k d j (s j) (t j))
    kp pr dk dc ok (fun j q ↦ projected (hit j q).2.1) ?_
  intro j q
  obtain ⟨⟨a,_,c,f⟩,_,u⟩ := hit j q
  have := abs_le.mp q
  exact tailBound kp (by rw [abs_le];omega) q u (by rw [abs_le];omega)
end A366724.Seven
#check @A366724.Seven.forbid_points
#print axioms A366724.Seven.forbid_points
