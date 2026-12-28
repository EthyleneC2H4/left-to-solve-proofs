import PollenProjection
import GlyphMotion
import Grove11

/- PollenCell -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Rowan.MW
variable {R : W.Point}
open Rowan.Glyph

theorem scale_core {B T : ℝ} (p : 0<B) :
    core (T/B) * B^3=T^3-431*T*B^2-3600*B^3 := by
  unfold core
  field_simp

theorem locate {B T : ℝ} (p : 0<B) (l : 24*B < T)
    (a : T^3 < 431*T*B^2+3600*B^3)
    (b : 431*(T+1)*B^2+3600*B^3 < (T+1)^3) (h : Limit r) :
    T ≤ B*r ∧ B*r ≤ T+1 := by
  have k : 24 ≤ T/B := (le_div_iff₀ p).mpr l.le
  have u : 24 ≤ (T+1)/B := (le_div_iff₀ p).mpr (by linarith only [l])
  rw [mul_comm]
  constructor
  · apply (div_le_iff₀ p).mp
    apply compare k h.1
    rw [h.2.2]
    apply le_of_mul_le_mul_right _ (show 0<B^3 by positivity)
    rw [zero_mul,scale_core p]
    linarith only [a]
  apply (le_div_iff₀ p).mp
  apply compare h.1 u
  rw [h.2.2]
  apply le_of_mul_le_mul_right _ (show 0<B^3 by positivity)
  rw [zero_mul,scale_core p]
  linarith only [b]

theorem place_root (h : Limit r) : (F:ℝ) ≤ S*r ∧ S*r ≤ (F:ℝ)+1 := by
  exact locate (by exact_mod_cast scale_pos) (by exact_mod_cast place.1)
    (by exact_mod_cast lower_root) (by exact_mod_cast upper_root) h

def form (B T : ℝ) := 448044019*T^2+10699833600*T*B+55301724061*B^2

theorem grow_form {B X Y : ℝ} (b : 0 ≤ B) (p : 0 ≤ X) (e : X ≤ Y) :
    form B X ≤ form B Y := by unfold form;gcongr

theorem on_nat (a : ℕ) : (value a:ℝ)=form S a := by unfold form value;push_cast;rfl

theorem denom (h : Limit r) :
    (value F:ℝ) ≤ (S:ℝ)^2*height r ∧ (S:ℝ)^2*height r ≤ value (F+1) := by
  have p : 0 < r := by linarith only [h.1]
  obtain ⟨a,b⟩ := place_root h
  rw [on_nat,on_nat,Nat.cast_add,Nat.cast_one,
    show (S:ℝ)^2*height r=form S (S*r) by unfold height form;ring]
  exact ⟨grow_form (by positivity) (by positivity) a,
    grow_form (by positivity) (by positivity) b⟩

end
end A366724.Pollen
#print axioms A366724.Pollen.place_root
#print axioms A366724.Pollen.denom
end

/- PollenBins -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Rowan.MW
variable {R : W.Point}
open Rowan.Glyph

theorem real_bracket {x d : ℝ} {n l h : ℕ} (p : 0<l)
    (a : x*d=(n:ℝ)) (b : (l:ℝ) ≤ d) (c : d ≤ (h:ℝ)) :
    ((n/h:ℕ):ℝ) ≤ x ∧ x ≤ (rise n l:ℝ) := by
  have g : 0<d := lt_of_lt_of_le (by exact_mod_cast p) b
  constructor
  · apply le_of_mul_le_mul_right _ g
    rw [a]
    apply (mul_le_mul_of_nonneg_left c (by positivity)).trans
    exact_mod_cast Nat.div_mul_le_self n h
  apply le_of_mul_le_mul_right _ g
  rw [a]
  apply le_trans _ (mul_le_mul_of_nonneg_left b (by positivity))
  exact_mod_cast Rowan.Glyph.ceil n p

theorem place_center (h : Limit r) :
    ((num/value (F+1):ℕ):ℝ) ≤ S*(6400/center r) ∧
    S*(6400/center r) ≤ (rise num (value F):ℝ) := by
  have w : 0 < S := scale_pos
  have p : 0 < value F := by unfold value; generalize F=z; generalize S=s at w ⊢; positivity
  have k : 0 < height r := by linarith only [high h]
  obtain ⟨a,b⟩ := denom h
  refine real_bracket p ?_ a b
  unfold center num
  push_cast
  field_simp
  norm_num

theorem in_bin {n t d : ℕ} {u : ℚ} {y : ℝ} (p : 0 ≤ u)
    (a : (n:ℝ) ≤ y) (b : y ≤ t) (c : |(S:ℝ)*u-y| ≤ (d:ℝ)) :
    Has ⟨n-d,t+d⟩ u := by
  rw [abs_le] at c
  constructor
  · apply Rowan.Glyph.limit (mul_nonneg pos.le p)
    exact_mod_cast (show (n:ℝ)-d ≤ S*(u:ℝ) by linarith only [a,c.1])
  change S*u ≤ ((t+d:ℕ):ℚ)
  rw [Nat.cast_add]
  exact_mod_cast (show (S:ℝ)*u ≤ t+d by linarith only [b,c.2])

set_option exponentiation.threshold 9500 in
theorem enough : S*2^200 ≤ wiggle*2^7200 := by decide +kernel

theorem small_scale (g : 2^7200 ≤ m) : 2^100 ≤ m :=
  (pow_le_pow_right₀ (by decide) (by decide : 100 ≤ 7200)).trans g

set_option exponentiation.threshold 9500 in
theorem step_error {t : ℝ} (e : |t| * m ≤ 2^200) (g : 2^7200 ≤ m) :
    (S:ℝ)*|t| ≤ wiggle := by
  have k : (2:ℝ)^7200 ≤ (m:ℝ) := by exact_mod_cast g
  have f : (S:ℝ)*2^200 ≤ wiggle*(2:ℝ)^7200 := by exact_mod_cast enough
  apply le_of_mul_le_mul_right _ (lt_of_lt_of_le (by positivity) k)
  rw [mul_assoc]
  exact (mul_le_mul_of_nonneg_left e (by positivity)).trans
    (f.trans (mul_le_mul_of_nonneg_left k (by positivity)))

end
end A366724.Pollen
#print axioms A366724.Pollen.place_center
#print axioms A366724.Pollen.in_bin
#print axioms A366724.Pollen.step_error
end

/- PollenTime -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Rowan.MW
variable {R : Bright}
open Rowan.Glyph

theorem left_coord : coord leftGen=10438 := first_coord

theorem right_coord : coord rightGen=
    20209470483198081637288732934605134/2369439930973992958746801605569 := by
  have u := Rowan.MW.twice Rowan.MW.second
  change coord (B+B)=_
  change Rowan.dup (coord (B+B)) bx at u
  generalize coord (B+B)=q at u ⊢
  unfold Rowan.dup Rowan.slope Rowan.cubic bx at u
  norm_num at u
  linarith only [u]

theorem at_first : Has Rowan.Glyph.first (Rowan.Glyph.V leftGen) := by
  have e : Rowan.Glyph.V leftGen=(((6400:ℕ):ℚ)/(10438:ℕ)) := by
    unfold Rowan.Glyph.V wideV
    rw [left_coord]
    norm_num
  rw [e]
  exact exact_bin (by decide)

theorem at_second : Has Rowan.Glyph.second (Rowan.Glyph.V rightGen) := by
  have e : Rowan.Glyph.V rightGen=(((6400*2369439930973992958746801605569:ℕ):ℚ)/
      (20209470483198081637288732934605134:ℕ)) := by
    unfold Rowan.Glyph.V wideV
    rw [right_coord]
    norm_num
  rw [e]
  exact exact_bin (by decide)

theorem at_aim (d : Address x m R) (g : 2^7200 ≤ m) :
    Has aim (Rowan.Glyph.V R) := by
  obtain ⟨r,l⟩ := root
  obtain ⟨a,b⟩ := place_center l
  have k := (Pollen.near 6400 (by norm_num) (by norm_num) l d (small_scale g)).2
  apply in_bin (Rowan.Glyph.sign R).1 a b
  rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg S)]
  unfold Rowan.Glyph.V wideV
  push_cast
  exact step_error k g

theorem large_index {i j : ℤ} (d : Address x m R) (g : 2^7200 ≤ m)
    (e : R=i • leftGen+j • rightGen) :
    ¬(|i| ≤ (2:ℤ)^1280 ∧ |j| ≤ (2:ℤ)^1280) := by
  rintro ⟨a,b⟩
  exact far_large a b (small_time at_first a_ok) (small_time at_second b_ok)
    (large_time (at_aim d g) two) e

end
end A366724.Pollen
#print axioms A366724.Pollen.right_coord
#print axioms A366724.Pollen.at_first
#print axioms A366724.Pollen.at_second
#print axioms A366724.Pollen.at_aim
#print axioms A366724.Pollen.large_index
end

/- PollenView -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}

open Rowan.MW

def level (P : Bright) := (7225/6400:ℝ)*Rowan.Glyph.V P
theorem level_coord (P : Bright) : level P=7225/(coord P:ℝ) := by
  unfold level Rowan.Glyph.V Rowan.Glyph.wideV
  push_cast
  ring

set_option maxHeartbeats 800000 in
theorem view : View rowan.A rowan.B rowan.C level := by
  refine ⟨by simp [level,Rowan.Glyph.null],
          fun P ↦ by simp only [level,Rowan.Glyph.reflect],?_,?_⟩
  · intro P Q
    have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Rowan.Glyph.law P Q).1
    unfold Rowan.Glyph.same at e
    unfold base level Data.A Data.B Data.C rowan
    push_cast at e ⊢
    linear_combination (7225/6400)^2/6400^4 * e
  intro P Q
  have e := congrArg (fun t : ℚ ↦ (t:ℝ)) (Rowan.Glyph.law P Q).2
  unfold Rowan.Glyph.same Rowan.Glyph.mid at e
  unfold base mix level Data.A Data.B Data.C rowan
  push_cast at e ⊢
  linear_combination (7225/6400)/6400^4 * e

end
end A366724.Pollen
#print axioms A366724.Pollen.level_coord
#print axioms A366724.Pollen.view
end

/- PollenGenerator -/
section
namespace A366724.Pollen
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

open Rowan.MW
theorem target_A (h : RealCurve rowan.A rowan.B rowan.C x w T) (z : GroveRind.Basis) :
    Target z x w (level leftGen) := by
  rw [level_coord,left_coord]
  have e : (7225:ℝ)/((10438:ℚ):ℝ)=
      ((7225:ℤ):ℝ)/((10438:ℤ):ℝ) := by norm_num
  rw [e]
  apply selected h z _ _ 59597580
    (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,rowan]

set_option maxHeartbeats 800000 in
theorem target_B (h : RealCurve rowan.A rowan.B rowan.C x w T) (z : GroveRind.Basis) :
    Target z x w (level rightGen) := by
  rw [level_coord,right_coord]
  have e : (7225:ℝ)/(((20209470483198081637288732934605134/2369439930973992958746801605569:ℚ)):ℝ)=
      ((17119203501287099126945641600236025:ℤ):ℝ)/
      ((20209470483198081637288732934605134:ℤ):ℝ) := by norm_num
  rw [e]
  apply selected h z _ _ 130065176091876366189391725945508354779588254213381289114607858236860
    (by decide) (by decide) (by decide) (by decide) (by decide)
  norm_num [rhs,curve,Data.A,Data.B,Data.C,rowan]

end
end A366724.Pollen
#print axioms A366724.Pollen.selected
#print axioms A366724.Pollen.target_A
#print axioms A366724.Pollen.target_B
end

/- PollenCubic -/
section
namespace A366724.Pollen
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
    Cost (six θ η) 4730625 (2^100) ∧ Cost (six θ η) (height θ) (2^100) := by
  have f : θ^3=((431:ℤ):ℝ)*θ+3600 := by
    have e := h.2.2
    unfold core at e
    push_cast
    linear_combination e
  have p : Cost (six θ η) θ 65536 :=
    scaled_cubic (l:=431) (m:=3600) (by push_cast at f ⊢;linear_combination f)
      (by decide) (by decide) (by decide) η
  have a := integer (six θ η) 448044019
  have b := integer (six θ η) 10699833600
  have c := integer (six θ η) 55301724061
  have d := integer (six θ η) 4730625
  norm_num at a b c d
  exact ⟨d.weak (by norm_num),(((a.times (p.pow 2)).plus (b.times p)).plus c).weak (by norm_num)⟩

end
end A366724.Pollen
#print axioms A366724.Pollen.scaled_cubic
#print axioms A366724.Pollen.fees
end

/- PollenTarget -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}


theorem data : rowan.chosen := Or.inl rfl

theorem aim_value (g : Limit θ) :
    0 < height θ ∧
    (rowan.q:ℝ)^2*4730625/height θ=7225/center θ ∧
    0 ≤ 7225/center θ ∧ 7225/center θ ≤ 1/4 := by
  have p : 0 < height θ := by linarith only [high g]
  have a : 0 < center θ := div_pos p (by norm_num)
  refine ⟨p,?_,by positivity,(div_le_iff₀ a).mpr ?_⟩
  · unfold center rowan
    push_cast
    field_simp
    norm_num
  unfold center height
  linarith only [g.1,sq_nonneg θ]

theorem target_center (g : Limit θ) (h : RealCurve rowan.A rowan.B rowan.C x w T) :
    ∃ z : GroveRind.Basis, z 0=1 ∧ Target z x w (7225/center θ) := by
  obtain ⟨p,v,i,j⟩ := aim_value g
  rw [← v]
  apply GroveCrest.get h data p (by norm_num) _ (fees g)
  rw [v]
  exact mul_nonneg i (h.parameters.gate (by rw [abs_of_nonneg i];exact j)).le

end
end A366724.Pollen
#print axioms A366724.Pollen.aim_value
#print axioms A366724.Pollen.target_center
end

/- PollenEnd -/
section
namespace A366724.Pollen
open Finset 
noncomputable section

open Polynomial Orchid GroveRind Filter
open scoped Topology
open GroveWisp GroveSeam GroveStem Lilt GroveHawk GroveCrest Copse
variable {x w : ℂ → ℂ} {θ T : ℝ} {m u : ℤ} {z : GroveRind.Basis}


open Rowan.MW
variable {R : Bright}

theorem ceiling {n : ℕ} (u₁ : 0<m) (h : Tier m n) :
    2^84*m^6 ≤ 10^digits (n+3) := by
  apply le_trans (mul_le_mul (by decide : (2:ℤ)^84 ≤ 10^26)
    (pow_le_pow_left₀ u₁.le h.2.1 6) (by positivity) (by positivity))
  rw [← pow_mul,← pow_add]
  apply pow_le_pow_right₀ (by decide)
  have c := digits_min (n+3)
  rw [pow_add] at c
  have t : (1:ℕ) ≤ 4^n := Nat.one_le_pow n 4 (by decide)
  omega

theorem combo (w : Rowan.Classes) (f : Rowan.Hazel.Exhausted)
    (d : Address u m R) (g : 2^7200 ≤ m) {n : ℕ} (y : Tier m n) :
    ∃ i j : ℤ, GroveHawk.Code i j 0 n ∧ R=i • leftGen+j • rightGen := by
  have p := small_scale g
  have a := smaller d p
  have l : ht R ≤ 10^digits (n+2+1) := a.trans (ceiling (by omega) y)
  obtain ⟨i,j,b,c,e⟩ := right_pair w f (R:=R) (positive d p) (n+2) l
  have t : (2:ℤ)^(n+2+5) ≤ 2^(n+10) := pow_le_pow_right₀ (by decide) (by omega)
  exact ⟨i,j,⟨b.le.trans t,c.le.trans t,by rw [abs_zero];positivity,
    fun s ↦ large_index d g e ⟨s.1,s.2.1⟩⟩,e⟩

set_option exponentiation.threshold 7300 in
theorem eliminate (w : Rowan.Classes) (f : Rowan.Hazel.Exhausted)
    (d : Address u m R) (g : 2^7200 ≤ m) : False := by
  obtain ⟨n,v⟩ := some_tier ((by decide +kernel : (10:ℤ)^1024 < 2^7200).trans_le g)
  obtain ⟨i,j,c,e⟩ := combo w f d g v
  obtain ⟨x,y,s,h⟩ := on_data data
  obtain ⟨r,l⟩ := root
  obtain ⟨z,b,t⟩ := target_center l h
  have a := target_A h z
  have k := near 7225 (by norm_num) (by norm_num) l d (small_scale g)
  apply GroveCrest.exclude h (GroveRind.model data) view b c v a (target_B h z) a t
  · rw [zero_zsmul,add_zero,← e,level_coord]
    exact k.1
  rw [zero_zsmul,add_zero,← e,level_coord]
  exact k.2.trans (pow_le_pow_right₀ (by norm_num) (by decide))

theorem conditional (w : Rowan.Classes) (e : Rowan.Hazel.Exhausted)
    {a : ℤ} (p : 0<a) (g : 2^7200 ≤ m) :
    ¬Fork.AP a 2 1 m := by
  intro f
  have y := small_scale g
  have h : Fork.Ray 2 1 m := ⟨by decide,by decide,by omega,by decide,by omega⟩
  obtain ⟨R,d⟩ := address h p f
  let T : Bright := ⟨R,Or.inr (positive d y)⟩
  exact eliminate (R:=T) w e d g

end
end A366724.Pollen
#print axioms A366724.Pollen.ceiling
#print axioms A366724.Pollen.combo
#print axioms A366724.Pollen.eliminate
#print axioms A366724.Pollen.conditional
end
