import Grove11
import MicaRun
import LumenProjection

/- LumenCell -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Briar.MW
variable {R : W.Point}
open Briar.Mica

theorem scale_core {B T : ℝ} (p : 0<B) :
    core (T/B) * B^3=T^3-2684*T*B^2-57600*B^3 := by
  unfold core
  field_simp

theorem locate {B T : ℝ} (p : 0<B) (l : 60*B < T)
    (a : T^3 < 2684*T*B^2+57600*B^3)
    (b : 2684*(T+1)*B^2+57600*B^3 < (T+1)^3) (h : Limit r) :
    T ≤ B*r ∧ B*r ≤ T+1 := by
  have k : 60 ≤ T/B := (le_div_iff₀ p).mpr l.le
  have u : 60 ≤ (T+1)/B := (le_div_iff₀ p).mpr (by linarith only [l])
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

def form (B T : ℝ) := 520605031*T^2+25933881600*T*B+149627481796*B^2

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
end A366724.Lumen
#print axioms A366724.Lumen.place_root
#print axioms A366724.Lumen.denom
end

/- LumenBins -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Briar.MW
variable {R : W.Point}
open Briar.Mica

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
  exact_mod_cast Briar.Mica.ceil n p

theorem place_center (h : Limit r) :
    ((num/value (F+1):ℕ):ℝ) ≤ S*(10000/center r) ∧
    S*(10000/center r) ≤ (rise num (value F):ℝ) := by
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
  · apply Briar.Mica.limit (mul_nonneg pos.le p)
    exact_mod_cast (show (n:ℝ)-d ≤ S*(u:ℝ) by linarith only [a,c.1])
  change S*u ≤ ((t+d:ℕ):ℚ)
  rw [Nat.cast_add]
  exact_mod_cast (show (S:ℝ)*u ≤ t+d by linarith only [b,c.2])

set_option exponentiation.threshold 6500 in
theorem enough : S*2^200 ≤ wiggle*2^4096 := by decide +kernel

theorem small_scale (g : 2^4096 ≤ m) : 2^100 ≤ m :=
  (pow_le_pow_right₀ (by decide) (by decide : 100 ≤ 4096)).trans g

set_option exponentiation.threshold 6500 in
theorem step_error {t : ℝ} (e : |t| * m ≤ 2^200) (g : 2^4096 ≤ m) :
    (S:ℝ)*|t| ≤ wiggle := by
  have k : (2:ℝ)^4096 ≤ (m:ℝ) := by exact_mod_cast g
  have f : (S:ℝ)*2^200 ≤ wiggle*(2:ℝ)^4096 := by exact_mod_cast enough
  apply le_of_mul_le_mul_right _ (lt_of_lt_of_le (by positivity) k)
  rw [mul_assoc]
  exact (mul_le_mul_of_nonneg_left e (by positivity)).trans
    (f.trans (mul_le_mul_of_nonneg_left k (by positivity)))

end
end A366724.Lumen
#print axioms A366724.Lumen.place_center
#print axioms A366724.Lumen.in_bin
#print axioms A366724.Lumen.step_error
end

/- LumenTime -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Briar.MW
variable {R : W.Point}
open Briar.Mica

theorem at_first : Has first (Briar.Mica.V A) := by
  have e : Briar.Mica.V A=(((10000*13244930793544129:ℕ):ℚ)/
      (188174522099591088810:ℕ)) := by
    change 10000/Briar.ax=_
    norm_num [Briar.ax]
  rw [e]
  exact exact_bin (by decide)

theorem at_aim (d : Address x m R) (g : 2^4096 ≤ m) :
    Has aim (Briar.Mica.V R) := by
  obtain ⟨r,l⟩ := root
  obtain ⟨a,b⟩ := place_center l
  have k := (Lumen.near 10000 (by norm_num) (by norm_num) l d (small_scale g)).2
  apply in_bin (Briar.Mica.sign R).1 a b
  rw [← mul_sub,abs_mul,abs_of_nonneg (Nat.cast_nonneg S)]
  unfold Briar.Mica.V
  push_cast
  exact step_error k g

theorem large_index {i : ℤ} (d : Address x m R) (g : 2^4096 ≤ m) (e : R=i • A) :
    ¬ |i| ≤ (2:ℤ)^1280 := by
  intro t
  exact far_large t (small_time at_first one) (large_time (at_aim d g) two) e

end
end A366724.Lumen
#print axioms A366724.Lumen.at_first
#print axioms A366724.Lumen.at_aim
#print axioms A366724.Lumen.large_index
end

/- LumenMagnitude -/
section
namespace A366724.Lumen
open Finset 
noncomputable section

variable {x m a : ℤ} {r t w y : ℝ}
open Briar.MW
variable {R : W.Point}
open GroveHawk
variable {i : ℤ} {n : ℕ}

theorem up (P : W.Point) : ht (lift8 P) ≤ 2^63 * ht P^64 := by
  have k : ht (P+P+(P+P)) ≤ 8*(8*ht P^4)^4 :=
    (doubles (P+P)).2.trans (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (hpos _).le (doubles P).2 _) (by decide))
  apply (doubles (P+P+(P+P))).2.trans
  apply (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hpos _).le k 4)
    (by decide : (0:ℤ)≤8)).trans
  exact le_of_eq (by ring)

theorem down (i : ℤ) : 2^(492*i.natAbs^2) ≤ ht (lift8 (i • A)) := by
  have w := strong at_point i.natAbs
  rw [← natCast_zsmul,Int.natCast_natAbs] at w
  rcases le_total 0 i with t|t
  · rwa [abs_of_nonneg t] at w
  rwa [abs_of_nonpos t,neg_zsmul,lift_eq,zsmul_neg,hneg,← lift_eq] at w

theorem exponent (p : 0 < m) (u : ht R ≤ 2^82*m^6) (v : Tier m n) (e : R=i • A) :
    492*i.natAbs^2 ≤ 63+(82+4*(4^n)*6)*64 := by
  have t : m ≤ ((2:ℤ)^4)^(4^n:ℕ) :=
    v.2.1.trans (pow_le_pow_left₀ (by decide) (by decide) _)
  have z := (down i).trans (up _)
  rw [← e] at z
  have b : ht R ≤ 2^(82+4*(4^n)*6) := by
    rw [pow_add,pow_mul,pow_mul]
    exact u.trans (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ p.le t _) (by positivity))
  apply (pow_le_pow_iff_right₀ (by decide : (1:ℤ)<2)).mp
  rw [pow_add,pow_mul (2:ℤ) (82+4*(4^n)*6) 64]
  exact z.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (hpos _).le b 64) (by positivity))

theorem index_bound (p : 0<m) (u : ht R ≤ 2^82*m^6) (v : Tier m n) (e : R=i • A) :
    |i| ≤ (2:ℤ)^(n+10) := by
  have f : 1 ≤ (4:ℕ)^n := Nat.one_le_pow n 4 (by decide)
  have z := exponent p u v e
  have k : i.natAbs^2 ≤ ((2:ℕ)^(n+10))^2 := by
    rw [← pow_mul,Nat.mul_comm, pow_mul,show (2:ℕ)^2=4 by decide,pow_add]
    omega
  have t : i.natAbs ≤ (2:ℕ)^(n+10) :=
    (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp k
  rw [← Int.natCast_natAbs]
  exact_mod_cast t

theorem code (d : Address x m R) (g : 2^4096 ≤ m) (v : Tier m n) (e : R=i • A) :
    GroveHawk.Code i 0 0 n := by
  have p : 0<m := lt_of_lt_of_le (by positivity) g
  refine ⟨index_bound p (smaller d (small_scale g)) v e,?_,?_,fun h ↦ large_index d g e h.1⟩ <;>
    rw [abs_zero] <;> positivity

end
end A366724.Lumen
#print axioms A366724.Lumen.up
#print axioms A366724.Lumen.down
#print axioms A366724.Lumen.index_bound
#print axioms A366724.Lumen.code
end
