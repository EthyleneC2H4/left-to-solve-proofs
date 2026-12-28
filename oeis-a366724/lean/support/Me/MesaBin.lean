import MesaChord
import MesaRound
import MesaApprox
namespace A366724.Vale.Mesa
noncomputable section
variable {x m : ℤ} {t : ℚ}

theorem approach (h : Beam.plane x m=0) (s : 100 ≤ m) (w : 7*m ≤ x) (b : radius ≤ m) :
    0 < Wd x ∧ (loT:ℚ) ≤ S*slope x m ∧ (S:ℚ)*slope x m ≤ hiT := by
  have p : 0 < Wd x := by unfold Wd;omega
  refine ⟨p,?_⟩
  have q : (0:ℚ) < Wd x := by exact_mod_cast p
  obtain ⟨l,u⟩ := squeeze h s w b
  unfold slope
  rw [← mul_div_assoc,le_div_iff₀ q,div_le_iff₀ q]
  change (loT:ℤ)*Wd x ≤ (S:ℤ)*U m at l
  change (S:ℤ)*U m ≤ (hiT:ℤ)*Wd x at u
  exact ⟨by exact_mod_cast l,by exact_mod_cast u⟩

theorem values (l : (loT:ℚ) ≤ S*t) (r : (S:ℚ)*t ≤ hiT) :
    (lowerD:ℚ) ≤ (S:ℚ)^4*X t ∧ (S:ℚ)^4*X t ≤ upperD ∧
    (lowerN:ℚ) ≤ 8000*(S:ℚ)^4*D t ∧ 8000*(S:ℚ)^4*D t ≤ upperN := by
  have a : xn S hiT ≤ xp S loT := by decide +kernel
  have b : xn S loT ≤ xp S hiT := by decide +kernel
  have c : dn S hiT ≤ dp S loT := by decide +kernel
  have d : dn S loT ≤ dp S hiT := by decide +kernel
  rw [lowerD,upperD,lowerN,upperN,Nat.cast_sub a,Nat.cast_sub b,Nat.cast_mul,Nat.cast_mul,
    Nat.cast_sub c,Nat.cast_sub d]
  clear a b c d
  generalize loT=i at *
  generalize hiT=j at *
  generalize S=z at *
  have tp : 0 ≤ z*t := (Nat.cast_nonneg _).trans l
  have e : (z:ℚ)^4*X t=xp (z:ℚ) (z*t)-xn (z:ℚ) (z*t) := by unfold X xp xn;ring
  have f : 8000*(z:ℚ)^4*D t=8000*(dp (z:ℚ) (z*t)-dn (z:ℚ) (z*t)) := by unfold D dp dn;ring
  rw [e,f]
  unfold xp xn dp dn
  push_cast
  refine ⟨?_,?_,?_,?_⟩ <;> gcongr

theorem box (l : (loT:ℚ) ≤ S*t) (r : (S:ℚ)*t ≤ hiT) :
    0 < D t ∧ 0 < X t ∧ Has aim (8000/(X t/D t)) := by
  obtain ⟨a,b,c,d⟩ := values l r
  have xp : 0 < lowerD := by decide +kernel
  have np : 0 < lowerN := by decide +kernel
  have s := pos
  have y : 0 < D t := pos_of_mul_pos_right
    (lt_of_lt_of_le (by exact_mod_cast np) c)
    (mul_nonneg (by norm_num) (pow_nonneg s.le 4))
  have p : 0 < X t := pos_of_mul_pos_right
    (lt_of_lt_of_le (by exact_mod_cast xp) a) (pow_nonneg s.le 4)
  have v := mul_le_mul_of_nonneg_right c s.le
  have w := mul_le_mul_of_nonneg_right d s.le
  rw [← Nat.cast_mul] at v w
  refine ⟨y,p,bracket xp ?_ v w a b⟩
  generalize (S:ℚ)=q at *
  field_simp

end
end A366724.Vale.Mesa
#print axioms A366724.Vale.Mesa.box
#print axioms A366724.Vale.Mesa.approach

