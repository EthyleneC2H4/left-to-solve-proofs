import DawnLift

namespace A366724.Dawn
open Polynomial
noncomputable section

def clean (r : ℕ → Row) (p : Row) : ℕ → Row
  | 0 => p
  | n+1 =>
    let t := clean r p n
    combine (lead n (r n)) (lead n t) t (r n)

def tower : ℕ → ℕ → Row
  | 0 => fun i ↦ if i=0 then base else seed
  | n+1 =>
    let r := tower n
    let p := next n (r (n+1)) (r n)
    fun i ↦ if i=n+2 then clean r p (n+2) else r i

variable {n m : ℕ} {p q : Row} {r : ℕ → Row}

theorem ready_step (a : Ready (n+1) p) (b : Ready n q) :
    height (next n p q) (n+2) := by
  intro i
  apply subD
  · exact (natDegree_C_mul_le _ _).trans ((a.size (i+1)).trans (by omega))
  exact leftD _ _ ((b.size (i+1)).trans_lt (by omega))

theorem clean_low (hp : pure p n) (hq : pure q n) :
    pure (combine (lead n q) (lead n p) p q) (n+1) := by
  intro j hj
  rw [combine,coeff_sub,coeff_C_mul,coeff_C_mul]
  rcases Nat.lt_succ_iff.mp hj |>.eq_or_lt with e|e
  · rw [e,lead,lead,mul_comm,sub_self]
  rw [hp _ e,hq _ e,mul_zero,mul_zero,sub_self]

theorem clean_ok (pr : possible p) (sz : height p n)
    (cap : m ≤ n) (good : ∀ i < m, Ready i (r i)) :
    possible (clean r p m) ∧ height (clean r p m) n ∧ pure (clean r p m) m := by
  induction m with
  | zero => exact ⟨pr,sz,by intro i h;omega⟩
  | succ m ih =>
    obtain ⟨x,y,z⟩ := ih (by omega) (fun i j ↦ good i (by omega))
    have h := good m (Nat.lt_succ_self m)
    rw [clean]
    refine ⟨x.combine_two h.represents _ _,?_,clean_low z h.low⟩
    intro i
    apply subD
    · exact (natDegree_C_mul_le _ _).trans (y i)
    exact (natDegree_C_mul_le _ _).trans ((h.size i).trans (by omega))

theorem certified (n i : ℕ) (h : i ≤ n+1) : Ready i (tower n i) := by
  induction n generalizing i with
  | zero =>
    rcases (show i=0 ∨ i=1 by omega) with rfl|rfl
    · exact initial
    exact seeded
  | succ n ih =>
    by_cases c : i=n+2
    · subst i
      have a := ih (n+1) le_rfl
      have b := ih n (by omega)
      obtain ⟨x,y,z⟩ := clean_ok (r:=tower n) (a.step b) (ready_step a b)
        le_rfl (fun k l ↦ ih k (by omega))
      simp only [tower,if_true]
      exact ⟨x,y,z⟩
    simp only [tower,if_neg c]
    exact ih i (by omega)

def high (n : ℕ) := tower (n-1) n
def witness (n : ℕ) := (high n 1).coeff 0

theorem high_ready (n : ℕ) : Ready n (high n) :=
  certified _ _ (by omega)

end
end A366724.Dawn
#print axioms A366724.Dawn.high_ready
