import BayLocal
import BayRange

namespace A366724.Bay
open Elm

def bound : ℕ → ℕ
  | 1 => 142900
  | 3 => 297200
  | 4 => 360000
  | 8 => 571500
  | 12 => 748900
  | 16 => 907200
  | 24 => 1188700
  | 48 => 1887000
  | _ => 0

def Cases (g : ℕ) := g=1 ∨ g=3 ∨ g=4 ∨ g=8 ∨ g=12 ∨ g=16 ∨ g=24 ∨ g=48

theorem Base.choices (P : Base) : Cases P.g := by
  have h : ∀ i : Fin 49, i.val ∣ 48 → (2 ∣ i.val → 4 ∣ i.val) → Cases i.val := by
    unfold Cases
    decide +kernel
  have t : P.g ∣ 48 := Int.ofNat_dvd.mp (by exact_mod_cast P.left)
  have q := Nat.le_of_dvd (by decide) t
  exact h ⟨P.g,by omega⟩ t P.low

theorem Base.large (P : Base) : Height P (bound P.g) := by
  constructor
  · rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide
  rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide


def pure (g : ℕ) (n : ℕ) :=
  let a : Elm ℤ := ⟨(n:ℤ)^2,0,0⟩
  (!Binary.ok g a) || (!smallOk g a)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 6000000 in
theorem scalar_gate : ∀ g ∈ [3,8,12,16,24,48], ∀ n : Fin 1374, 0 < n.val →
    n.val^2 ≤ bound g → g ∣ n.val^2 → pure g n.val=true := by
  intro g h
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h
  rcases h with rfl|rfl|rfl|rfl|rfl|rfl <;> decide +kernel

theorem is_square {r a : ℤ} (p : 0 < r) (e : a^3=r^2) : ∃ n : ℕ, 0 < n ∧ a=(n:ℤ)^2 := by
  have d : a ∣ r := (Int.pow_dvd_pow_iff (n:=2) (by decide)).mp
    (by rw [← e];exact pow_dvd_pow _ (by decide))
  obtain ⟨k,rfl⟩ := d
  have h : a ≠ 0 := left_ne_zero_of_mul p.ne'
  refine ⟨k.natAbs,Int.natAbs_pos.mpr (right_ne_zero_of_mul p.ne'),?_⟩
  rw [Int.natCast_natAbs,sq_abs]
  apply mul_left_cancel₀ (pow_ne_zero 2 h)
  rw [← pow_succ,e,mul_pow]

/-- The finite non-scalar boxes, prior to specializing the rational point. -/
def Reviewed := ∀ (P : Base) (a : Elm ℤ),
    Inside P.g (bound P.g) a.x a.y a.z → Linked P a → Tagged P.g a

theorem base_verified (h : Reviewed) (P : Base) :
    ∃ a d : Elm ℤ, P.A*a=d^2 ∧ d ≠ 0 ∧ Tagged P.g a := by
  obtain ⟨a,d,b,k,u,e,t⟩ := representative P.large
  refine ⟨a,d,k,u,?_⟩
  by_cases y : a.y=0 ∧ a.z=0
  · have q : a=emb a.x := Elm.ext rfl y.1 y.2
    obtain ⟨n,p,s⟩ := norm_square k u
    rw [q,Nm_emb,← sq] at s
    obtain ⟨i,z,w⟩ := is_square (by omega : (0:ℤ) < n) s
    have aa : a=emb ((i:ℤ)^2) := q.trans (congrArg emb w)
    have lim : i^2 ≤ bound P.g := by
      have r := t.real_le
      rw [aa,emb_def] at r
      simp [Sky.a] at r
      exact_mod_cast r
    have hi : bound P.g ≤ 1887000 := by
      rcases P.choices with e|e|e|e|e|e|e|e <;> rw [e] <;> decide
    have short : i < 1374 := by nlinarith
    have div : P.g ∣ i^2 := by
      have k1 := b.content.1
      rw [aa,emb_def] at k1
      apply Int.ofNat_dvd.mp
      simpa using k1
    have ok : P.g=1 ∨ P.g=4 := by
      by_contra v
      have m : P.g ∈ [3,8,12,16,24,48] := by
        simp only [List.mem_cons,List.not_mem_nil,or_false]
        have j := P.choices
        unfold Cases at j
        omega
      have x := scalar_gate P.g m ⟨i,short⟩ z lim div
      change pure P.g i=true at x
      have q1 := Binary.follows (link b) b.content.1 b.content.2
      have q2 := small_ok (link b)
      rw [aa,emb_def] at q1 q2
      simp only [pure,q1,q2] at x
      contradiction
    refine ⟨0,.inl ⟨ok,Or.inl rfl⟩,emb (i:ℤ),?_⟩
    rw [aa,← map_pow,show delta 0=1 from rfl,mul_one]
  exact h _ _ (box_inside b k u t y) (link b)

end A366724.Bay
#print axioms A366724.Bay.scalar_gate
#print axioms A366724.Bay.base_verified
