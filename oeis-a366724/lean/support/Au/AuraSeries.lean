import AuraAnalysis
import SpireRat
import Mathlib.Analysis.Real.Sqrt
import VinePath

/- AuraLane -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

def lane (d l : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => d^2*lane d l n+l

theorem lane_mono (hd : 1 ≤ d) (l : ℕ) : Monotone (lane d l) := by
  apply monotone_nat_of_le_succ
  intro i
  rw [lane]
  exact le_trans (Nat.le_mul_of_pos_left _ (by positivity)) (Nat.le_add_right _ _)

theorem lane_formula (e : d^2=q*t+1) (p i : ℕ) :
    q*lane d (t*p) i+p=p*(d^i)^2 := by
  induction i with
  | zero => simp [lane]
  | succ i ih =>
    rw [lane,pow_succ d i,mul_pow,e]
    calc
      _ = (q*t+1)*(q*lane d (t*p) i+p) := by ring
      _ = _ := by rw [ih];ring

def track (x m d l i : ℕ) : ℝ := Real.sqrt (stamp (x+lane d l i*m))

def middle (p q m : ℕ) : ℝ := Real.sqrt (24*(p:ℝ)*m/q)

def error (p q x m : ℕ) : ℝ := 24*(Spire.test p q x m:ℝ)/q

theorem track_sq (x m d l i : ℕ) : track x m d l i^2=stamp (x+lane d l i*m) := by
  rw [track,Real.sq_sqrt (by positivity)]

theorem formula (hq : 0 < q) (e : d^2=q*t+1) (p x m i : ℕ) :
    track x m d (t*p) i^2=middle p q m^2*((d:ℝ)^i)^2+error p q x m := by
  have a : (q:ℝ)*lane d (t*p) i+p=p*((d:ℝ)^i)^2 := by exact_mod_cast lane_formula e p i
  have b : (q:ℝ) ≠ 0 := by positivity
  rw [track_sq,middle,Real.sq_sqrt (by positivity)]
  unfold error Spire.test stamp
  push_cast
  field_simp
  linear_combination (m:ℝ)*a

theorem big_sample (h : 3 ≤ v) (f : Cross.path v x m u) (e : K=u (v+1))
    (p₁ : 1 ≤ j) : K^4 ≤ (v+1)*stamp (x+j*m) := by
  have t := subscale (i:=v+1) (j:=j) (a:=1) (b:=v+1) (by nlinarith) (by omega) x m
  rw [one_mul] at t
  rw [e]
  exact (Bend.box h (f _ le_rfl)).1.trans t

def size (v d : ℕ) := (v+1)*(d^2+1)

theorem extent (h : 3 ≤ v) (f : Cross.path v x m u) (e : K=u (v+1))
    (hq : 0 < q) (hd : 2 ≤ d) (hp : 0 < p) (s : d^2=q*t+1)
    (_len : lane d (t*p) (n+1) ≤ v+1) :
    (K:ℝ)^4 ≤ size v d*(middle p q m^2+|error p q x m|) := by
  have o : 0<t := by
    by_contra! k
    rw [show t=0 by omega,mul_zero] at s
    nlinarith
  have m₀ : lane d (t*p) 1=t*p := by simp [lane]
  have t₁ : 1 ≤ lane d (t*p) 1 := by rw [m₀];exact Nat.mul_pos o hp
  have g : (K:ℝ)^4 ≤ ((v:ℝ)+1)*track x m d (t*p) 1^2 := by
    rw [track_sq]
    exact_mod_cast big_sample h f e t₁
  rw [formula hq s,pow_one] at g
  apply g.trans
  unfold size
  push_cast
  rw [mul_assoc]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  linarith only [le_abs_self (error p q x m),sq_nonneg (middle p q m),
    mul_nonneg (sq_nonneg (d:ℝ)) (abs_nonneg (error p q x m))]

end
end A366724.Aura
#print axioms A366724.Aura.lane_mono
#print axioms A366724.Aura.lane_formula
#print axioms A366724.Aura.formula
#print axioms A366724.Aura.extent
end

/- AuraPath -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

theorem sample (h : 3 ≤ v) (f : Cross.path v x m u) (e : K=u (v+1))
    (hd : 1 ≤ d) (len : lane d l (n+1) ≤ v+1) (i : ℕ) (hi : i ≤ n+1) :
    0 ≤ (core (u (lane d l i)):ℝ) ∧
    (core (u (lane d l i)):ℝ)^2 ≤ track x m d l i^2 ∧
    track x m d l i^2 ≤ (core (u (lane d l i)):ℝ)^2+(err v:ℝ)*K := by
  have a := (lane_mono hd l hi).trans len
  have b := Spire.pos (h.trans (Local.as_pos (f _ a)).2.1)
  obtain ⟨l₀,u₀⟩ := Spire.samples f h e a
  rw [track_sq]
  exact ⟨by exact_mod_cast b.le,by exact_mod_cast l₀,by exact_mod_cast u₀⟩

def cutoff (v d n : ℕ) := 8*size v d*toll d n*err v
def budget (v d n : ℕ) := (4*size v d)^(2*n+2)*2*toll d n*24^(n+1)

theorem dichotomy (h : 3 ≤ v) (f : Cross.path v x m u) (e : K=u (v+1))
    (hm : 1 ≤ m) (hd : 2 ≤ d) (hp : 0 < p) (hq : 0 < q)
    (c : Spire.clean d) (s : d^2=q*t+1) (len : lane d (t*p) (n+1) ≤ v+1) :
    K ≤ cutoff v d n ∨ K^(4*n+2) ≤ budget v d n*(Spire.test p q x m).natAbs^(n+1) := by
  have dl : 1 ≤ d := by omega
  have l₀ : 1 ≤ K := by rw [e];have := (Local.as_pos (f _ le_rfl)).2.1;omega
  have l : (1:ℝ) ≤ K := by exact_mod_cast l₀
  have a : (1:ℝ) ≤ size v d := by
    have w : 0 < size v d := by unfold size;positivity
    exact_mod_cast Nat.succ_le_of_lt w
  have b : (1:ℝ) ≤ toll d n := by exact_mod_cast Nat.succ_le_of_lt (toll_pos d n)
  have y₀ : 0 < middle p q m := by unfold middle;positivity
  have g := extent h f e hq hd hp s len
  have w : (K:ℝ) ≤ 8*(size v d:ℝ)*toll d n*err v ∨
      (K:ℝ)^(4*n+2) ≤ (4*(size v d:ℝ))^(2*n+2)*2*toll d n*|error p q x m|^(n+1) := by
    rcases le_total (middle p q m^2) (2*|error p q x m|) with z|z
    · exact .inr (distant l a b g z)
    have q₁ : ∀ i, 0 ≤ track x m d (t*p) i := fun i ↦ Real.sqrt_nonneg _
    have v₁ := compare dl y₀ q₁ (formula hq s p x m)
      (g:=fun i ↦ core (u (lane d (t*p) i))) (c _) z (sample h f e dl len)
    exact near l a y₀ g z v₁
  rcases w with u₁|u₁
  · left;unfold cutoff;exact_mod_cast u₁
  right
  have g₁ : |error p q x m| ≤ 24*(Spire.test p q x m).natAbs := by
    unfold error
    rw [abs_div,abs_of_nonneg (Nat.cast_nonneg (α:=ℝ) q),abs_mul,
      abs_of_pos (by norm_num : (0:ℝ)<24),← Int.cast_abs,← Int.natCast_natAbs]
    exact div_le_self (by positivity) (by exact_mod_cast Nat.succ_le_of_lt hq)
  have f₁ := u₁.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (abs_nonneg _) g₁ (n+1)) (by positivity))
  rw [mul_pow 24,← mul_assoc] at f₁
  unfold budget
  exact_mod_cast f₁

end
end A366724.Aura
#print axioms A366724.Aura.sample
#print axioms A366724.Aura.dichotomy
end

/- AuraControl -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

theorem lane_long (_hd : 2 ≤ d) (hl : 0 < l) (n : ℕ) :
    d^(2*n) ≤ lane d l (n+1) := by
  induction n with
  | zero => simpa [lane] using Nat.succ_le_of_lt hl
  | succ n ih =>
    rw [show 2*(n+1)=2+2*n by omega,pow_add,lane]
    exact (Nat.mul_le_mul_left _ ih).trans (Nat.le_add_right _ _)

theorem lane_two (hd : 2 ≤ d) (hl : 0 < l) (hn : 1 ≤ n) :
    d^2+1 ≤ lane d l (n+1) := by
  refine le_trans ?_ (lane_mono (show 1 ≤ d by omega) l (show 2 ≤ n+1 by omega))
  simp only [lane,mul_zero,zero_add]
  exact Nat.add_le_add (Nat.le_mul_of_pos_right _ hl) hl

theorem pieces (hd : 2 ≤ d) (hn : 1 ≤ n) (h : d^(2*n) ≤ v+1) :
    toll d n ≤ (v+1)^(n+1) := by
  have p : 0 < d := by omega
  have f : d+1 ≤ v+1 := by
    have t := Nat.pow_le_pow_right p (by omega : 2 ≤ 2*n)
    nlinarith
  have a (j : ℕ) (l : j ≤ n) : toll d j ≤ (v+1)^(j+1) := by
    induction j with
    | zero => simpa [toll,add_comm] using f
    | succ j ih =>
      have r := Nat.pow_lt_pow_right (show 1 < d by omega)
        (by omega : 2*j+1 < 2*n)
      rw [toll,pow_succ' (v+1) (j+1)]
      exact Nat.mul_le_mul (by omega) (ih (by omega))
  exact a n le_rfl

theorem lengths (hd : 2 ≤ d) (hl : 0 < l) (hn : 1 ≤ n) (len : lane d l (n+1) ≤ v+1) :
    d^2+1 ≤ v+1 ∧ 2^(2*n) ≤ v+1 ∧ toll d n ≤ (v+1)^(n+1) := by
  have e := (lane_long hd hl n).trans len
  exact ⟨(lane_two hd hl hn).trans len,(Nat.pow_le_pow_left hd _).trans e,pieces hd hn e⟩

theorem small_cost (hd : 2 ≤ d) (hl : 0 < l) (hn : 1 ≤ n) (len : lane d l (n+1) ≤ v+1) :
    cutoff v d n ≤ 864*(v+1)^(n+5) ∧ budget v d n ≤ (768*(v+1)^5)^(n+1) := by
  obtain ⟨a,_,b⟩ := lengths hd hl hn len
  have g : size v d ≤ (v+1)^2 := by unfold size;rw [pow_two (v+1)];exact Nat.mul_le_mul_left _ a
  have m : err v ≤ 108*(v+1)^2 := by unfold err;nlinarith
  constructor
  · unfold cutoff
    calc
      _ ≤ 8*(v+1)^2*(v+1)^(n+1)*(108*(v+1)^2) := by gcongr
      _ = _ := by ring
  unfold budget
  have t : 2 ≤ 2^(n+1) := by simpa using
    (Nat.pow_le_pow_right (by decide : 0 < 2) (by omega : 1 ≤ n+1))
  calc
    _ ≤ (4*(v+1)^2)^(2*n+2)*2^(n+1)*(v+1)^(n+1)*24^(n+1) := by gcongr
    _ = _ := by
      rw [show 2*n+2=2*(n+1) by omega,pow_mul,← mul_pow,← mul_pow,← mul_pow]
      congr 1
      ring

theorem grow (hk : 7 ≤ k) : 10+(k+1)*(k+5)+2 ≤ 2^k := by
  induction k,hk using Nat.le_induction with
  | base => decide
  | succ k l ih =>
    rw [pow_succ 2]
    nlinarith

theorem high (u₀ : 4 ≤ n) (a : 2^(2*n) ≤ v+1) (b : 5^v ≤ K^2) :
    864*(v+1)^(n+5) < K := by
  let L := (v+1).log2
  have d : 2*n ≤ L := (Nat.le_log2 (by omega)).mpr a
  have u : v+1 < 2^(L+1) := Nat.lt_log2_self
  have t : 2^L ≤ v+1 := Nat.log2_self_le (by omega)
  have h : 10+(L+1)*(n+5) < v := by
    have x := grow (by omega : 7 ≤ L)
    have w := Nat.mul_le_mul_left (L+1) (by omega : n+5 ≤ L+5)
    omega
  have q : 2^v ≤ K := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2 ≠ 0)).mp
    rw [← pow_mul,mul_comm v 2,pow_mul]
    exact (Nat.pow_le_pow_left (by decide : 2^2 ≤ 5) v).trans b
  calc
    _ ≤ 2^10*(2^(L+1))^(n+5) := Nat.mul_le_mul (by decide) (Nat.pow_le_pow_left u.le _)
    _ = 2^(10+(L+1)*(n+5)) := by rw [pow_add 2 10,pow_mul]
    _ < 2^v := Nat.pow_lt_pow_right (by decide) h
    _ ≤ K := q

end
end A366724.Aura
#print axioms A366724.Aura.lengths
#print axioms A366724.Aura.small_cost
#print axioms A366724.Aura.high
end

/- AuraShort -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

theorem cut_three (h : Spire.away v x m K) (hp : 0 < p) (hq : 0 < q)
    (hd : 2 ≤ d) (c : Spire.clean d) (s : d^2=q*t+1)
    (hn : 1 ≤ n) (len : lane d (t*p) (n+1) ≤ v+1) :
    K^3 ≤ 82*(v+1)^2*(Spire.test p q x m).natAbs := by
  have tl : 0 < t := by
    by_contra! a
    rw [show t=0 by omega,mul_zero] at s
    nlinarith
  have z := (lane_mono (by omega : 1 ≤ d) (t*p) (by omega : 2 ≤ n+1)).trans len
  have g : (1+d^2)*(t*p) ≤ v+1 := by
    rw [show (1+d^2)*(t*p)=lane d (t*p) 2 by simp [lane]; ring]
    exact z
  have tf : t ≤ v+1 := le_trans (Nat.le_mul_of_pos_right _ hp)
    ((Nat.le_mul_of_pos_left _ (by omega : 0 < 1+d^2)).trans g)
  have u := Spire.shift h p q d t hp hq hd c s g
  have y : (K:ℤ)^12 ≤ (82*(v+1:ℤ)^2*((Spire.test p q x m).natAbs:ℤ))^4 := by
    apply le_trans u
    rw [Int.natCast_natAbs,mul_pow _ |Spire.test p q x m|,
      show |Spire.test p q x m|^4=Spire.test p q x m^4 by
        rw [← abs_pow,abs_of_nonneg (by positivity)],mul_pow (t:ℤ),← mul_assoc]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    calc
      _ ≤ 42467328*(v+1:ℤ)^3*(v+1:ℤ)^4 := by gcongr;omega
      _ ≤ _ := by
        rw [mul_assoc,← pow_add,mul_pow 82,← pow_mul]
        gcongr <;> norm_num
  apply (Nat.pow_le_pow_iff_left (by decide : 4 ≠ 0)).mp
  rw [← pow_mul]
  exact_mod_cast y

theorem low_order (hn : 1 ≤ n) (n₀ : n ≤ 3)
    (p : K ≤ 864*(v+1)^(n+5)) (y : K^3 ≤ 82*(v+1)^2*r) :
    K^(4*n+2) ≤ (4096*(v+1)^6*r)^(n+1) := by
  have t := Nat.mul_le_mul_left 864 (Nat.pow_le_pow_right
    (by omega : 0 < v+1) (by omega : n+5 ≤ 8))
  have w : K ≤ (30*(v+1)^4)^2 := by
    apply le_trans (p.trans t)
    rw [mul_pow,← pow_mul]
    gcongr;decide
  have e : K^(n-1) ≤ (30*(v+1)^4)^(n+1) := by
    refine (Nat.pow_le_pow_left w _).trans ?_
    rw [← pow_mul]
    exact Nat.pow_le_pow_right (by positivity) (by omega)
  rw [show 4*n+2=n-1+3*(n+1) by omega,pow_add,pow_mul]
  refine (Nat.mul_le_mul e (Nat.pow_le_pow_left y _)).trans ?_
  rw [← mul_pow,show 30*(v+1)^4*(82*(v+1)^2*r)=2460*(v+1)^6*r by ring]
  gcongr;decide

end
end A366724.Aura
#print axioms A366724.Aura.cut_three
#print axioms A366724.Aura.low_order
end

/- AuraFinal -/
section
namespace A366724.Aura
open Finset 
noncomputable section

open Bend
variable {d n k j r i l a b p q t m v x K : ℕ} {y w z : ℝ} {u : ℕ → ℕ}

def bans (v x m K : ℕ) :=
  ∀ n p q d t : ℕ, 1 ≤ n → 0 < p → 0 < q → 2 ≤ d →
    Spire.clean d → d^2=q*t+1 → lane d (t*p) (n+1) ≤ v+1 →
    K^(4*n+2) ≤ (4096*(v+1)^6*(Spire.test p q x m).natAbs)^(n+1)

theorem path (_hv : 2 ≤ v) (hm : 1 ≤ m) (f : Cross.path v x m u)
    (e : K=u (v+1)) (b : 1000000 ≤ K) : bans v x m K := by
  intro n p q d t hn hp hq hd c s len
  have tl : 0 < t := by
    by_contra! a
    rw [show t=0 by omega,mul_zero] at s
    nlinarith
  have z : 5^v ≤ K^2 := by rw [e];exact Vine.square hm f (by rwa [← e])
  have lp := Nat.mul_pos tl hp
  obtain ⟨d₀,r,_⟩ := lengths hd lp hn len
  have h : 3 ≤ v := by nlinarith
  obtain ⟨cost,size₁⟩ := small_cost hd lp hn len
  rcases dichotomy h f e hm hd hp hq c s len with u₀|u₀
  · rcases le_or_gt n 3 with w|w
    · exact low_order hn w (u₀.trans cost)
        (cut_three (Spire.escape h f e b z) hp hq hd c s hn len)
    exact ((high w r z).not_ge (u₀.trans cost)).elim
  apply u₀.trans
  rw [mul_pow _ (Spire.test p q x m).natAbs]
  apply Nat.mul_le_mul_right
  apply size₁.trans
  gcongr <;> omega

theorem lane_size (hd : d ≤ a) (hl : l ≤ b) (n : ℕ) :
    lane d l n ≤ lane a b n := by
  induction n with
  | zero => simp [lane]
  | succ n ih => rw [lane,lane];gcongr

def length (p q n : ℕ) := lane (Spire.cap q) (Spire.cost q*p) (n+1)

def universal (v x m K : ℕ) :=
  ∀ p q n : ℕ, 0 < p → 0 < q → 1 ≤ n → length p q n ≤ v+1 →
    K^(4*n+2) ≤ (4096*(v+1)^6*(Spire.test p q x m).natAbs)^(n+1)

theorem ratios (g : bans v x m K) : universal v x m K := by
  intro p q n hp hq hn l
  obtain ⟨d,t,a,b,c,r,s⟩ := Spire.enough hq
  exact g n p q d t hn hp hq a b c
    ((lane_size r (Nat.mul_le_mul_right p s) (n+1)).trans l)

theorem thirds (g : bans v x m K) (hp : 0 < p) (hn : 1 ≤ n)
    (l : lane 2 p (n+1) ≤ v+1) :
    K^(4*n+2) ≤ (4096*(v+1)^6*(Spire.test p 3 x m).natAbs)^(n+1) :=
  g n p 3 2 1 hn hp (by decide) (by decide) (Spire.clean_even (by decide)) (by decide) (by simpa)

theorem eighths (g : bans v x m K) (hp : 0 < p) (hn : 1 ≤ n)
    (l : lane 3 p (n+1) ≤ v+1) :
    K^(4*n+2) ≤ (4096*(v+1)^6*(Spire.test p 8 x m).natAbs)^(n+1) :=
  g n p 8 3 1 hn hp (by decide) (by decide) (Spire.clean_three (by decide)) (by decide) (by simpa)

end
end A366724.Aura
#print axioms A366724.Aura.path
#print axioms A366724.Aura.lane_size
#print axioms A366724.Aura.ratios
#print axioms A366724.Aura.thirds
#print axioms A366724.Aura.eighths
end
