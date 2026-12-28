import HorizAngle
import ShallowRows
namespace A366724.Horizontal
open Local RowTest
variable {k j p m L y : ℕ} {q : Sector}

theorem edge (big : 599 ≤ k) (cost : 10*m ≤ 17*k^2)
    (left : k ≤ 6*j) (cap : 2*j ≤ k) : k+2*m ≤ Local.span k j := by
  have a := formula (by omega : j ≤ k+1)
  have b : 2*(k:ℤ)^3 ≤ 42*(j:ℤ)*(j-1)*(3*(k:ℤ)+4-2*j) := by
    have f := mul_le_mul (show (k:ℤ) ≤ 6*j by omega)
      (show (k:ℤ) ≤ 7*((j:ℤ)-1) by omega) (by omega) (by omega)
    have j0 : (0:ℤ) ≤ j-1 := by omega
    have w := mul_le_mul f (show 2*(k:ℤ) ≤ 3*k+4-2*(j:ℤ) by omega)
      (by omega) (by positivity)
    linarith only [w]
  unfold T at a
  have c : (k:ℤ)^3 ≤ 126*Local.span k j := by linarith only [a,b]
  have t : k^3 ≤ 126*Local.span k j := by exact_mod_cast c
  have d := Nat.mul_le_mul_right k big
  have e := Nat.mul_le_mul_right (k^2) big
  linarith only [t,cost,d,e,big]

theorem far_edge (big : 599 ≤ k) (cost : 10*m ≤ 17*k^2)
    (left : k ≤ 6*j) (cap : 2*(j+p) ≤ k) :
    Local.span k (j+p)+2*m ≤ Local.span k k := by
  have a := edge big cost left (by omega)
  have z := reflect (k:=k) (j:=j+p) (by omega)
  have t := Local.span_mono k (show j ≤ k+2-(j+p) by omega)
  rw [span_step k k,show k+1-k=1 by omega,mul_one] at z
  omega

theorem place (big : 599 ≤ k) (ad : Admit q)
    (mp : 1 ≤ m) (lim : 10000*m ≤ q.hi*k^2) :
    ∃ j p : ℕ, 1 ≤ p ∧ k ≤ 6*j ∧ 2*(j+p) ≤ k ∧ m ≤ p*width k j ∧
      ∀ i : ℕ, j ≤ i → i < j+p → Within q k (k+1-i : ℕ) := by
  obtain ⟨l,t,h,bb⟩ := ad
  let P := (q.h-q.l)*599/1000
  have k0 : (599:ℤ) ≤ k := by omega
  have ph : 100*(q.hi:ℤ) ≤ P*q.h*(1000-q.h) := bb
  have z : 0 < (q.hi:ℤ) := by
    have hh : 0 < q.hi*k^2 := lt_of_lt_of_le (by omega) lim
    exact_mod_cast (Nat.pos_of_mul_pos_right hh)
  have pp : 1 ≤ P := by
    by_contra! no
    have v := mul_nonpos_of_nonpos_of_nonneg (show P ≤ 0 by omega)
      (mul_nonneg (show 0 ≤ q.h by omega) (show 0 ≤ 1000-q.h by omega))
    linarith only [v,ph,z]
  have f := mul_le_mul_of_nonneg_left k0 (show 0 ≤ q.h-q.l by omega)
  have g := mul_le_mul_of_nonneg_right l (Int.natCast_nonneg k)
  have e := mul_le_mul_of_nonneg_right h (Int.natCast_nonneg k)
  let d := q.h*(k:ℤ)/1000
  have du : 1000*d ≤ q.h*k := by unfold d;omega
  have dl : q.h*k < 1000*d+1000 := by unfold d;omega
  have w : 1000*P ≤ (q.h-q.l)*k := by unfold P;omega
  have b : 640*(k:ℤ)-1000 < 1000*(d-P) := by linarith only [w,g,dl]
  let j := k+1-d.toNat
  let p := P.toNat
  have jj : (j:ℤ)=k+1-d := by unfold j;omega
  have pj : (p:ℤ)=P := by unfold p;omega
  have ww : q.h*(1000-q.h)*(k:ℤ)^2 ≤ 1000000*(width k j:ℤ) := by
    have u := mul_nonneg (sub_nonneg.mpr du)
      (show 0 ≤ 1000*d+q.h*(k:ℤ)-1000*k by linarith only [du,dl,g,w,b,k0,pp])
    have y : ((k+1-j:ℕ):ℤ)=d := by omega
    rw [width,Nat.cast_mul,y,jj]
    linarith only [u,show 0 ≤ d by omega]
  have cost : m ≤ p*width k j := by
    have u := mul_le_mul_of_nonneg_left ww (show 0 ≤ P by omega)
    have v := mul_le_mul_of_nonneg_right ph (sq_nonneg (k:ℤ))
    have c := Int.ofNat_le.mpr lim
    push_cast at c
    apply Int.ofNat_le.mp
    rw [Nat.cast_mul,pj]
    linarith only [c,u,v]
  refine ⟨j,p,by omega,by omega,by omega,cost,?_⟩
  intro i a h0
  refine ⟨l,t,h,k0,?_,by omega⟩
  have r : 1000*(d-P) ≥ q.l*(k:ℤ)-999 := by linarith only [w,dl]
  omega

end A366724.Horizontal
#print axioms A366724.Horizontal.place
#print axioms A366724.Horizontal.far_edge
