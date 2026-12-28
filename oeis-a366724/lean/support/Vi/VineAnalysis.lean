import CrownAnalysis

/- VineBase -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

def pad : ℕ → Word → Word
  | 0,w => w
  | j+1,w => .go (.gap 1 (pad j w))

def ref (n j : ℕ) := move (5*n+j) (rep (5*n+j))
def tap (n j : ℕ) := pad j (mix n)
def width (n j : ℕ) := 10*n+2*j
def cost (n j : ℕ) := 144^n*2^j
def gain (n j : ℕ) := 3125^n*4^j
def loss (n j : ℕ) := 5^n*2^j

theorem pad_eval (x : ℝ) (w : Word) (j : ℕ) :
    (pad j w).atX x=arc x^j*w.atX x ∧
    (pad j w).width=w.width+2*j ∧ (pad j w).cost=w.cost*2^j := by
  induction j with
  | zero => simp [pad]
  | succ j ih =>
    simp only [pad,Word.atX,Word.width,Word.cost,ih.1,ih.2.1,ih.2.2,
      Nat.cast_one,one_mul,pow_succ,arc]
    exact ⟨by ring,by omega,by ring⟩

theorem tap_eval (x : ℝ) (n j : ℕ) :
    (tap n j).atX x=arc x^j*weight x^n := by rw [tap,(pad_eval _ _ _).1,mix_at]

theorem tap_spec (n j : ℕ) :
    (tap n j).width=width n j ∧ (tap n j).cost=cost n j := by
  have e := (pad_eval 0 (mix n) j).2
  rw [(mix_cost n).1,(mix_cost n).2] at e
  exact e

theorem ref_eval (x : ℝ) (n j : ℕ) :
    (ref n j).atX x=arc x^(5*n+j) := by
  rw [ref,(move_eval (f:=fun _ ↦ 0) _ _ _ 0).1,rep_at,arc,mul_pow]

theorem ref_spec (n j : ℕ) :
    (ref n j).width=width n j ∧ (ref n j).cost ≤ cost n j := by
  have u (m : ℕ) : (rep m).cost=2^m ∧ (rep m).width=m := by
    induction m with
    | zero => exact ⟨rfl,rfl⟩
    | succ m ih => simp [rep,Word.cost,Word.width,ih.1,ih.2,pow_succ']
  have v (m : ℕ) (w : Word) : (move m w).cost=w.cost ∧ (move m w).width=w.width+m := by
    induction m with
    | zero => exact ⟨rfl,rfl⟩
    | succ m ih => simp [move,Word.cost,Word.width,ih.1,ih.2,add_assoc]
  rw [ref,(v _ _).1,(v _ _).2,(u _).1,(u _).2,pow_add,pow_mul,cost,width]
  exact ⟨by omega,Nat.mul_le_mul_right _ (Nat.pow_le_pow_left (by decide) _)⟩

end
end A366724.Vine
#print axioms A366724.Vine.pad_eval
#print axioms A366724.Vine.tap_eval
#print axioms A366724.Vine.tap_spec
#print axioms A366724.Vine.ref_eval
#print axioms A366724.Vine.ref_spec
end

/- VineRules -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

def calm (w : Word) := ∀ x : ℝ, 0 ≤ x → x ≤ 1 → 0 ≤ w.atX x ∧ w.atX x ≤ 1

theorem ref_calm (n j : ℕ) : calm (ref n j) := by
  intro x l u
  rw [ref_eval]
  exact ⟨pow_nonneg (arc_nn l u) _,pow_le_one₀ (arc_nn l u) (by unfold arc;nlinarith)⟩

theorem tap_max (n j : ℕ) (l : 0 ≤ x) (u : x ≤ 1) :
    0 ≤ (tap n j).atX x ∧ gain n j*(tap n j).atX x ≤ 1 := by
  have a := arc_nn l u
  have b := nn x
  rw [tap_eval]
  refine ⟨by positivity,?_⟩
  unfold gain
  push_cast
  have e : 4*arc x ≤ 1 := by unfold arc;nlinarith [sq_nonneg (2*x-1)]
  have r : (4*arc x)^j ≤ 1 := pow_le_one₀ (mul_nonneg (by norm_num) a) e
  have s : (3125*weight x)^n ≤ 1 := pow_le_one₀ (mul_nonneg (by norm_num) b) (maximum l u)
  calc
    _ = (4*arc x)^j*(3125*weight x)^n := by rw [mul_pow,mul_pow];ring
    _ ≤ 1 := mul_le_one₀ r (by positivity) s

theorem gain_pos (n j : ℕ) : (1:ℝ) ≤ gain n j := by
  exact_mod_cast (show 1 ≤ gain n j by change 0 < gain n j;unfold gain;positivity)

theorem loss_pos (n j : ℕ) : (1:ℝ) ≤ loss n j := by
  exact_mod_cast (show 1 ≤ loss n j by change 0 < loss n j;unfold loss;positivity)

theorem tap_calm (n j : ℕ) : calm (tap n j) := by
  intro x l u
  obtain ⟨a,b⟩ := tap_max n j l u
  exact ⟨a,le_trans (le_mul_of_one_le_left a (gain_pos n j)) b⟩

theorem tap_pair (n j : ℕ) (l : 0 ≤ x) (u : x ≤ 1) :
    (ref n j).atX (x^2) ≤ loss n j*((tap n j).atX x + (tap n j).atX (x^2)) := by
  have a := arc_nn l u
  have b := arc_nn (sq_nonneg x) (show x^2 ≤ 1 by nlinarith)
  have r : arc (x^2) ≤ 2*arc x := by
    rw [show arc (x^2)=arc x*(x*(1+x)) by unfold arc;ring,mul_comm (arc x)]
    exact mul_le_mul_of_nonneg_right (by nlinarith) a
  have y := pow_le_pow_left₀ b r j
  rw [mul_pow] at y
  have z := le_mul_of_one_le_left (pow_nonneg b j)
    (one_le_pow₀ (show (1:ℝ) ≤ 2 by norm_num) (n:=j))
  have m := paired n l u
  rw [ref_eval,tap_eval,tap_eval,pow_add,pow_mul]
  unfold loss
  push_cast
  unfold middle at m
  linarith only [mul_le_mul_of_nonneg_right m (pow_nonneg b j),
    mul_le_mul_of_nonneg_left y (mul_nonneg (show 0 ≤ (5:ℝ)^n by positivity) (pow_nonneg (nn x) n)),
    mul_le_mul_of_nonneg_left z (mul_nonneg (show 0 ≤ (5:ℝ)^n by positivity) (pow_nonneg (nn (x^2)) n))]

end
end A366724.Vine
#print axioms A366724.Vine.ref_calm
#print axioms A366724.Vine.tap_max
#print axioms A366724.Vine.gain_pos
#print axioms A366724.Vine.loss_pos
#print axioms A366724.Vine.tap_calm
#print axioms A366724.Vine.tap_pair
end

/- VineKernel -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem phase (h₀ : 0 ≤ h) (a : 0 ≤ t) : 0 ≤ Real.exp (-(h*t)) ∧ Real.exp (-(h*t)) ≤ 1 :=
  ⟨(Real.exp_pos _).le,Real.exp_le_one_iff.mpr (by nlinarith)⟩

theorem nonneg (q : calm w) (a : 0 < s) (p : 0 ≤ h) :
    0 ≤ mass w s h := by
  apply nonneg_of_mul_nonneg_left _ sc_pos
  rw [← (value w a p).2]
  refine integral_nonneg_of_ae (Filter.Eventually.mono (ae_restrict_mem measurableSet_Ioi) ?_)
  intro t ht
  have t0 : 0 < t := ht
  obtain ⟨l,b⟩ := phase p t0.le
  exact mul_nonneg (by positivity) (q _ l b).1

theorem slow (q : calm w) (a : 0 < s) (p : 0 ≤ h) :
    mass w (2*s) h ≤ mass w s h := by
  obtain ⟨m,r⟩ := value w a p
  obtain ⟨b,u⟩ := value w (show 0 < 2*s by positivity) p
  apply le_of_mul_le_mul_right _ sc_pos
  rw [← r,← u]
  apply integral_mono_ae b m
  refine (ae_restrict_mem measurableSet_Ioi).mono ?_
  intro t ht
  have t0 : 0 < t := ht
  obtain ⟨l,v⟩ := phase p t0.le
  unfold kernel
  exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (Real.exp_le_exp.mpr (by nlinarith)) (by positivity)) (q _ l v).1

theorem bound (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    gain n j*mass (tap n j) s h ≤ mass .start s h := by
  obtain ⟨m,r⟩ := value (tap n j) a p
  obtain ⟨b,u⟩ := value .start a p
  apply le_of_mul_le_mul_right _ sc_pos
  rw [mul_assoc,← r,← u,← integral_const_mul]
  apply integral_mono_ae (m.const_mul (gain n j:ℝ)) b
  refine (ae_restrict_mem measurableSet_Ioi).mono ?_
  intro t ht
  have t0 : 0 < t := ht
  obtain ⟨l,v⟩ := phase p t0.le
  unfold kernel
  dsimp only
  rw [Word.atX,mul_left_comm]
  exact mul_le_mul_of_nonneg_left (tap_max n j l v).2 (by positivity)

theorem both_at (n j : ℕ) (p : 0 ≤ h) (a : 0 ≤ t) (s : ℝ) :
    kernel (ref n j) (2*s) (2*h) t ≤
    loss n j*(kernel (tap n j) (2*s) h t+kernel (tap n j) (2*s) (2*h) t) := by
  have y : Real.exp (-(2*h*t))=Real.exp (-(h*t))^2 := by
    rw [sq,← Real.exp_add];congr 1;ring
  obtain ⟨l,v⟩ := phase p a
  unfold kernel
  rw [y,← mul_add,mul_left_comm]
  exact mul_le_mul_of_nonneg_left (tap_pair n j l v) (by positivity)

end
end A366724.Vine
#print axioms A366724.Vine.phase
#print axioms A366724.Vine.nonneg
#print axioms A366724.Vine.slow
#print axioms A366724.Vine.bound
#print axioms A366724.Vine.both_at
end

/- VineTransfer -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem united (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    mass (ref n j) (2*s) (2*h) ≤
      loss n j*(mass (tap n j) (2*s) h + mass (tap n j) (2*s) (2*h)) := by
  have a' : 0 < 2*s := by positivity
  have p' : 0 ≤ 2*h := by positivity
  obtain ⟨m,r⟩ := value (ref n j) a' p'
  obtain ⟨b,u⟩ := value (tap n j) a' p
  obtain ⟨c,v⟩ := value (tap n j) a' p'
  have z := integral_mono_ae m ((b.add c).const_mul (loss n j:ℝ))
    ((ae_restrict_mem measurableSet_Ioi).mono fun t v ↦ both_at n j p (le_of_lt v) s)
  rw [integral_const_mul] at z
  simp only [Pi.add_apply] at z
  rw [integral_add b c,r,u,v,← add_mul,← mul_assoc] at z
  exact le_of_mul_le_mul_right z sc_pos

theorem floor (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    mass (ref n j) s h ≤ 3*loss n j*mass (tap n j) s h := by
  have J : 1/2 ≤ rho 2 := by
    unfold rho
    simpa using Real.rpow_le_rpow_of_exponent_ge (by norm_num : (0:ℝ) < 1/2)
      (by norm_num : (1:ℝ)/2 ≤ 1) (by norm_num : (3:ℝ)/4 ≤ 1)
  have k := united n j a p
  rw [two _ a p,two (tap n j) a p] at k
  apply le_of_mul_le_mul_left _ (by linarith : 0 < rho 2)
  have l := slow (tap_calm n j) a p
  have i := mul_le_mul_of_nonneg_right J (nonneg (tap_calm n j) a p)
  linarith only [k,mul_le_mul_of_nonneg_left l (show 0 ≤ (loss n j:ℝ) by positivity),
    mul_le_mul_of_nonneg_left i (show 0 ≤ (loss n j:ℝ) by positivity)]

theorem upper (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    gain n j*(tap n j).applyAt (jump s h) 0 ≤ jump s h 0 := by
  have q := cmp
    (u:=fun y ↦ gain n j*probe (tap n j) h y) (v:=probe .start h)
    (a:=fun y ↦ gain n j*(mass (tap n j) y h/4)) (b:=fun y ↦ mass .start y h/4)
    (fun y t ↦ (probe_deriv (tap n j) t p).const_mul _)
    (fun y t ↦ probe_deriv _ t p)
    (fun y t ↦ by rw [← mul_div_assoc];exact div_le_div_of_nonneg_right (bound n j t p) (by norm_num))
    a p
  change _ ≤ Word.applyAt (jump s h) .start 0
  rw [jump_eq,jump_eq,mul_sub]
  exact q

theorem lower (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) :
    (ref n j).applyAt (jump s h) 0 ≤ 3*loss n j*(tap n j).applyAt (jump s h) 0 := by
  have q := cmp
    (u:=probe (ref n j) h) (v:=fun y ↦ 3*loss n j*probe (tap n j) h y)
    (a:=fun y ↦ mass (ref n j) y h/4) (b:=fun y ↦ 3*loss n j*(mass (tap n j) y h/4))
    (fun y t ↦ probe_deriv _ t p)
    (fun y t ↦ (probe_deriv (tap n j) t p).const_mul _)
    (fun y t ↦ by rw [← mul_div_assoc];exact div_le_div_of_nonneg_right (floor n j t p) (by norm_num))
    a p
  rw [jump_eq,jump_eq,mul_sub]
  exact q

end
end A366724.Vine
#print axioms A366724.Vine.united
#print axioms A366724.Vine.floor
#print axioms A366724.Vine.upper
#print axioms A366724.Vine.lower
end

/- VineReverse -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}


def inverse (s : ℝ) := (1/s)^(1/4:ℝ)
def factor : ℝ := Real.Gamma (1/4)

def sample (w : Word) (s h t : ℝ) :=
  (t^(1/4-1:ℝ)*Real.exp (-(s*t)))*w.atX (Real.exp (-(h*t)))

def col (w : Word) (s h : ℝ) :=
  w.applyAt (fun i ↦ inverse (Crown.layer s h i)) 0

theorem factor_pos : 0 < factor := Real.Gamma_pos_of_pos (by norm_num)

theorem int_inv (a : 0 < s) :
    IntegrableOn (sample .start s h) (Ioi 0) := by
  have k := integrableOn_rpow_mul_exp_neg_mul_rpow (s:=(1/4-1:ℝ)) (p:=(1:ℝ))
    (by norm_num) (by norm_num) a
  change IntegrableOn (fun t ↦ sample .start s h t) (Ioi 0)
  simpa only [sample,Word.atX,mul_one,Real.rpow_one,neg_mul] using k

theorem inv_eq (a : 0 < s) :
    (∫ t : ℝ in Ioi 0, sample .start s h t)=inverse s*factor := by
  simp only [sample,Word.atX,mul_one,inverse,factor]
  exact Real.integral_rpow_mul_exp_neg_mul_Ioi (by norm_num) a

theorem after (w : Word) (s h t : ℝ) :
    sample w.go s h t=sample w (s+h) h t := by
  unfold sample
  rw [Word.atX,add_mul,neg_add,Real.exp_add]
  ring

theorem apart (w : Word) (b : ℕ) (s h t : ℝ) :
    sample (.gap b w) s h t=sample w s h t-b*sample w (s+h) h t := by
  unfold sample
  rw [Word.atX,add_mul,neg_add,Real.exp_add]
  ring



theorem integrate_inv (w : Word) (a : 0 < s) (p : 0 ≤ h) (i : ℕ) :
    IntegrableOn (sample w (Crown.layer s h i) h) (Ioi 0) ∧
    (∫ t : ℝ in Ioi 0, sample w (Crown.layer s h i) h t) =
      w.applyAt (fun j ↦ inverse (Crown.layer s h j)) i * factor := by
  induction w generalizing i with
  | start =>
    have b : 0 < Crown.layer s h i := by unfold Crown.layer;positivity
    exact ⟨int_inv b,inv_eq b⟩
  | go w ih =>
    have g : sample w.go (Crown.layer s h i) h=sample w (Crown.layer s h (i+1)) h := by
      funext t;rw [after,layer_next]
    rw [g,Word.applyAt]
    exact ih _
  | gap b w ih =>
    have g : sample (.gap b w) (Crown.layer s h i) h=
        (fun t ↦ sample w (Crown.layer s h i) h t-b*sample w (Crown.layer s h (i+1)) h t) := by
      funext t;rw [apart,layer_next]
    obtain ⟨m,x⟩ := ih i
    obtain ⟨n,y⟩ := ih (i+1)
    rw [g,Word.applyAt]
    refine ⟨m.sub (n.const_mul b),?_⟩
    rw [integral_sub m (n.const_mul b),integral_const_mul,x,y]
    ring

theorem sum_inv (w : Word) (a : 0 < s) (p : 0 ≤ h) :
    IntegrableOn (sample w s h) (Ioi 0) ∧
    (∫ t : ℝ in Ioi 0, sample w s h t)=col w s h*factor := by
  have g := integrate_inv w a p 0
  rw [show Crown.layer s h 0=s by simp [Crown.layer]] at g
  exact g

end
end A366724.Vine
#print axioms A366724.Vine.factor_pos
#print axioms A366724.Vine.int_inv
#print axioms A366724.Vine.inv_eq
#print axioms A366724.Vine.after
#print axioms A366724.Vine.apart
#print axioms A366724.Vine.integrate_inv
#print axioms A366724.Vine.sum_inv
end

/- VineDecay -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem inv_quarter (s : ℝ) (a : 0 < s) : inverse s=1/quarter s := by
  unfold inverse quarter
  simp [one_div,Real.inv_rpow a.le]

theorem range_inv (q : calm w) (a : 0 < s) (p : 0 ≤ h) :
    0 ≤ col w s h ∧ col w s h ≤ inverse s := by
  obtain ⟨m,u⟩ := sum_inv w a p
  constructor
  · apply nonneg_of_mul_nonneg_left _ factor_pos
    rw [← u]
    refine integral_nonneg_of_ae ((ae_restrict_mem measurableSet_Ioi).mono ?_)
    intro t ht
    have t0 : 0 < t := ht
    obtain ⟨l,v⟩ := phase p t0.le
    unfold sample
    exact mul_nonneg (by positivity) (q _ l v).1
  apply le_of_mul_le_mul_right _ factor_pos
  rw [← u,← inv_eq (h:=h) a]
  apply integral_mono_ae m (int_inv a)
  refine (ae_restrict_mem measurableSet_Ioi).mono ?_
  intro t ht
  have t0 : 0 < t := ht
  obtain ⟨l,v⟩ := phase p t0.le
  unfold sample
  rw [Word.atX]
  exact mul_le_mul_of_nonneg_left (q _ l v).2 (by positivity)

def bump (s h : ℝ) (i : ℕ) := inverse (Crown.layer s h (i+1))-inverse (Crown.layer s h i)
def adjusted (s h : ℝ) (i : ℕ) := jump s h i + (29/8)*bump s h i

theorem adjusted_eq (w : Word) (s h : ℝ) (i : ℕ) :
    w.applyAt (adjusted s h) i=w.applyAt (jump s h) i+
      29/8*(w.applyAt (fun j ↦ inverse (Crown.layer (s+h) h j)) i-
        w.applyAt (fun j ↦ inverse (Crown.layer s h j)) i) := by
  induction w generalizing i with
  | start =>
    rw [Word.applyAt,Word.applyAt,Word.applyAt,Word.applyAt,adjusted,bump,← layer_next]
    rw [show Crown.layer s h i+h=Crown.layer (s+h) h i by unfold Crown.layer;ring]
  | go w ih => exact ih _
  | gap b w ih =>
    rw [Word.applyAt,Word.applyAt,Word.applyAt,Word.applyAt,ih,ih]
    ring

theorem delta (q : calm w) (a : 0 < s) (p : 0 ≤ h) :
    |w.applyAt (adjusted s h) 0-w.applyAt (jump s h) 0| ≤ 4*inverse s := by
  have t : inverse (s+h) ≤ inverse s := by
    unfold inverse
    exact Real.rpow_le_rpow (by positivity) (one_div_le_one_div_of_le a (by linarith)) (by norm_num)
  obtain ⟨e,n⟩ := range_inv q a p
  obtain ⟨i,u⟩ := range_inv q (show 0 < s+h by positivity) p
  rw [adjusted_eq]
  change |_+29/8*(col w (s+h) h-col w s h)-_| ≤ 4*inverse s
  rw [abs_le]
  constructor <;> linarith

end
end A366724.Vine
#print axioms A366724.Vine.inv_quarter
#print axioms A366724.Vine.range_inv
#print axioms A366724.Vine.adjusted_eq
#print axioms A366724.Vine.delta
end

/- VineAllowance -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem round_cost (q : calm w) (a : 0 < s) (p : 0 ≤ h) (l : 0 < K)
    (e : 0 ≤ B) (b : K*inverse s ≤ 2*c)
    (A : 192*(loss n j:ℝ)*c ≤ K)
    (D : 24*(loss n j:ℝ)*cost n j*B ≤ K^2)
    (u : w.cost ≤ cost n j) (v : w.width=width n j)
    (g : ∀ i ≤ width n j, K^2*|f i-adjusted s h i| ≤ B) :
    12*(loss n j:ℝ)*|w.applyAt f 0-w.applyAt (jump s h) 0| ≤ 1 := by
  have ca := Word.bound w (sq_nonneg K) (i:=0) (n:=width n j) (by omega) g
  have cv := ca.trans (mul_le_mul_of_nonneg_right
    (show (w.cost:ℝ) ≤ cost n j by exact_mod_cast u) e)
  have y : 24*(loss n j:ℝ)*|w.applyAt f 0-w.applyAt (adjusted s h) 0| ≤ 1 := by
    apply le_of_mul_le_mul_left _ (show 0 < K^2 by positivity)
    linarith only [D,mul_le_mul_of_nonneg_left cv (show 0 ≤ (loss n j:ℝ) by positivity)]
  have z : 24*(loss n j:ℝ)*|w.applyAt (adjusted s h) 0-w.applyAt (jump s h) 0| ≤ 1 := by
    apply le_of_mul_le_mul_left _ l
    have m := mul_le_mul_of_nonneg_left (delta q a p) l.le
    linarith only [A,mul_le_mul_of_nonneg_left m (show 0 ≤ (loss n j:ℝ) by positivity),
      mul_le_mul_of_nonneg_left b (show 0 ≤ (loss n j:ℝ) by positivity)]
  have o := abs_sub_le (w.applyAt f 0) (w.applyAt (adjusted s h) 0) (w.applyAt (jump s h) 0)
  linarith only [y,z,mul_le_mul_of_nonneg_left o (show 0 ≤ (loss n j:ℝ) by positivity)]

theorem half {a b c : ℝ} (h : 1 ≤ a) (y : 1 ≤ c) (e : 12*c*|a-b| ≤ 1) :
    1/2 ≤ b := by
  linarith only [h,e,le_abs_self (a-b),mul_le_mul_of_nonneg_right y (abs_nonneg (a-b))]

theorem force (n j : ℕ) (a : 0 < s) (p : 0 ≤ h) (l : 0 < K)
    (e : 0 ≤ B) (b : K*inverse s ≤ 2*c) (A : 192*(loss n j:ℝ)*c ≤ K)
    (D : 24*(loss n j:ℝ)*cost n j*B ≤ K^2)
    (g : ∀ i ≤ width n j, K^2*|f i-adjusted s h i| ≤ B)
    (ints : ∀ i, ∃ z : ℤ, f i=z) (lb : 1 ≤ (ref n j).applyAt f 0)
    (room : 2*jump s h 0 ≤ K) : (gain n j:ℝ) ≤ K := by
  have e₁ := round_cost (tap_calm n j) a p l e b A D
    (le_of_eq (tap_spec n j).2) (tap_spec n j).1 g
  have e₂ := round_cost (ref_calm n j) a p l e b A D (ref_spec n j).2 (ref_spec n j).1 g
  have d := half lb (loss_pos n j) e₂
  have r : 0 < (tap n j).applyAt f 0 := by
    have z := neg_le_abs ((tap n j).applyAt f 0-(tap n j).applyAt (jump s h) 0)
    apply pos_of_mul_pos_right _ (Nat.cast_nonneg (α:=ℝ) (loss n j))
    linarith only [d,lower n j a p,e₁,mul_le_mul_of_nonneg_left z
      (show 0 ≤ (loss n j:ℝ) by positivity)]
  obtain ⟨i,y⟩ := Word.integer (tap n j) ints 0
  have im : 1 ≤ (tap n j).applyAt f 0 := by rw [y] at r ⊢;exact_mod_cast (show 1 ≤ i by exact_mod_cast r)
  have t := half im (loss_pos n j) e₁
  linarith only [upper n j a p,room,mul_le_mul_of_nonneg_left t (Nat.cast_nonneg (α:=ℝ) (gain n j))]

end
end A366724.Vine
#print axioms A366724.Vine.round_cost
#print axioms A366724.Vine.half
#print axioms A366724.Vine.force
end

/- VineNum -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}

theorem growth {a b t s : ℕ} (p : a*3^m*t^2 ≤ b*s^2) (q : 2^m*t ≤ s)
    (h : 2 ≤ n) : a*(n+1)^m*t^n ≤ b*s^n := by
  induction n,h using Nat.le_induction with
  | base => exact p
  | succ n l ih =>
    have r := Nat.pow_le_pow_left (show n+1+1 ≤ 2*(n+1) by omega) m
    rw [mul_pow] at r
    calc
      _ ≤ a*(2^m*(n+1)^m)*t^(n+1) := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ r)
      _ = a*(n+1)^m*t^n*(2^m*t) := by rw [pow_succ];ring
      _ ≤ b*s^n*s := Nat.mul_le_mul ih q
      _ = _ := by rw [pow_succ];ring

theorem limit_one (h : 2 ≤ n) :
    192*loss n j*(n+1) ≤ 2^(width n j) := by
  have a := growth (a:=192) (b:=1) (m:=1) (s:=1024) (t:=5)
    (by decide) (by decide) h
  have b := Nat.mul_le_mul a (Nat.pow_le_pow_left (by decide : 2 ≤ 4) j)
  rw [width,pow_add,pow_mul,pow_mul (2:ℕ) 2 j,loss]
  norm_num at b ⊢
  linarith only [b]

theorem limit_two (h : 2 ≤ n) (p : v+1 ≤ 11*(n+1)) :
    24*loss n j*cost n j*(4*(v+1)^2*(n+1)^2) ≤ (2^(width n j))^2 := by
  have a := growth (a:=11616) (b:=1) (m:=4) (s:=1024^2) (t:=720)
    (by decide +kernel) (by decide) h
  have b := Nat.mul_le_mul a (Nat.pow_le_pow_left (by decide : 4 ≤ 4^2) j)
  calc
    _ ≤ 24*loss n j*cost n j*(4*(11*(n+1))^2*(n+1)^2) := by gcongr
    _ = 11616*(n+1)^4*720^n*4^j := by
      rw [loss,cost,show (720:ℕ)=5*144 by decide,mul_pow (5:ℕ) 144,
        show (4:ℕ)^j=2^j*2^j by rw [← mul_pow];rfl]
      ring
    _ ≤ 1*(1024^2)^n*(4^2)^j := b
    _ = _ := by
      rw [one_mul,width,pow_add,pow_mul (2:ℕ) 10 n,pow_mul (2:ℕ) 2 j,
        mul_pow,← pow_mul (1024:ℕ) 2 n,mul_comm 2 n,← pow_mul (4:ℕ) 2 j,mul_comm 2 j,
        pow_mul (1024:ℕ) n 2,pow_mul (4:ℕ) j 2];rfl

end
end A366724.Vine
#print axioms A366724.Vine.growth
#print axioms A366724.Vine.limit_one
#print axioms A366724.Vine.limit_two
end

/- VineFee -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open Crown
variable {n v x m K j B : ℕ} {u : ℕ → ℕ}

theorem limit_three (h : 2 ≤ n) (p : v+1 ≤ 11*(n+1)) :
    3*(36*(n+1)^2*(v+1)^2*2^(5*n+j))^3 ≤ 5*(2^(width n j))^5 := by
  have a := growth (a:=3*4356^3) (b:=5) (m:=12) (s:=1024^5) (t:=32^3)
    (by decide +kernel) (by decide +kernel) h
  have b := Nat.mul_le_mul a (Nat.pow_le_pow_left (by decide : 2^3 ≤ 4^5) j)
  calc
    _ ≤ 3*(36*(n+1)^2*(11*(n+1))^2*2^(5*n+j))^3 := by gcongr
    _ = 3*4356^3*(n+1)^12*(32^3)^n*(2^3)^j := by
      rw [pow_add (2:ℕ),pow_mul (2:ℕ) 5 n,← pow_mul (32:ℕ) 3 n,← pow_mul (2:ℕ) 3 j,
        mul_comm 3 n,mul_comm 3 j,pow_mul (32:ℕ) n 3,pow_mul (2:ℕ) j 3]
      norm_num
      ring
    _ ≤ 5*(1024^5)^n*(4^5)^j := b
    _ = _ := by
      rw [width,pow_add (2:ℕ),pow_mul (2:ℕ) 10 n,pow_mul (2:ℕ) 2 j,
        ← pow_mul (1024:ℕ) 5 n,← pow_mul (4:ℕ) 5 j,mul_comm 5 n,mul_comm 5 j,
        pow_mul (1024:ℕ) n 5,pow_mul (4:ℕ) j 5,mul_pow]
      norm_num
      ring

theorem segment (h : 2 ≤ n) (w : j ≤ 4) (a : width n j+1 ≤ v)
    (b : v ≤ width n j+2) :
    14 ≤ v ∧ v+1 ≤ 11*(n+1) ∧ v+1 ≤ (n+1)^4 := by
  unfold width at a b
  have s : 11 ≤ (n+1)^3 := by
    exact (by decide : 11 ≤ 3^3).trans (Nat.pow_le_pow_left (by omega) 3)
  rw [pow_succ (n+1) 3]
  exact ⟨by omega,by omega,le_trans (by omega : v+1 ≤ 11*(n+1)) (Nat.mul_le_mul_right _ s)⟩

end
end A366724.Vine
#print axioms A366724.Vine.limit_three
#print axioms A366724.Vine.segment
end

/- VineError -/
section
namespace A366724.Vine
open Finset 
noncomputable section

open MeasureTheory Set Crown
variable {x y s h t c K B : ℝ} {i j m n k : ℕ} {w r : Word} {f g : ℕ → ℝ}

theorem approx (l : 100 ≤ y) (u : 0 ≤ x) (a : x*x=y^2+29/4)
    (p : 0 ≤ K) (b : K ≤ 2*B*y) :
    0 ≤ y+29/8*(1/y)-x ∧ K^2*(y+29/8*(1/y)-x) ≤ B^2 := by
  have q : 0 < y := by linarith
  let z := y+29/8*(1/y)
  have w : y ≤ z := le_add_of_nonneg_right (by positivity)
  have e : y^2*(z-x)*(z+x)=(29/8)^2 := by
    unfold z
    field_simp
    nlinarith only [congrArg (fun t : ℝ ↦ y^2*t) a]
  have v : 100 ≤ z+x := by linarith
  have m : 0 ≤ y^2*(z-x) := by
    apply nonneg_of_mul_nonneg_left _ (show 0 < z+x by linarith)
    rw [e]
    positivity
  have t := nonneg_of_mul_nonneg_right m (show 0 < y^2 by positivity)
  have g : y^2*(z-x) ≤ 1/4 := by linarith only [e,mul_le_mul_of_nonneg_left v m]
  refine ⟨t,?_⟩
  change K^2*(z-x) ≤ B^2
  linarith only [mul_le_mul_of_nonneg_right (pow_le_pow_left₀ p b 2) t,
    mul_le_mul_of_nonneg_left g (sq_nonneg B)]

theorem inv_drift (p : 0 < y) (a : K ≤ 2*B*y) : K*(1/y) ≤ 2*B := by
  rw [← mul_div_assoc,mul_one]
  exact (div_le_iff₀ p).mpr a

def qual (s h : ℝ) (i : ℕ) := quarter (Crown.layer s h i)+29/8*inverse (Crown.layer s h i)

theorem as_gap (s h : ℝ) (i : ℕ) :
    adjusted s h i=qual s h (i+1)-qual s h i := by
  unfold adjusted qual jump bump
  ring

end
end A366724.Vine
#print axioms A366724.Vine.approx
#print axioms A366724.Vine.inv_drift
#print axioms A366724.Vine.as_gap
end
