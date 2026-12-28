import LumenSize

/- LumenView -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}

open Briar.MW

def level (P : W.Point) := (12100/10000:ℝ)*Briar.Mica.V P
theorem level_coord (P : W.Point) : level P=12100/(coord P:ℝ) := by
  unfold level Briar.Mica.V
  push_cast
  ring

set_option maxHeartbeats 800000 in
theorem view : View briar.A briar.B briar.C level := by
  refine ⟨by simp [level,Briar.Mica.null],
          fun P ↦ by simp only [level,Briar.Mica.reflect],?_,?_⟩
  · intro P Q
    have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Briar.Mica.law P Q).1
    unfold Briar.Mica.same at e
    unfold base level Data.A Data.B Data.C briar
    push_cast at e ⊢
    linear_combination (12100/10000)^2/10000^4 * e
  intro P Q
  have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Briar.Mica.law P Q).2
  unfold Briar.Mica.same Briar.Mica.mid at e
  unfold base mix level Data.A Data.B Data.C briar
  push_cast at e ⊢
  linear_combination (12100/10000)/10000^4 * e

end
end A366724.Lumen
#print axioms A366724.Lumen.level_coord
#print axioms A366724.Lumen.view
end

/- LumenGenerator -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}

theorem selected {a b c : ℚ} {r : ℝ} (h : RealCurve a b c x w r) (z : GroveRind.Basis)
    (p d y : ℤ) (dp : 0 < d) (pp : 0 ≤ p)
    (dl : d ≤ 2^128) (pl : p ≤ 2^128) (yl : |y| ≤ 2^256)
    (e : (d:ℝ)^4*rhs (a:ℝ) b c (p/d) = (y:ℝ)^2) :
    Target z x w ((p:ℝ)/d) := by
  have u : (0:ℝ) < d := by exact_mod_cast dp
  have g : (0:ℝ) ≤ p := by exact_mod_cast pp
  have k : 0 ≤ rhs (a:ℝ) b c (p/d) := by
    apply nonneg_of_mul_nonneg_right _ (pow_pos u 4)
    rw [e]
    exact sq_nonneg _
  obtain ⟨t,i,v⟩ := h.cycle.range (div_nonneg g u.le) k
  apply realize (H:=2^128) h i v u _ _ _ (one_le_pow₀ (by norm_num))
    (pow_le_pow_right₀ (by norm_num) (by decide))
  · apply (integer z d).weak
    rw [abs_of_pos u]
    exact_mod_cast dl
  · rw [mul_div_cancel₀ _ u.ne']
    apply (integer z p).weak
    rw [abs_of_nonneg g]
    exact_mod_cast pl
  apply sign_cost (a:=(y:ℝ))
  · rw [mul_pow,← pow_mul,h.cycle.run.energy,v]
    exact e
  apply (integer z y).weak
  rw [← pow_mul]
  exact_mod_cast yl

open Briar.MW
theorem target_A (h : RealCurve briar.A briar.B briar.C x w T) (z : GroveRind.Basis) :
    Target z x w (level A) := by
  rw [level_coord]
  change Target z x w (12100/((Briar.ax:ℚ):ℝ))
  have e : (12100:ℝ)/((Briar.ax:ℚ):ℝ)=
      ((160263662601883960900:ℤ):ℝ)/((188174522099591088810:ℤ):ℝ) := by
    norm_num [Briar.ax]
  rw [e]
  apply selected h z _ _ 3367731631422712607498053378592142872640
    (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,briar]

end
end A366724.Lumen
#print axioms A366724.Lumen.selected
#print axioms A366724.Lumen.target_A
end

/- LumenCubic -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}

set_option maxHeartbeats 600000 in
theorem scaled_cubic {l m : ℤ} (e : θ^3=l*θ+m) (p : 0 ≤ l) (q : 0 ≤ m) (b : l+m ≤ 65536)
    (η : ℝ) : Cost (six θ η) θ 65536 := by
  have u : |(l:ℝ)|+|(m:ℝ)| ≤ 65536 := by
    rw [abs_of_nonneg (by exact_mod_cast p : (0:ℝ) ≤ l),
        abs_of_nonneg (by exact_mod_cast q : (0:ℝ) ≤ m)]
    exact_mod_cast b
  refine ⟨by norm_num,?_⟩
  intro i
  fin_cases i
  · exact ⟨![0,1,0,0,0,0],by simp [six,value,Fin.sum_univ_succ],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · exact ⟨![0,0,1,0,0,0],by simp [six,value,Fin.sum_univ_succ,sq],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![m,l,0,0,0,0],?_,?_⟩
    · simp [six,value,Fin.sum_univ_succ]
      linear_combination e
    simpa [amount,Fin.sum_univ_succ,add_comm] using u
  · exact ⟨![0,0,0,0,1,0],by simp [six,value,Fin.sum_univ_succ,mul_comm],
      by norm_num [amount,Fin.sum_univ_succ]⟩
  · refine ⟨![0,0,0,0,0,1],?_,by norm_num [amount,Fin.sum_univ_succ]⟩
    simp [six,value,Fin.sum_univ_succ]
    ring
  refine ⟨![0,0,0,m,l,0],?_,?_⟩
  · simp [six,value,Fin.sum_univ_succ]
    linear_combination η * e
  simpa [amount,Fin.sum_univ_succ,add_comm] using u


theorem fees (h : Limit θ) (η : ℝ) :
    Cost (six θ η) 18922500 (2^100) ∧ Cost (six θ η) (height θ) (2^100) := by
  have f : θ^3=((2684:ℤ):ℝ)*θ+57600 := by
    have e := h.2.2
    unfold core at e
    push_cast
    linear_combination e
  have p : Cost (six θ η) θ 65536 :=
    scaled_cubic (l:=2684) (m:=57600) (by push_cast at f ⊢;linear_combination f)
      (by decide) (by decide) (by decide) η
  have a := integer (six θ η) 520605031
  have b := integer (six θ η) 25933881600
  have c := integer (six θ η) 149627481796
  have d := integer (six θ η) 18922500
  norm_num at a b c d
  exact ⟨d.weak (by norm_num),(((a.times (p.pow 2)).plus (b.times p)).plus c).weak (by norm_num)⟩

end
end A366724.Lumen
#print axioms A366724.Lumen.scaled_cubic
#print axioms A366724.Lumen.fees
end

/- LumenTarget -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}


theorem data : briar.chosen := Or.inr rfl

theorem aim_value (g : Limit θ) :
    0 < height θ ∧
    (briar.q:ℝ)^2*18922500/height θ=12100/center θ ∧
    0 ≤ 12100/center θ ∧ 12100/center θ ≤ 1/4 := by
  have p : 0 < height θ := by linarith only [high g]
  have a : 0 < center θ := div_pos p (by norm_num)
  refine ⟨p,?_,by positivity,(div_le_iff₀ a).mpr ?_⟩
  · unfold center briar
    push_cast
    field_simp
    norm_num
  unfold center height
  linarith only [g.1,sq_nonneg θ]

theorem target_center (g : Limit θ) (h : RealCurve briar.A briar.B briar.C x w T) :
    ∃ z : GroveRind.Basis, z 0=1 ∧ Target z x w (12100/center θ) := by
  obtain ⟨p,v,i,j⟩ := aim_value g
  rw [← v]
  apply GroveCrest.get h data p (by norm_num) _ (fees g)
  rw [v]
  exact mul_nonneg i (h.parameters.gate (by rw [abs_of_nonneg i];exact j)).le

end
end A366724.Lumen
#print axioms A366724.Lumen.aim_value
#print axioms A366724.Lumen.target_center
end

/- LumenEnd -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}


open Briar.MW
variable {R : W.Point}

set_option exponentiation.threshold 4200 in
theorem eliminate (ef : Briar.Exhausted) (d : Address u m R) (g : 2^4096 ≤ m) :
    False := by
  obtain ⟨n,v⟩ := some_tier ((by decide +kernel : (10:ℤ)^1024 < 2^4096).trans_le g)
  obtain ⟨i,e⟩ := generates ef R
  obtain ⟨x,w,s,h⟩ := on_data data
  obtain ⟨r,f⟩ := root
  obtain ⟨z,b,t⟩ := target_center f h
  have q := target_A h z
  have k := near 12100 (by norm_num) (by norm_num) f d (small_scale g)
  apply GroveCrest.exclude h (GroveRind.model data) view b (code d g v e) v q q q t
  · rw [zero_zsmul,add_zero,add_zero,← e,level_coord]
    exact k.1
  rw [zero_zsmul,add_zero,add_zero,← e,level_coord]
  exact k.2.trans (pow_le_pow_right₀ (by norm_num) (by decide))

theorem conditional (ef : Briar.Exhausted) {a : ℤ} (p : 0<a) (g : 2^4096 ≤ m) :
    ¬ Fork.AP a 3 2 m := by
  intro f
  have y := small_scale g
  have h : Fork.Ray 3 2 m := ⟨by decide,by decide,by omega,by decide,by omega⟩
  obtain ⟨R,d⟩ := address h p f
  exact eliminate ef d g

end
end A366724.Lumen
#print axioms A366724.Lumen.eliminate
#print axioms A366724.Lumen.conditional
end
