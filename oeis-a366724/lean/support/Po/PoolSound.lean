import PoolStep
import RootGap
namespace A366724.Pool
open Local Bins

def pool (lo n : ℕ) := pack (fun k ↦
  if lo ≤ k then Local.phase k k <<< (start k-k) else 0) n

def slab (lo n bits p first count : ℕ) :=
  allPos (fun i ↦ branch (pool lo n) bits lo p (first+i-1)) count

variable {v x k lo n bits p a b c m : ℕ} {u : ℕ → ℕ}

def Clear (lo n bits p a b : ℕ) : Prop :=
  ∀ d : ℕ, a ≤ d → d < b → branch (pool lo n) bits lo p d=true

theorem cleared (e : slab lo n bits p a (b-a) = true) : Clear lo n bits p a b := by
  intro d hd db
  rw [slab,allPos_iff] at e
  have t := e (d-a+1) (by omega) (by omega)
  rwa [show a+(d-a+1)-1=d by omega] at t

theorem chain (x : Clear lo n bits p a b) (y : Clear lo n bits p b c) :
    Clear lo n bits p a c := by
  intro d le lt
  rcases lt_or_ge d b with l|l
  · exact x _ le l
  exact y _ l lt

theorem pool_hit (low : lo ≤ v) (lim : k < n) (h : Cross.located v x k) :
    v ≤ x ∧ (pool lo n).testBit (x-v) = true := by
  have av := (Local.as_pos h).2.1
  obtain ⟨o,hk,eq,s⟩ := h
  have sl : Local.slot k o v := by
    unfold Local.slot
    simp only [Local.span_agree]
    exact s
  rw [Local.start_agree hk] at eq
  have hx : x=start k+o := by omega
  have a := start_ge k hk
  refine ⟨by omega, (pack_iff _ _ _).mpr ⟨k,lim,?_⟩⟩
  rw [if_pos (low.trans av),shift_iff]
  exact ⟨o+(k-v),by omega,(Local.phase_iff _ _ _).mpr (lift_slot sl)⟩

theorem pooled (hit : Cross.path v x m u) (low : lo ≤ v) (top : u (v+1) < n)
    (cut : start n ≤ 2^bits) (step : Bins.lower lo ≤ m)
    (pp : p ≤ bits) (left : a ≤ m/2^p) (right : m/2^p < b)
    (h : Clear lo n bits p a b) : False := by
  have t := pool_hit low top (hit (v+1) le_rfl)
  have y := (Local.as_pos (hit (v+1) le_rfl)).2.2.2
  have g : start (u (v+1)+1) ≤ 2^bits := (start_mono top).trans cut
  have l0 := pool_hit low ((Cross.path_mono hit (Nat.zero_le (v+1)) le_rfl).trans_lt top)
    (hit 0 (by omega))
  rw [zero_mul,add_zero] at l0
  have c := Nat.mul_le_mul_right m (show lo+1 ≤ v+1 by omega)
  have d := branch_sound (a:=pool lo n) (x:=x-v) pp step
    (by omega : x-v+(lo+1)*m < 2^bits) (by
      intro i hi
      have e := (Cross.path_mono hit (show i ≤ v+1 by omega) le_rfl).trans_lt top
      have k := pool_hit low e (hit i (by omega))
      rw [show x-v+i*m=x+i*m-v by omega]
      exact k.2)
  rw [h _ left right] at d
  contradiction

theorem minimum (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u)
    (early : u (v+1) ≤ 16*v) : 37 ≤ v ∧ 2381 ≤ m := by
  have hi := (Merged.after_70 hv hm p).2
  have alt := (Rigid.dichotomy hv hm p).resolve_right early.not_gt
  have w := all_steps hv hm p
  have c := Nat.pow_le_pow_left (show 63 ≤ u (v+1)-7 by omega) 2
  have d := Nat.pow_le_pow_left (show 69 ≤ u (v+1)-1 by omega) 2
  constructor
  · by_contra! b
    have z := Nat.pow_le_pow_left (show v ≤ 36 by omega) 2
    norm_num at c z
    omega
  norm_num at d
  omega

end A366724.Pool
#print axioms A366724.Pool.minimum
#print axioms A366724.Pool.pooled
