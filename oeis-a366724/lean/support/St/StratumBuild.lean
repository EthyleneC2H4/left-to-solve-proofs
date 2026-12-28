import StratumNext

/-! Segments of every finite length in the family of fixed-denominator polynomials. -/
namespace A366724.Horizon
open Polynomial
noncomputable section
variable {s w : Family} {i m n : ℕ} {p q : Pair V} {c : Chords}

theorem second (c : Chords) : Simple c 0 (secondRow c) := by
  have u : Shell 0 (secondRow c) (c.top (0+2)) := by
    rw [show 0+2=2 by decide,Chords.top]
    exact ⟨by simp only [secondRow,map_zero];exact Layer.zero _,layer_scalar 2 _⟩
  refine ⟨u,by simp [secondRow],smallRow u ?_⟩
  have e : (c.q 1)^2*19041=1568*c.q 1 := by rw [c.initial];norm_num
  have b : c.startB (0+2)=c.q 1 := by simp [Chords.startB,Chords.top]
  have j := small_K.mul (layer_scalar 1 (c.q 1)).sq
  simp only [secondRow,Pair.norm,zero_pow (by decide : 2≠0),mul_zero,zero_mul,zero_add,
    map_mul,map_pow,lift_scalar,b] at j ⊢
  apply j.rep
  have k := congrArg (C : ℚ →+* U) e
  rw [map_mul,map_pow,map_ofNat,map_mul,map_ofNat] at k
  linear_combination X^2*k

def initial (c : Chords) (s : Family) (i : ℕ) :=
  advanced c (i+1) (if i=0 then firstRow else s (i-1)) (s i)

theorem Mix.transfer (g : ∀ j < m, s j=w j) (h : Mix s m p q) : Mix w m p q := by
  induction h with
  | adjust a => exact .adjust _
  | combine _ j l a ih => rw [g j l];exact ih.combine _ l _

theorem initial_congr (c : Chords) (g : ∀ j < m, s j=w j) (h : i < m) :
    initial c s i=initial c w i := by
  rw [initial,initial,g i h,g (i-1) (by omega)]

structure Segment (c : Chords) (s : Family) (m : ℕ) : Prop where
  base : s 0=secondRow c
  good : ∀ i ≤ m, Simple c i (s i)
  step : ∀ i < m, Mix s (i+1) (initial c s i) (s (i+1))

theorem Segment.more (h : Segment c s m) : ∃ w, Segment c w (m+1) := by
  have z : ∃ f, Raw c (m+1) (initial c s m) f := by
    cases m with
    | zero => simpa [initial] using third (h.good 0 le_rfl)
    | succ k =>
      simpa [initial] using advance_row (h.good k (Nat.le_succ _)) (h.good (k+1) le_rfl)
  obtain ⟨f,g⟩ := z
  obtain ⟨q,v,u⟩ := g.clean (s:=s) (fun i a ↦ h.good i (by omega))
  let w : Family := fun j ↦ if j=m+1 then q else s j
  have t : ∀ j < m+1, s j=w j := fun j b ↦ (if_neg b.ne).symm
  have y : w (m+1)=q := if_pos rfl
  refine ⟨w,(t 0 (by omega)).symm.trans h.base,?_,?_⟩
  · intro i a
    rcases a.eq_or_lt with rfl|r
    · rwa [y]
    rw [← t i r]
    exact h.good _ (by omega)
  intro i a
  rw [← initial_congr c t a]
  rcases (show i=m ∨ i<m by omega) with rfl|r
  · rw [y]
    exact v.transfer t
  rw [← t _ (by omega : i+1<m+1)]
  exact (h.step i r).transfer (fun j d ↦ t j (by omega))

theorem construct (c : Chords) (m : ℕ) : ∃ s, Segment c s m := by
  induction m with
  | zero =>
    refine ⟨fun _ ↦ secondRow c,rfl,?_,by intro i h;omega⟩
    intro i h
    rw [show i=0 by omega]
    exact second c
  | succ m ih =>
    obtain ⟨s,h⟩ := ih
    exact h.more

end
end A366724.Horizon
#print axioms A366724.Horizon.construct
