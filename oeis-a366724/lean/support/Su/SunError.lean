import SunMap
namespace A366724.Sun
noncomputable section

def Near (K e : ℝ) (x y : Signal) (w : ℕ) :=
  0 ≤ K ∧ ∀ i ≤ w, K*|x i-y i| ≤ e

variable {K e : ℝ} {n w : ℕ} {x y : Signal}

namespace Near

theorem delay (h : Near K e x y (w+1)) : Near K e (turn x) (turn y) w :=
  ⟨h.1,fun i v ↦ h.2 (i+1) (by omega)⟩

theorem invert (h : Near K e x y (w+1)) : Near K (2*e) (decay x) (decay y) w := by
  refine ⟨h.1,?_⟩
  intro i v
  rw [decay,decay,show x i-x (i+1)-(y i-y (i+1))=(x i-y i)-(x (i+1)-y (i+1)) by ring]
  have t := mul_le_mul_of_nonneg_left (abs_sub (x i-y i) (x (i+1)-y (i+1))) h.1
  linarith only [t,h.2 i (by omega),h.2 (i+1) (by omega)]

theorem twist (h : Near K e x y (w+1)) : Near K (3*e) (left x) (left y) w := by
  refine ⟨h.1,?_⟩
  intro i v
  rw [left,left,show 2*x (i+1)-x i-(2*y (i+1)-y i)=2*(x (i+1)-y (i+1))-(x i-y i) by ring]
  have t := mul_le_mul_of_nonneg_left (abs_sub (2*(x (i+1)-y (i+1))) (x i-y i)) h.1
  rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<2)] at t
  linarith only [t,h.2 i (by omega),h.2 (i+1) (by omega)]

theorem high (h : Near K e x y (10*n)) :
    K*|pick x n-pick y n| ≤ 144^n*e := by
  have p : Near K (144^n*e) (block^[n] x) (block^[n] y) 0 := by
    induction n generalizing e x y with
    | zero => simpa using h
    | succ n ih =>
      rw [Nat.mul_succ] at h
      have q : Near K (144*e) (block x) (block y) (10*n) := by
        have a := h.delay.delay.delay.delay.invert.invert.invert.invert.twist.twist
        rw [show 3*(3*(2*(2*(2*(2*e)))))=144*e by ring] at a
        exact a
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply,pow_succ,mul_assoc]
      exact ih q
  exact p.2 0 le_rfl

theorem regular (h : Near K e x y (10*n)) :
    K*|plain x n-plain y n| ≤ 16^n*e := by
  have p : Near K (16^n*e) (base^[n] x) (base^[n] y) 0 := by
    induction n generalizing e x y with
    | zero => simpa using h
    | succ n ih =>
      rw [Nat.mul_succ] at h
      have q : Near K (16*e) (base x) (base y) (10*n) := by
        have a := h.delay.delay.delay.delay.delay.delay.invert.invert.invert.invert
        rw [show 2*(2*(2*(2*e)))=16*e by ring] at a
        exact a
      rw [Function.iterate_succ_apply,Function.iterate_succ_apply,pow_succ,mul_assoc]
      exact ih q
  exact p.2 0 le_rfl

end Near

theorem delay_many (x : Signal) (n i : ℕ) : (turn^[n] x) i=x (i+n) := by
  induction n generalizing i with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',turn,ih]
    congr 1
    omega

theorem commute_many (x : Signal) (j k : ℕ) :
    decay^[k] (turn^[j] x) = turn^[j] (decay^[k] x) := by
  induction j with
  | zero => rfl
  | succ j ih => rw [Function.iterate_succ_apply',commute,ih,Function.iterate_succ_apply']

theorem regular_eq (x : Signal) (n : ℕ) : base^[n] x=turn^[6*n] (decay^[4*n] x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,base,commute_many,commute_many,
      Nat.mul_succ,Nat.mul_succ,add_comm (4*n),add_comm (6*n),
      Function.iterate_add_apply,Function.iterate_add_apply]

theorem plain_eq (x : Signal) (n : ℕ) : plain x n=(decay^[4*n] x) (6*n) := by
  rw [plain,regular_eq,delay_many,zero_add]

end
end A366724.Sun
#print axioms A366724.Sun.Near.high
#print axioms A366724.Sun.Near.regular
#print axioms A366724.Sun.plain_eq
