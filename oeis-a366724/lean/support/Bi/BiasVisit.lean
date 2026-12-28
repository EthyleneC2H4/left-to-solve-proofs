import BiasCheck
import ChordVisit
namespace A366724.Bias
open Seven (Token cost change)
open Chord (Sector Within ratio identity visits numZ shiftX shiftY hit natural_box)
variable {k d e b i r s t : ℤ}

def headingOK (k b : ℤ) := |b| ≤ 22*k^2

theorem change_bound (kp : 560 ≤ k) (ip : |i| ≤ 3) (bp : headingOK k b) :
    |change k b i| ≤ 122*k^2 := by
  have kk := mul_le_mul_of_nonneg_right kp (show 0 ≤ k by omega)
  have d : |6*k^2+18*k-1| ≤ 6*k^2+18*k := by
    rw [abs_le];constructor <;> linarith only [kp,sq_nonneg k]
  have f : |4*k+6| ≤ 5*k := by rw [abs_le];omega
  have h := Seven.I.plus (Seven.I.plus (Seven.I.plus
    (Seven.I.times (show |b| ≤ 22*k^2 from bp) ip)
    (Seven.I.times d (Seven.I.power 2 ip))) (Seven.I.times f (Seven.I.power 3 ip)))
    (Seven.I.power 4 ip)
  unfold change
  exact h.trans (by linarith only [kk,kp])

theorem displacement (kp : 560 ≤ k) (ip : |i| ≤ 3) (dc : ratio k d)
    (bp : headingOK k b) (c : Token k d r) (c' : Token (k+i) e t)
    (hit : cost (k+i) e t = cost k d r+change k b i) : |e-d| ≤ 110 := by
  have ik := abs_le.mp ip
  have g := change_bound kp ip bp
  have bc := natural_box kp (i:=0) (by decide) (e:=d) (t:=r) (by simpa using c)
  have be := natural_box kp ip c'
  have le := c'.1
  have re := c'.2.1
  have k0 : 0 < k := by omega
  have kk := mul_le_mul_of_nonneg_right kp k0.le
  have w : 4*Seven.chord k d e*(e-d)=change k b i-12*i*e*(e+1)+(24*e*t-24*d*r) := by
    unfold Seven.chord
    unfold cost at hit
    linear_combination hit
  have m : |12*i*e*(e+1)| ≤ 38*k^2 := by
    have v := Seven.I.times (Seven.I.times (Seven.I.scale 12 ip)
      (show |e| ≤ k+3 by rw [abs_le];omega)) (show |e+1| ≤ k+4 by rw [abs_le];omega)
    push_cast at v
    exact v.trans (by linarith only [kk,kp])
  obtain ⟨l,u⟩ := dc
  have f := mul_nonneg (show 0 ≤ e by omega) (show 0 ≤ k+3-e by omega)
  have y := mul_nonneg (show 0 ≤ 80*k-100*d by omega) (show 0 ≤ 100*d-20*k by omega)
  have a : 2*k^2 ≤ 5*Seven.chord k d e := by
    unfold Seven.chord
    linarith only [f,sq_nonneg (d-e),y,kk,kp,show e ≤ k+3 by omega]
  have z := Seven.I.plus (Seven.I.minus g m) (show |24*e*t-24*d*r| ≤ 7*k^2 by rw [abs_le];omega)
  rw [← w,abs_mul] at z
  have x := mul_le_mul_of_nonneg_right (le_abs_self (4*Seven.chord k d e)) (abs_nonneg (e-d))
  apply le_of_mul_le_mul_left _ (show 0 < k^2 by positivity)
  linarith only [x,z,mul_le_mul_of_nonneg_right a (abs_nonneg (e-d)),sq_nonneg k]


theorem exclude {q : Sector} (p : Within q k d) {mode : Bool} (qh : q.h ≤ 71) (proof : Complete mode q (seeds mode q))
    (lo : low mode*k^2 ≤ 10*b) (hi : 10*b ≤ high mode*k^2)
    (kp : 560 ≤ k) (dc : ratio k d) (bp : headingOK k b) (c : Token k d r)
    (pts : visits k b d r) : False := by
  have all (i : ℤ) : ∃ s t, (i=0 → s=0) ∧
      (|i| ≤ 3 → Token (k+i) (d+s) t ∧ cost (k+i) (d+s) t=cost k d r+change k b i) := by
    by_cases a : i=0
    · subst i
      exact ⟨0,r,fun _ ↦ rfl,fun _ ↦ by simpa [change] using c⟩
    by_cases g : |i| ≤ 3
    · obtain ⟨u,v,t,x⟩ := pts i g
      exact ⟨u-d,v,fun h ↦ (a h).elim,fun _ ↦ by rw [show d+(u-d)=u by ring];exact ⟨t,x⟩⟩
    exact ⟨0,0,fun _ ↦ rfl,fun h ↦ (g h).elim⟩
  choose s t ok using all
  let v (i : ℤ) := t i-1
  let z (i : ℤ) := numZ k d r i (s i) (t i)
  have step (i : ℤ) (ip : |i| ≤ 3) :
      hit k d (24*d*r) (b-12*d^2) (shiftX k d b) (shiftY k d) i (s i) (v i) (z i) := by
    obtain ⟨ct,h⟩ := (ok i).2 ip
    exact identity ct h
  have origin := step 0 (by decide)
  rw [(ok 0).1 rfl] at origin
  refine impossible p proof qh (by linarith only [lo]) (by linarith only [hi]) origin ?_
  intro i ip
  obtain ⟨ct,h⟩ := (ok i).2 ip
  have z0 := displacement kp ip dc bp c ct h
  rw [add_sub_cancel_left] at z0
  exact ⟨s i,z0,step i ip⟩

end A366724.Bias
#print axioms A366724.Bias.exclude
