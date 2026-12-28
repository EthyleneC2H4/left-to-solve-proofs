import LensBin
import ValeRank
namespace A366724.Vale.Lens
noncomputable section
open MW
variable {x m : ℤ}

def hD (x y : ℤ) := dp x y-dn x y

theorem fractionD {x y : ℤ} (w : 0 < x) :
    D ((y:ℚ)/x)*x^4=(hD x y:ℚ) := by
  have p : (0:ℚ) < x := by exact_mod_cast w
  unfold D hD dp dn
  push_cast
  field_simp

theorem small_x (w : 0 ≤ x) (r : 0 ≤ m) (s : m ≤ x) : hX x m ≤ 10^12*x^4 := by
  have t : xp x m ≤ xp x x := by unfold xp;gcongr
  have z : 0 ≤ xn x m := by unfold xn;positivity
  have u : xp x x=183293611072*x^4 := by unfold xp;ring
  rw [u] at t
  unfold hX
  linarith only [t,z,pow_nonneg w 4]

theorem bounds (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) :
    0 < Wd x ∧ 0 < U m ∧ U m ≤ Wd x ∧ hX (Wd x) (U m) ≤ 10^25*m^4 := by
  obtain ⟨u,v⟩ := Beam.between h s w
  have p : 0 < Wd x := by unfold Wd;omega
  have k : 0 < U m := by unfold U;omega
  have l : U m ≤ Wd x := by unfold U Wd;omega
  have j : Wd x ≤ 1000*m := by unfold Wd;omega
  refine ⟨p,k,l,(small_x p.le k.le l).trans ?_⟩
  linarith only [pow_le_pow_left₀ p.le j 4,show 0 ≤ m^4 by positivity]

theorem address (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) (r : radius ≤ m) :
    ∃ P : Base, P.X=X (slope x m)/D (slope x m) ∧ P.num ≤ 10^25*m^4 ∧
      (∃ y, y^2=cubic P.X) ∧ Has aim (8000/P.X) := by
  obtain ⟨p,l,u⟩ := approach h s w r
  obtain ⟨d,f,z⟩ := box l u
  obtain ⟨a,c⟩ := square h p
  have q := on_curve c d
  obtain ⟨P,e⟩ := model q
  refine ⟨P,e,?_,⟨_,by rwa [e]⟩,by rwa [e]⟩
  have y : (0:ℚ) < Wd x := by exact_mod_cast p
  have t : (0:ℚ) < (Wd x:ℚ)^4 := by positivity
  have a₁ : 0 < hX (Wd x) (U m) := by
    have g := mul_pos f t
    rw [slope,fraction p] at g
    exact_mod_cast g
  have a₂ : 0 < hD (Wd x) (U m) := by
    have g := mul_pos d t
    rw [slope,fractionD p] at g
    exact_mod_cast g
  apply le_trans _ (bounds h s w).2.2.2
  apply at_most _ a₁ a₂
  rw [e,← fraction p,← fractionD p,slope]
  exact (mul_div_mul_right _ _ t.ne').symm

end
end A366724.Vale.Lens
#print axioms A366724.Vale.Lens.address
