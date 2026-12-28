import Reduce3
import BorderBand
namespace A366724.Rigid
open Quartic Local
variable {K k v x m : ℕ} {u : ℕ → ℕ}

def distance (K v : ℕ) : ℤ := 4*((K:ℤ)-v)*((K:ℤ)-v-1)*(K+1+2*v:ℤ)+72

theorem ends (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) (r : K=u (v+1)) :
    distance K v ≤ 24*(m:ℤ) ∧
    24*((v:ℤ)+1)*m ≤ P K+W v K-P v := by
  subst K
  have mixed := Cross.mixed hv hm p
  obtain ⟨_,vk,a,b⟩ := as_pos (p 0 (by omega))
  rw [zero_mul,add_zero] at a b
  have z := (as_pos (p _ le_rfl)).2.2.1
  have f : line v x m := fun i h ↦ (as_pos (p i h)).1
  let k := u (v+1)-1
  have c : u (v+1)=k+1 := by unfold k;omega
  have left : x < start (k+1) := b.trans_le (start_mono (by omega))
  have bc : start (k+1) ≤ x+(v+1)*m := by rw [← c];exact z
  have t := (RowTest.crossing_gap hv hm (show v ≤ k by omega) f left bc).2
  have l := RowTest.formula (k:=k) (j:=k+1-v) (by omega)
  rw [Nat.cast_sub (show v ≤ k+1 by omega)] at l
  push_cast at l
  unfold RowTest.T at l
  have d := (slot_cap hv (p _ le_rfl)).2
  have s := (Cross.enclosure (p 0 (by omega))).1
  have e := p_strict.monotone vk
  push_cast at d s
  refine ⟨?_,by linarith only [s,d,e]⟩
  rw [c,distance]
  push_cast
  have t₁ : (3:ℤ)+Local.span k (k+1-v) ≤ m := by exact_mod_cast t
  linarith only [l,t₁]

theorem half_width (h : 2*v+2 ≤ K) : W v K < distance K v ∧ W v K ≤ 2*(K:ℤ)^3 := by
  let r : ℤ := (K:ℤ)-2*v-2
  have r0 : 0 ≤ r := by unfold r;omega
  have e : (K:ℤ)=2*v+2+r := by unfold r;ring
  unfold W distance
  rw [e]
  constructor
  · apply sub_pos.mp
    ring_nf
    positivity
  apply sub_nonneg.mp
  ring_nf
  positivity

theorem no_tall (hv : 2 ≤ v) (hm : 1 ≤ m) (p : Cross.path v x m u) (r : K=u (v+1))
    (high : 70 ≤ K) (uK : K < 3*v) : K ≤ 2*v+1 := by
  by_contra! low
  obtain ⟨g,t⟩ := ends hv hm p r
  obtain ⟨w,cap⟩ := half_width (show 2*v+2 ≤ K by omega)
  have lt (i : ℕ) (hi : i ≤ v) : u i < u (i+1) := by
    have le : u i ≤ u (i+1) := Cross.path_mono p (Nat.le_succ i) (by omega)
    by_contra! bad
    have eq : u (i+1)=u i := by omega
    have a := (Cross.enclosure (p i (by omega))).1
    have b := (slot_cap hv (p (i+1) (by omega))).2
    rw [eq] at b
    have c := W_mono v ((Cross.path_mono p (show i+1 ≤ v+1 by omega) le_rfl).trans_eq r.symm)
    rw [eq] at c
    push_cast at a b
    linarith only [w,g,a,b,c]
  have vb : 5 ≤ v := by omega
  have steps : u (v-3) ≤ K-4 := by
    have a := lt (v-3) (by omega)
    have b := lt (v-2) (by omega)
    have c := lt (v-1) (by omega)
    have d := lt v le_rfl
    rw [show v-3+1=v-2 by omega] at a
    rw [show v-2+1=v-1 by omega] at b
    rw [Nat.sub_add_cancel (by omega : 1 ≤ v)] at c
    omega
  have a := (slot_cap hv (p (v-3) (by omega))).2
  have b := (Cross.enclosure (p (v+1) le_rfl)).1
  rw [← r] at b
  have cp := p_strict.monotone steps
  have cw := W_mono v (show u (v-3) ≤ K by omega)
  have d : P K - P (K-4) - W v K ≤ 4*(24*(m:ℤ)) := by
    push_cast at a b
    rw [Nat.cast_sub (by omega)] at a
    push_cast at a
    linarith only [cp,cw,a,b]
  have ko : (70:ℤ) ≤ K := by omega
  have ka := mul_le_mul_of_nonneg_right ko (sq_nonneg (K:ℤ))
  have kb := mul_le_mul_of_nonneg_right ko (Int.natCast_nonneg K)
  have lo : (K:ℤ)*(P K-P (K-4)-W v K) ≤ (3*((v:ℤ)+1))*(4*(24*(m:ℤ))) := by
    exact (mul_le_mul_of_nonneg_left d (Int.natCast_nonneg K)).trans
      (mul_le_mul_of_nonneg_right (by omega) (by positivity))
  have ep : (0:ℤ) ≤ P v := by simpa [P] using p_strict.monotone (show 1 ≤ v by omega)
  have z := mul_le_mul_of_nonneg_left cap (Int.natCast_nonneg K)
  have y := mul_le_mul_of_nonneg_right ko (by positivity : 0 ≤ (K:ℤ)^3)
  unfold P at lo t ep
  rw [Nat.cast_sub (by omega)] at lo
  push_cast at lo
  linarith only [lo,z,y,t,ka,kb,ko,cap,ep]

end A366724.Rigid
#print axioms A366724.Rigid.no_tall
