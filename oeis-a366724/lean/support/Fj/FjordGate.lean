import FjordTests

/- FjordJoin -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def trial (d k : ℕ) (p q : ℕ × ℕ) (l : ℕ) : Bool :=
  let r := (delta d p.1 q.1).gcd d*l
  let s := 48*k*d/r
  decide (0 < l ∧ l ∣ 12*k) &&
    signs d p.1 q.1 r s &&
    lattice 288 r s p.2 q.2 &&
    refineAt d k r s q.1 p.2 q.2

def scan (d k : ℕ) : Bool :=
  (pts d k).any fun p ↦ (pts d (2*k)).any fun q ↦
    (List.range (12*k+1)).any (trial d k p q)

theorem required (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*(k*d)) (u : k ∈ units) (o : Odd d) (p : d%3≠0) :
    scan d k=true := by
  have kp : 0 < k := by simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u;omega
  obtain ⟨g,y,gg,t⟩ := extract h
  obtain ⟨a,i,j,a₁,a₂,f₁,f₂⟩ := select kp o gg e t
  have bc := h.2.1
  have t₁ : k ∈ ks ∧ 2*k ∈ ks := by
    simp only [units,List.mem_cons,List.not_mem_nil,or_false] at u
    rcases u with rfl|rfl|rfl|rfl <;> decide
  have m := h.2.2.1
  have n := h.2.2.2
  rw [e] at m n
  push_cast at m n
  have left := ticket (z:=z) cache o p t₁.1 l (by rw [m];ring)
  have right := ticket (b:=c) (z:=z) cache o p t₁.2 (by omega) (by rw [n];push_cast;ring)
  refine List.any_eq_true.mpr ⟨_,left,List.any_eq_true.mpr ⟨_,right,List.any_eq_true.mpr
    ⟨a,List.mem_range.mpr (Nat.lt_succ_of_le (Nat.le_of_dvd (by positivity) a₁)),?_⟩⟩⟩
  have dp : 0 < d := by have := Nat.odd_iff.mp o;omega
  unfold trial
  dsimp only
  rw [(shift bc dp).gcd_eq]
  have v : (b:ℤ) ≡ (b%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm b 576).of_dvd (by norm_num)
  have w : (c:ℤ) ≡ (c%576:ℕ) [ZMOD (288:ℕ)] :=
    (cm c 576).of_dvd (by norm_num)
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨Bool.and_eq_true_iff.mpr ⟨decide_eq_true ⟨a₂,a₁⟩,sign_pass o bc f₁ y f₂⟩,
    lattice_pass (Or.inl rfl) v w h f₁ y f₂⟩,refine_pass h e f₁ y f₂⟩

end
end A366724.Fjord
#print axioms A366724.Fjord.required
end

/- FjordVeto -/
section
namespace A366724.Fjord
open Finset 
noncomputable section

open Glyph Chart Ample Joint Cairn
variable {a b c d g h i j k m n r s t z w : ℕ}

def veto (n : ℕ) := decide (n ∣ 6) || !(scan (n/n.gcd 6) (n.gcd 6))

theorem cons {xs : List ℕ} (h : veto n=true) (t : xs.all veto=true) :
    (n::xs).all veto=true := by rw [List.all_cons,h,t];rfl

theorem against (cache : Chart.Cache) (l : 10 ≤ b) (h : Jade.hit b c w)
    (e : w=z^2*n) (u : Squarefree n) (a : veto n=true) : False := by
  let k := n.gcd 6
  have hk : k ∣ 6 := Nat.gcd_dvd_right _ _
  have kp := Nat.pos_of_dvd_of_pos hk (by decide)
  have v : k ∈ units := by
    have f : ∀ x : Fin 7, x.val ∣ 6 → x.val ∈ units := by decide
    exact f ⟨k,Nat.lt_succ_of_le (Nat.le_of_dvd (by decide) hk)⟩ hk
  let d := n/k
  have eq : n=k*d := (Nat.mul_div_cancel' (Nat.gcd_dvd_left n 6)).symm
  have z' (p : ℕ) (t : p ∣ 6) (j : p ∣ d) : p=1 := by
    have y : p ∣ k := Nat.dvd_gcd (show p ∣ n by rw [eq];exact dvd_mul_of_dvd_right j _) t
    exact Nat.isUnit_iff.mp (u _ (show p*p ∣ n by rw [eq];exact mul_dvd_mul y j))
  have m := z' 2 (by decide)
  have f := z' 3 (by decide)
  have e' : w=z^2*(k*d) := by rw [← eq,e]
  have r := required cache l h e' v (Nat.odd_iff.mpr (by omega)) (by omega)
  change (decide (n ∣ 6) || !(scan d k))=true at a
  rw [decide_eq_false (Jade.outside h e),r] at a
  contradiction

end
end A366724.Fjord
#print axioms A366724.Fjord.cons
#print axioms A366724.Fjord.against
end


